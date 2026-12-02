# Cache

Two caches, both configured in `.github/workflows/`:

- **dependency cache**: `actions/cache` on `~/.cache/pip`, key `pip-<os>-py3.12-<hashFiles(requirements*.txt)>`, with a `restore-keys` prefix fallback. Used by the unit-test job and the QA job, which share the key.
- **layer cache**: `docker/build-push-action` with `cache-from: type=gha` and `cache-to: type=gha,mode=max`.

All caches were deleted with `gh cache delete --all` before the cold run. The warm run is the same commit, triggered right after.

| Run | Caches | Whole run |
|---|---|---|
| cold: https://github.com/max07-del/catshop-labs/actions/runs/46950081459 | empty | 134 s |
| warm: https://github.com/max07-del/catshop-labs/actions/runs/46950634828 | hit | 115 s |

**Saved 19 s on the whole run (14% faster).**

Where the saving came from:

| Step | Cold | Warm |
|---|---|---|
| docker build + push (layer cache) | 22 s | 7 s |
| unit-test job (pip cache) | 22 s | 13 s |
| QA pip install (pip cache) | 8 s | under 3 s |

The layer cache did most of the work. The whole run gains only 14% because the app is small (four dependencies, one install layer), and most of the run is fixed cost the caches cannot touch: starting four jobs, `setup-buildx-action` pulling BuildKit (about 10 s every run), and Postgres starting in QA. Runner speed after the GitHub Actions outage also varied by about 10 s between runs.
