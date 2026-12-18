#!/bin/bash
[ "$#" -ne 2 ] && { echo "Usage: $0 [HOST] [QUEUE]"; exit 1; }
source "$(dirname "$0")/_common.sh"
N=$(sqs get-queue-attributes --queue-url "$(queue_url "$2")" \
      --attribute-names ApproximateNumberOfMessages \
      --query 'Attributes.ApproximateNumberOfMessages' --output text)
echo "Messages in $2 queue: $N"
