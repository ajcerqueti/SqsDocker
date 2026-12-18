Queues
===

Queue definitions live in `config/queues.conf`, included by `config/elasticmq.conf`.
That file is gitignored because the fleet's queue names are not public; copy `config/queues.conf.example` to create your own.

Both files are mounted into the container by `docker-compose.yml`.
The include is resolved relative to the config file, so both must sit in the same directory.

## Naming

SQS has no vhosts, so every site gets its own prefixed set rather than a shared namespace:

```
<token>-async     general messages
<token>-emails    mail
<token>-failed    dead letters
```

The prefix is the site's `DATABASE_NAME`, not its repo directory name.
These diverge: `foodism-australia` is `foodismau`.
The database name is the canonical token, and getting it wrong gives you a consumer polling a queue nothing publishes to, which fails silently.

## Dead letters

`maxReceiveCount` matches the value provisioned in AWS, so local behaviour matches production.

The DLQ is a poison-message quarantine, not a failure store.
Messenger's retry sends a fresh message and deletes the original, so a message that exhausts its retries never reaches the DLQ; it lands in Messenger's own failure transport.
What arrives here is a message that was received `maxReceiveCount` times without ever being acknowledged or deleted: a consumer crash loop, not an application failure.

## Adding a site

Add the three queues for its database-name token, keeping the DLQ reference consistent:

```
newsite-failed { }
newsite-async  { deadLettersQueue { name = "newsite-failed", maxReceiveCount = 3 } }
newsite-emails { deadLettersQueue { name = "newsite-failed", maxReceiveCount = 3 } }
```

Restart the container.
ElasticMQ creates queues at boot, not on demand.
