#!/bin/bash
[ "$#" -ne 3 ] && { echo "Usage: $0 [HOST] [QUEUE] [BODY]"; exit 1; }
source "$(dirname "$0")/_common.sh"
sqs send-message --queue-url "$(queue_url "$2")" --message-body "$3"
