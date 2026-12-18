#!/bin/bash
[ "$#" -ne 1 ] && { echo "Usage: $0 [HOST]"; exit 1; }
source "$(dirname "$0")/_common.sh"
sqs list-queues
