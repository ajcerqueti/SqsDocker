# sourced by each script: load config/<HOST>.cfg (HOST = $1) and define helpers
# Resolved from this file's own location so the scripts work from any directory.
ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
CONFIGFILE="${ROOT}/config/${1}.cfg"
if [ ! -f "$CONFIGFILE" ]; then echo "File $CONFIGFILE does not exist. Exiting..."; exit 1; fi
source "$CONFIGFILE"
export AWS_ACCESS_KEY_ID AWS_SECRET_ACCESS_KEY AWS_DEFAULT_REGION="$AWS_REGION"
sqs()       { aws sqs --endpoint-url "$SQS_ENDPOINT" --region "$AWS_REGION" "$@"; }
queue_url() { sqs get-queue-url --queue-name "$1" --query QueueUrl --output text; }
