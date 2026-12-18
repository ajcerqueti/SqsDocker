Scripts
===

Config-driven, in the same style as RabbitMQDocker: run from the repo root, with a host argument matching a `config/<HOST>.cfg` file.

```
scripts/list-queues.sh     localhost
scripts/create-queue.sh    localhost my-queue
scripts/queue.sh           localhost async                 # approximate message count
scripts/send-message.sh    localhost async '{"hello":"world"}'
scripts/receive-message.sh localhost async
scripts/purge-queue.sh     localhost async
scripts/delete-queue.sh    localhost my-queue
```

Local ElasticMQ has no users, vhosts or permissions model, which is IAM on real SQS, so the RabbitMQ management scripts for those have no equivalent here.

Queues created with `create-queue.sh` do not survive a restart.
ElasticMQ builds its queues from config at boot, so anything added at runtime is lost.
To make a queue permanent, add it to `config/queues.conf`.
