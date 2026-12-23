#!/usr/bin/env bash
# Usage: ./log_analyzer.sh access.log   (Apache/Nginx combined format)
log=${1:?usage: $0 LOGFILE}
[[ -r $log ]] || { echo "Cannot read $log" >&2; exit 1; }

top() { sort | uniq -c | sort -rn | head -5; }

echo "Total requests: $(wc -l < "$log")"
echo "404 errors:     $(awk '$9 == 404' "$log" | wc -l)"
echo; echo "Top pages:";      awk '{print $7}' "$log" | top
echo; echo "Top IPs:";        awk '{print $1}' "$log" | top
echo; echo "Top 404 pages:";  awk '$9 == 404 {print $7}' "$log" | top
