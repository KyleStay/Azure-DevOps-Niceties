# Local CI

Run `bash .ci/local.sh` from the repository. It prints the log path at startup and displays the log at exit.
`bash .ci/local.sh --check` verifies only the local-only guard and shell syntax; it does not run project tests. Failures propagate with nonzero status.

Node 22, Python 3 and Playwright Chromium. Preserves unpacked and exact ZIP browser checks, public checks, tests, packaging and publisher tests. Linux needs Playwright system dependencies installed in a local environment; macOS uses its native browser dependencies. QA images stay in their original local paths; no artifact upload. The generated GitHub Pages workflow remains active for `main:/docs`. GitHub rejected the prior disable attempt (HTTP 422). Merging changes to that publishing source can run the hosted deployment, so resolve this gap before merging.

Original workflows remain byte-for-byte under `archived-workflows/`; their tests are the coverage reference, not executable hosted triggers. No self-hosted runner registration or GitHub token is needed. Deployment, release publishing and issue automation are not invoked. Existing GitHub logs/artifacts and their retention settings remain untouched.
