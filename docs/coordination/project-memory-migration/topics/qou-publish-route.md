---
name: qou-publish-route
description: How the qou site + PDF republish works from a cloud container, and what it leaves untouched
metadata:
  type: reference
  modified: 2026-12-02T16:38:04.175Z
---
Republish (verified 2026-12-02, gh-pages dc9d67a65d from main 0a23766f1):
- `bash scripts/setup-folio-assistant.sh` then `bash cat-harness-tools/scripts/install-tex.sh` (~15 min) once per container.
- Worktree checked out as branch `main` at origin/main, then `bash scripts/publish-main-local.sh --deploy` (~60 min). Builds site, /en/accuracy/, PDF export at en/quantum-observable-universe/export/, pushes gh-pages.
- It does NOT touch README-linked `papers/quantum-observable-universe/*.pdf`; those need a separate copy from build/site-pdf/.
- ACCURACY.md is generated: `scripts/generate-accuracy-scorecard.py --write/--check`; row labels from computations/scorecard_epistemic_status.py.
- Owner (2026-12-02): "when new results come in republish site and pdf... watch main".
- mtower_colour_fidelity.py is very slow (n=4 row ~20 min); compute-improvement target.
