# Cache measurements

| | Run | Whole run | `build / test` | `build / image` |
|---|---|---|---|---|
| Cold | https://github.com/saveliikozlov/CatshopLabs/actions/runs/46971216647 | 75 s | 15 s | 41 s |
| Warm | https://github.com/saveliikozlov/CatshopLabs/actions/runs/46972065140 | 57 s | 10 s | 27 s |
| Saved | | 18 s, 24% faster | 5 s | 14 s |

Both are `pull_request` runs of `caller lab-03` on pull request #3, so neither logs in or pushes and the
QA job is skipped. The cold run is the run that opening the pull request started. A cache belongs to a
ref, and a pull request runs on `refs/pull/3/merge`, so it could not read the caches saved on
`lab-03`: its log says `Cache not found for input keys: pip-Linux-fa0af287…, pip-Linux-`. The warm run
is the next push to the pull request, a punctuation change in this file, which is not in the Docker
build context.

## Which cache did the work

The layer cache did most of it. `cache-from` and `cache-to` with `type=gha,mode=max` cut the image job
from 41 s to 27 s. In the warm log every build step is `CACHED`, including
`[build 3/3] RUN pip install`, which took 3.0 s cold. That step is in the `build` stage, and only
`mode=max` exports the layers of a stage that is not the final one.

The pip cache cut the test job from 15 s to 10 s. The warm run restored the exact key
`pip-Linux-fa0af287…`, the hash of `lab-03/requirements*.txt`, so pip did not download the packages
again.

## Noise

The first pair, on the `lab-03` branch, was run 46964530253 at 61 s cold and run 46964856375 at 51 s
warm, 16%. Those runs also log in and push to GHCR, which costs the same cold and warm.
A second warm run on the same commit, run 46965123015 took 62 s for the whole run, with 20 s for each
of the two build jobs. On a pipeline this short, runner speed moves the total by about 10 s, the same
size as the saving. The two jobs the caches act on show the saving more reliably, about, 42 s cold against
28 s warm, 14 s or 33% less.
