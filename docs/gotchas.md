Gotchas
===

## There is no web UI

ElasticMQ 1.7.1 accepts the `rest-stats` block in `config/elasticmq.conf` and silently never starts it.
No stats server appears in the startup log and nothing listens on 9325, in either the native or the JVM image.
The compose port mapping is correct; the server just isn't there.

The block is kept so the intent is visible, marked DEAD in the config.

Use the [scripts](scripts.md), or the CP queue page at `/cp/queues/`.

## A missing queues.conf fails silently

`config/queues.conf` is gitignored, so a fresh clone does not have it.
Docker then creates a root-owned directory at that path for the bind mount, and ElasticMQ starts normally:

```
=== ElasticMQ server (1.7.1) started in 37 ms ===
```

No error, no warning, and no queues.
The failure surfaces much later as consumers reporting that their queue does not exist.
Remove the directory (it needs sudo) and copy `config/queues.conf.example` to `config/queues.conf`.

## SQS_SCHEME=https does not work

It was in this project's README until 2026-09-05, and broke a bookerprinthouse deploy with `No transport supports the given Messenger DSN`.

`AmazonSqsTransportFactory::supports()` accepts either a plain `sqs://` prefix, or a URL matching `^https://sqs\.[\w-]+\.amazonaws\.com/.+`.
That second branch requires the string to start `https://sqs.` with nothing in between.

Our DSN template always emits credentials:

```
...://%env(SQS_USER)%:%env(SQS_PASSWORD)%@...
```

so empty values still render `:@`, giving `https://:@sqs.eu-west-1...`, which matches neither branch.
`sqs://` is a plain prefix check, so credentials are irrelevant to it.

The scheme is only the factory selector; the real endpoint is built from host plus sslmode.
The one trade is that the `GetQueueUrl` short-circuit (`Connection.php`, which needs `'https' === $params['scheme']`) does not apply, so each transport makes that call.
Harmless, and `sqs:GetQueueUrl` is needed for the CP queue page anyway.

## The image tag is unpinned

`docker-compose.yml` uses `softwaremill/elasticmq-native` with no tag, so it resolves to `latest`.
Every other container in the local stack is pinned.
Worth pinning if you want a reproducible rebuild on a new machine.
