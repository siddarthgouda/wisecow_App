#!/usr/bin/env bash
# Usage: ./health_check.sh URL [curl options...]
url=${1:?usage: $0 URL [curl options]}
shift
code=$(curl -s -o /dev/null -w '%{http_code}' --max-time 5 "$@" "$url")
if [[ $code =~ ^[23] ]]; then
  echo "$(date '+%F %T') UP   $url (HTTP $code)"
else
  echo "$(date '+%F %T') DOWN $url (HTTP $code)"
  exit 1
fi
