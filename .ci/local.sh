#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "$0")/.."
python3 .ci/check-no-hosted-ci.py
if [[ "${1:-}" == "--check" ]]; then
  bash -n "$0"
  exit 0
fi
mkdir -p .ci/logs
ci_log=".ci/logs/$(date -u +%Y%m%dT%H%M%SZ)-$$.log"
printf 'Local CI log: %s\n' "$ci_log"
exec 3>&1
exec > "$ci_log" 2>&1
trap 'result=$?; echo "Local CI exit=$result; log=$ci_log"; cat "$ci_log" >&3; exit "$result"' EXIT
npm ci
npm test
npm run check
npm run check:public
npx playwright install chromium
npm run test:browser
npm run package
python3 - <<'PYTHON'
import json, os, pathlib, shutil, subprocess, tempfile, zipfile
root = pathlib.Path.cwd()
version = json.loads((root / "manifest.json").read_text())["version"]
extracted = tempfile.mkdtemp(prefix="azure-packaged-extension-")
try:
    with zipfile.ZipFile(root / "release" / version / f"azure-devops-niceties-{version}.zip") as archive:
        archive.extractall(extracted)
    subprocess.run(["npm", "run", "test:browser"], check=True,
                   env={**os.environ, "AZURE_NICETIES_EXTENSION": extracted})
finally:
    shutil.rmtree(extracted)
PYTHON
npm run test:publisher
