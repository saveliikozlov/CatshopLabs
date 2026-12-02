# Cache measurements

| | Run | Whole run | `build / test` | `build / image` |
|---|---|---|---|---|
| Cold | https://github.com/saveliikozlov/CatshopLabs/actions/runs/46964530253 | 61 s | 15 s | 27 s |
| Warm | https://github.com/saveliikozlov/CatshopLabs/actions/runs/46964856375 | 51 s | 11 s | 17 s |
| Saved | | 10 s, 16% faster | 4 s | 10 s |

## Which cache did the work

The layer cache did most of it. `cache-from` and `cache-to` with `type=gha,mode=max` cut the image job
from 27 s to 17 s. In the warm log every build step is `CACHED`, including
`[build 3/3] RUN pip install`, which took 3.9 s cold. That step is in the `build` stage, and only
`mode=max` exports the layers of a stage that is not the final one.

The pip cache cut the test job from 15 s to 11 s. The warm run restored the exact key
`pip-Linux-fa0af287…`, the hash of `lab-03/requirements*.txt`, so pip did not download the packages
again.

## Noise

A second warm run on the same commit, run 46965123015, took 62 s for the whole run, with 20 s for each
of the two build jobs. On a pipeline this short, runner speed moves the total by about 10 s, the same
size as the saving. The two jobs the caches act on show the saving more reliably, about, 42 s cold against
28 s warm, 14 s or 33% less.
