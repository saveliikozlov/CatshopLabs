# Promotion record

One image, built once by the run below, deployed to integration and then, after approval, to prod.

| | |
|---|---|
| image | `ghcr.io/saveliikozlov/catshoplabs-lab-05@sha256:1c3cfd57b4ae8568b6f37a87f5d1bcd25717c90f35e93ba5fad76dc366b1bd61` |
| digest | `sha256:1c3cfd57b4ae8568b6f37a87f5d1bcd25717c90f35e93ba5fad76dc366b1bd61` |
| commit | `061a55c6bcc70c3bbb642f9fa8dc398f1b09277d` |
| run | https://github.com/saveliikozlov/CatshopLabs/actions/runs/50408985276 |

## The two deployments, as the Environments page lists them

| environment | created | environment URL | deploy job |
|---|---|---|---|
| integration | 2026-12-18T23:24:20Z | https://grizik.tech/saveliikozlov//integration/ | https://github.com/saveliikozlov/CatshopLabs/actions/runs/50408985276/job/155533575885 |
| prod | 2026-12-18T23:32:53Z | https://grizik.tech/saveliikozlov//prod/ | https://github.com/saveliikozlov/CatshopLabs/actions/runs/50408985276/job/155537506184 |

## What the two environments answer on /version

```
https://grizik.tech/saveliikozlov/integration/version  {"digest":"sha256:1c3cfd57b4ae8568b6f37a87f5d1bcd25717c90f35e93ba5fad76dc366b1bd61","env":"integration","sha":"061a55c6bcc70c3bbb642f9fa8dc398f1b09277d"}
https://grizik.tech/saveliikozlov/prod/version         {"digest":"sha256:1c3cfd57b4ae8568b6f37a87f5d1bcd25717c90f35e93ba5fad76dc366b1bd61","env":"prod","sha":"061a55c6bcc70c3bbb642f9fa8dc398f1b09277d"}
```
