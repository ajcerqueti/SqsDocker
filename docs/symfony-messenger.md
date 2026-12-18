Symfony Messenger
===

These apps do not read a `MESSENGER_TRANSPORT_DSN` env var.
The DSN is composed in `config/constants.yml` from `SQS_*` parts set in `.env`.

## Dev

```
SQS_SCHEME=sqs
SQS_HOST=localhost:9324
SQS_ACCOUNT=000000000000
SQS_USER=local
SQS_PASSWORD=local
SQS_REGION=us-east-1
SQS_SSLMODE=disable
```

which renders:

```
sqs://local:local@localhost:9324/000000000000/async?region=us-east-1&sslmode=disable
```

Use `sslmode=disable`, not an `endpoint=` query param.
When the DSN has a host, the transport builds the endpoint from that host and ignores `endpoint=` entirely, defaulting to https, which ElasticMQ does not serve.
The symptom is `NetworkException: Could not contact remote server`.
`sslmode=disable` is what switches it to http.

## Prod

Keep `SQS_SCHEME=sqs`.
Set `SQS_HOST=sqs.<region>.amazonaws.com`, the real account id, and empty `SQS_USER` / `SQS_PASSWORD` / `SQS_SSLMODE` so the AWS default credential chain applies.

Empty `SQS_SSLMODE` still gives TLS: the transport only drops to http on the literal string `disable` (`Connection.php`, strict `=== 'disable'` comparison).

See [gotchas](gotchas.md) for why `SQS_SCHEME` must stay `sqs` even in production.
