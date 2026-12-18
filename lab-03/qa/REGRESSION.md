# A missing database connection

I found this in a local check, not in a pipeline run. I started the published image by itself, with no `DATABASE_URL`:

```bash
docker run -d --rm --platform linux/amd64 -p 18080:8080 \
  ghcr.io/saveliikozlov/catshoplabs-lab-03@sha256:99f011b128707b8ea10636f1286054f0df75e49339112f005a4a49926291002d
curl localhost:18080/ready    
# {"ready":true,"store":"file:/data/visits.txt"}
curl localhost:18080/visits   
# {"store":"file","visits":1}, then 2
```

The app did not fail. It counted visits in `/data/visits.txt` inside the container, and that
file is lost when the container stops. The given `test_ready` and `test_visits_counts_up` both
passed against it, because they only check `ready: true` and that the counter goes up.

`test_ready_uses_postgres` in `test_contract.py` exists because of this. It checks the store
that `/ready` reports, and it failed against the same container:
`assert 'file:/data/visits.txt' == 'postgres'`.

In the pipeline, both QA matrix jobs, `qa / suite (default)` and `qa / suite (partner)`, must
pass before `promote` tags the image. These jobs run on pushes to `lab-03`. Pull requests only
test and build.
