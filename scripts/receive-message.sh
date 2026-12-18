#!/bin/bash
[ "$#" -ne 2 ] && { echo "Usage: $0 [HOST] [QUEUE]"; exit 1; }
source "$(dirname "$0")/_common.sh"
sqs receive-message --queue-url "$(queue_url "$2")" \
    --max-number-of-messages 10 --wait-time-seconds 2
