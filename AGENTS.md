# Project instructions

## Local-only CI

All CI runs locally. Future agents must not use GitHub-hosted CI or consume
GitHub Actions credits: never dispatch, rerun, enable, or add a hosted workflow.
Use `.ci/local.sh` and `.ci/README.md`; keep workflow originals only in
`.ci/archived-workflows/`. Preserve every test gate and report unavailable
platforms explicitly. Do not register self-hosted runners or create CI tokens.
