# Queries

Run against https://grizik.tech/obs/ after a scripted burst of traffic (60 rounds of /cats, /visits, /whoami in both environments, /boom and /nope only in integration, /boom every 6th round in prod).

## 1. Error rate by environment

```promql
sum by (env) (rate(app_errors_total{student="max07-del"}[5m]))
  / sum by (env) (rate(app_requests_total{student="max07-del"}[5m]))
```

```
integration: 0.168
prod:        0.040
```

Real difference: integration got /boom every round, prod every sixth. The 404s from /nope are not in it.

## 2. p95 latency from the histogram

```promql
histogram_quantile(0.95,
  sum by (le, env) (rate(app_request_seconds_bucket{student="max07-del"}[5m])))
```

```
integration: 0.0207 s
prod:        0.0222 s
```

Both sit inside the same 10-25 ms bucket, so the 1.5 ms gap is interpolation inside one bucket, not a real difference. Per route, /visits (the only route that touches Postgres) is ~24.5 ms and everything else is under the 1 ms bucket.

## 3. My question: how do the responses split by status?

```promql
sum by (env, status) (rate(app_requests_total{student="max07-del"}[5m]))
```

```
integration 200: 1.42/s   404: 0.37/s   500: 0.36/s
prod        200: 1.09/s                 500: 0.05/s
```

Only integration has 404s, and they are counted apart from 500s, so mistyped URLs do not move the error rate.
