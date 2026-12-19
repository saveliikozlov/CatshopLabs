# Catshop labs

My work for the KSE CI/CD course. It takes one small Flask app from a Dockerfile to two running
environments on a server, with metrics and logs.

What runs now is in [`lab-05/`](lab-05/README.md). Lab 6 added the metrics and logs to the same app.

- Integration: https://grizik.tech/saveliikozlov/integration/cats
- Prod: https://grizik.tech/saveliikozlov/prod/cats

The server removes the app after 48 idle hours. Running the `lab 5` workflow brings it back.

## How a commit gets to prod

The pipeline is [`.github/workflows/lab-05.yml`](.github/workflows/lab-05.yml).

1. A pull request builds the image and runs `terraform plan`. It deploys nothing.
2. After a merge to `main`, the image is built once and pushed to GHCR.
3. Terraform updates the front door, then deploys integration by the image's digest.
4. The job checks that integration returns that digest and that both copies answer. Then it checks
   that a second plan is empty.
5. I approve prod, and it gets the same digest through the same steps.

There are no passwords in the code. They are in GitHub Environments, with different values for
integration and prod. The Terraform state is on the course server and is locked during a run.

## The labs

| Lab | What it adds | Where to look |
|---|---|---|
| 1 | Dockerfile and Compose with Postgres | [PR #1](https://github.com/saveliikozlov/CatshopLabs/pull/1) |
| 2 | tests, then build and publish the image | [PR #2](https://github.com/saveliikozlov/CatshopLabs/pull/2) |
| 3 | reusable workflows, caching, and QA before the image gets its tag | [PR #3](https://github.com/saveliikozlov/CatshopLabs/pull/3) |
| 4 | a Terraform stack on the course server with remote state | [PR #4](https://github.com/saveliikozlov/CatshopLabs/pull/4) |
| 5 | two environments that run one image | [`lab-05/`](lab-05/README.md), [PR #5](https://github.com/saveliikozlov/CatshopLabs/pull/5) |
| 6 | metrics, JSON logs and three queries | [`lab-06/QUERIES.md`](lab-06/QUERIES.md), [PR #6](https://github.com/saveliikozlov/CatshopLabs/pull/6) |

The pull requests for labs 1 to 4 are still open. On `main` their folders have only the files the
course gave me, and my work is on the `lab-01` to `lab-04` branches.

Each lab's task is in its `ASSIGNMENT.md`. The course rules are in the
[course repository](https://github.com/kse-ci-cd-basics-course/catshop-labs).
