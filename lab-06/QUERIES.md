## 1. Error rate by environment


```promql
sum by (env) (rate(app_errors_total{student="saveliikozlov"}[5m]))
  / sum by (env) (rate(app_requests_total{student="saveliikozlov", route!~"/health|/metrics"}[5m]))
```

```
env=integration -> 0.00842434
env=prod -> 0
```

## 2. p95 latency, from the histogram


```promql
histogram_quantile(0.95,
  sum by (le, env) (rate(app_request_seconds_bucket{student="saveliikozlov"}[5m])))
```

```
env=integration -> 0.0873707
env=prod -> 0.0791803
```

## 3. My question: how long has each environment been running its current code?

Seconds since the newest copy in each environment started. Prod is deployed after integration
has answered and after a human approved it, so its copies are younger by that wait plus the time its own deploy takes.

```promql
time() - max by (env) (process_start_time_seconds{student="saveliikozlov"})
```

```
env=integration -> 911.247
env=prod -> 793.127
```
