---
name: merge-authority-2026-12-03
description: Merge delegation for the merge thread, qou plus platform repos, runs to ~2026-12-05 14:05Z
metadata:
  type: project
---
The merge thread (cmsg_011bkBLBMGfXd4kzKFRJBWKuQkkT6nSKarbH8ZGCjoc5Q2) may merge green, functionally complete PRs until ~2026-12-05 14:05Z (user extensions 2026-12-03 23:47Z and 2026-12-04 07:18Z: "merge all green ready/repin as needed + 12 hrs").
Platform repos (user card tap 2026-12-04 08:45Z, "Yes, standing approval"): the thread may add `ready-to-merge`/`release` labels and merge green PRs in cat-harness, cat-harness-tools, folio-assistant-core, folio-assistant-sci, fhir-harness, smart-base, folio-assistant (added 08:48Z). Excluded: drafts, failing checks, who-iris (app not installed), and anything touching repo settings or secrets.
**Why:** labels drive the auto-merge bot; the guard needs `release` before it runs the full tier. The auto-mode classifier blocks labelling unless a tap names it.
**How to apply:** after core merges, repin folio-assistant-core in qou and run Site publish. See [[qou-publish-route]].
