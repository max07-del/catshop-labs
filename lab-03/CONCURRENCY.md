# Concurrency

```yaml
concurrency:
  group: ${{ github.workflow }}-${{ github.ref }}
  cancel-in-progress: ${{ github.ref != 'refs/heads/main' }}
```

- **Cancelled:** https://github.com/max07-del/catshop-labs/actions/runs/46946701514 (push of `823f668`)
- **Replaced it:** https://github.com/max07-del/catshop-labs/actions/runs/46946776286 (push of `1cb4b87`, green)

Two pushes reached `lab-03` 22 s apart (GitHub delivered them late after the Actions outage). Both were in the group `pipeline-lab-03-refs/heads/lab-03`, so the second run cancelled the first.

**Why that was safe:** on a feature branch the cancelled run leaves at most an image tag nobody uses. `promote` never ran, so `published.txt` was not written, and the newer commit was tested and published instead.

**Where it would not be safe:** on `main`. A cancel between the push and `promote` would leave a published image with no record of passing QA. That is why `cancel-in-progress` is `false` on `main`: the next run waits instead.
