#!/usr/bin/env bash

# Metallurgy Dynamic DNS Service
# Synchronizes the public IPv4 address with GoDaddy DNS.
# Only modifies the explicitly configured A record.

set -euo pipefail

CONFIG="/etc/metallurgy/ddns.env"

trap 'echo "ERROR: DDNS synchronization failed at line ${LINENO}" >&2' ERR

source "$CONFIG"

: "${GODADDY_PAT:?Missing GoDaddy PAT}"
: "${DDNS_ZONE:?Missing DNS zone}"
: "${DDNS_RECORD:?Missing DNS record}"
: "${DDNS_TTL:?Missing DNS TTL}"

API_URL="https://api.godaddy.com/v3/domains/zones/${DDNS_ZONE}/dns-records"

FQDN="${DDNS_RECORD}.${DDNS_ZONE}"

# --------------------------------------------------
# Determine current public IPv4 address
# --------------------------------------------------

PUBLIC_IP=$(curl -4 \
    --fail --silent --show-error \
    --connect-timeout 10 \
    --max-time 30 \
    https://api.ipify.org)

# Reject invalid or non-public IPv4 addresses.

if ! python3 - "$PUBLIC_IP" <<'PYTHON'
import ipaddress
import sys

try:
    ip = ipaddress.IPv4Address(sys.argv[1])
    sys.exit(0 if ip.is_global and not ip.is_multicast else 1)
except ValueError:
    sys.exit(1)
PYTHON
then
    echo "ERROR: Invalid public IPv4 address." >&2
    exit 1
fi

# --------------------------------------------------
# Retrieve current GoDaddy DNS record
# --------------------------------------------------

RESPONSE=$(curl \
    --fail --silent --show-error \
    --connect-timeout 10 \
    --max-time 30 \
    --header "Authorization: Bearer ${GODADDY_PAT}" \
    "${API_URL}?type=A&name=${DDNS_RECORD}")

RECORD=$(jq -ce --arg name "$DDNS_RECORD" '
    [.items[] | select(.type == "A" and .name == $name)]
    | if length == 1 then .[0]
      else error("Expected exactly one matching A record")
      end
' <<< "$RESPONSE")

RECORD_ID=$(jq -er '.recordId' <<< "$RECORD")
DNS_IP=$(jq -er '.data' <<< "$RECORD")
DNS_TTL=$(jq -er '.ttl' <<< "$RECORD")

# --------------------------------------------------
# Compare current state
# --------------------------------------------------

if [[ "$PUBLIC_IP" == "$DNS_IP" && "$DNS_TTL" == "$DDNS_TTL" ]]; then
    echo "UNCHANGED: ${FQDN} -> ${PUBLIC_IP}"
    exit 0
fi

echo "CHANGE DETECTED: ${FQDN}"
echo "Previous address: ${DNS_IP}"
echo "Current address:  ${PUBLIC_IP}"

# --------------------------------------------------
# Construct replacement DNS record
# --------------------------------------------------

PAYLOAD=$(jq -n \
    --arg name "$DDNS_RECORD" \
    --arg data "$PUBLIC_IP" \
    --argjson ttl "$DDNS_TTL" \
    '{
        name: $name,
        type: "A",
        data: $data,
        ttl: $ttl
    }')

# --------------------------------------------------
# Update individual GoDaddy DNS record
# --------------------------------------------------

curl \
    --fail --silent --show-error \
    --connect-timeout 10 \
    --max-time 30 \
    --request PUT \
    --header "Authorization: Bearer ${GODADDY_PAT}" \
    --header "Content-Type: application/json" \
    --data "$PAYLOAD" \
    --output /dev/null \
    "${API_URL}/${RECORD_ID}"

echo "UPDATED: ${FQDN} -> ${PUBLIC_IP}"
