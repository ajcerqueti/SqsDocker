SqsDocker
===

Basic docker configuration for ElasticMQ (SQS-compatible) for local dev

To create container:
```
docker compose up
```

To start container subsequently:
```
docker container start elasticmq
```

Copy `config/queues.conf.example` to `config/queues.conf` first.
It is gitignored, and without it the server starts normally with no queues at all.

SQS endpoint: http://127.0.0.1:9324

## Docs

- [Queues](docs/queues.md) - naming, DLQ model, adding a site
- [Symfony Messenger](docs/symfony-messenger.md) - DSN composition, dev and prod
- [Scripts](docs/scripts.md) - queue management helpers
- [Gotchas](docs/gotchas.md) - the stats port, and the `SQS_SCHEME` trap
