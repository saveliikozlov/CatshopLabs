# Catshop in two environments

One app image runs twice on the course server, once as integration and once as prod. Both run the
same image, and only the settings are different.

- Integration: https://grizik.tech/saveliikozlov/integration/cats
- Prod: https://grizik.tech/saveliikozlov/prod/cats

## What is in each folder

| Folder | What it does |
|---|---|
| `app/` | the Flask app and its Dockerfile |
| `edge/` | the front door: one nginx with the only published port. It sends `/integration/` and `/prod/` to the right environment |
| `modules/stack/` | one environment: two app copies, a proxy in front of them, Postgres and its own network |
| `envs/integration/`, `envs/prod/` | call that module with their own settings |

`edge`, `integration` and `prod` each have their own Terraform state, so destroying one doesn't
delete the containers of the others.

## How a commit gets to prod

The pipeline is `.github/workflows/lab-05.yml`:

1. `build` builds the image once and pushes it to GHCR.
2. `resolve` finds the image's digest. Both environments get that digest, not a tag.
3. `edge` updates the front door.
4. `integration` deploys, and the job checks that both copies answer with the right digest.
5. `prod` waits for my approval, then does the same with the same digest.

This runs when a change to `lab-05/` or the workflow reaches `main`, or when I start it by hand.
Changes to `.md` files don't start it. A pull request builds the image and plans `edge` and
`integration`, but it deploys nothing and skips `prod`.

## State and secrets

- The Terraform state is on the course server and is locked while a run uses it. Each run gets its
  own temporary credential for it.
- `DB_PASSWORD` and `APP_SECRET` are secrets in the GitHub Environments, and `CAT_GREETING` is a
  variable there. The names are the same in both environments, the values are different.
- Only `main` can deploy to prod.

## How to see if it works

- `/health` answers if the app is running, and `/version` shows which digest it runs.
- Each copy has its own metrics at `/metrics/0` and `/metrics/1`. The course platform reads them
  every 30 seconds, and requests from the internet get a 403.
- Logs are JSON with a request id. They stay in the containers, so a new deploy removes the old ones.
