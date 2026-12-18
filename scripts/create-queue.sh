#!/bin/bash
[ "$#" -ne 2 ] && { echo "Usage: $0 [HOST] [QUEUE]"; exit 1; }
source "$(dirname "$0")/_common.sh"
sqs create-queue --queue-name "$2"
