#!/bin/bash
# Usage: disk_check.sh PERCENT
limit=$1
if [[ ! $limit =~ ^[0-9]+$ ]]; then
    echo "Usage: $0 PERCENT" >&2
    exit 1
fi
usage=$(df -P / | awk 'NR==2 {print $5+0}')
if ((usage > limit)); then
    echo "$(date '+%F %T') WARNING: / is ${usage}% full (limit ${limit}%)" >> /var/log/disk.log
fi
