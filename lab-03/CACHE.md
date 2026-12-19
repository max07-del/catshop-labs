# Cache

Two caches, both configured in `.github/workflows/`:

- **dependency cache**: `actions/cache` on `~/.cache/pip`, key `pip-<os>-py3.12-<hashFiles(requirements*.txt)>`, with a `restore-keys` prefix fallback. Used by the unit-test job and the QA job, which share the key.
- **layer cache**: `docker/build-push-action` with `cache-from: type=gha,scope=lab-03` and `cache-to: type=gha,mode=max,scope=lab-03`, so lab 3 has its own entry and another lab's build cannot change the result.

All caches were deleted with `gh cache delete --all` (58 entries) before the cold run. The warm run is the same commit, triggered right after.

| Run | Caches | Whole run |
|---|---|---|
| cold: https://github.com/max07-del/catshop-labs/actions/runs/50479200611 | empty | 103 s |
| warm: https://github.com/max07-del/catshop-labs/actions/runs/50479384150 | hit | 81 s |

**Saved 22 s on the whole run (21% faster).**

| Job | Cold | Warm |
|---|---|---|
| build (layer cache) | 36 s | 25 s |
| qa (partner) | 40 s | 28 s |

Resubmission note: the first measurement (134 s vs 115 s, 14%) ran with an unscoped `type=gha` cache shared by every lab. With `scope=` and `useradd` moved above the app code in the Dockerfile, the same caches clear the bar. Most of the remaining run is fixed cost the caches cannot touch: starting jobs, `setup-buildx-action` and Postgres in QA.
