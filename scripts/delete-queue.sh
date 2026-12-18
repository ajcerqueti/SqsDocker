#!/bin/bash
[ "$#" -ne 2 ] && { echo "Usage: $0 [HOST] [QUEUE]"; exit 1; }
source "$(dirname "$0")/_common.sh"
sqs delete-queue --queue-url "$(queue_url "$2")"
