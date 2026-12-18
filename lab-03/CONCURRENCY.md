# Concurrency

The group is `${{ github.workflow }}-${{ github.head_ref || github.ref }}` in `caller-lab-03.yml`.
A pull request run gets `caller lab-03-lab-03` and a push run gets `caller lab-03-refs/heads/lab-03`,
so the two events never cancel each other.

| Run | Event | Commit | Result |
|---|---|---|---|
| https://github.com/saveliikozlov/CatshopLabs/actions/runs/50385413189 | pull_request | `362aa3b` | cancelled |
| https://github.com/saveliikozlov/CatshopLabs/actions/runs/50385519254 | pull_request | `7a3ddbc` | the run that replaced it |
| https://github.com/saveliikozlov/CatshopLabs/actions/runs/50385403549 | push | `362aa3b` | finished at 20:51:18 UTC |
| https://github.com/saveliikozlov/CatshopLabs/actions/runs/50385508088 | push | `7a3ddbc` | first job started at 20:51:23 UTC |

The second pull request run was created 38 seconds after the first. `cancel-in-progress` is
`${{ github.event_name == 'pull_request' }}`, so it cancelled the older run. The log says
`Canceling since a higher priority waiting request for caller lab-03-lab-03 exists`.

Cancelling it was safe because a pull request run only tests and builds. It logs in nowhere and
publishes nothing, and its answer was already out of date once the second commit existed.

The push runs for the same two commits did not cancel each other. The second was created at 20:49:22
and waited two minutes for the first to finish. A push run uploads the image and then `promote` tags
it, so cancelling one could stop it between the upload and the tag.
