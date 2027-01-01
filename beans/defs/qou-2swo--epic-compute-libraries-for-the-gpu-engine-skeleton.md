---
# qou-2swo
$schema: bean/1.0.0
title: 'EPIC: compute libraries for the GPU engine (skeletons, issue #11112)'
status: completed
type: epic
priority: normal
tags:
    - compute
created_at: 2026-12-03T21:55:52Z
updated_at: 2027-01-01T05:18:00Z
parent: qou-10v9
---

Owner 2026-12-03: sketch the compute libraries the GPU design (#11098, PR #11101, option B) implies. Issue #11112. Crates: qou-modular, qou-tower, qou-scene, qou-shaders (this thread). Owned elsewhere: qou-mesh (PR #11108: q-barycentric subdivision, star-triangle, dual graph, conductances), qou-visualizer-wasm Stage 0 (design thread), mtower MPFR kernel in hecke-engine (PR #10969). Later: a wasm binding crate for the new core (excluded from the workspace like the other wasm crates), a native wgpu runner crate. Rule: the exact CPU path is the default and checker; mod-p and float results are candidates until CRT is stable under one extra prime and matches the exact gate at q = 3/2.

2026-12-03: skeleton in PR #11114 (branch claude/project-thread-nw8u73). Stays open for the remaining items listed above.

2026-12-03 22:09Z: skeleton merged to main (PR #11114). Remaining items above still open.

## 2026-12-25 — epic goal re-checked, stays open (thread "Drain work items on epics")
All children are closed. Checked on main c111686de3: qou-modular, qou-tower, qou-scene, qou-shaders and qou-shaders-native (the wgpu runner) exist. The remaining item, a wasm binding crate for the new core (qou-modular / qou-tower / qou-scene), is not on main.

## Pass-2 Consolidation (2027-01-01, Owner Option B)

Status set to `completed` (preserved/merged into `qou-myts`). All 4 GPU compute crates (`qou-modular`, `qou-tower`, `qou-scene`, `qou-shaders`) + native `wgpu` runner landed on `origin/main` (PR #11114); deferred wasm-crate note preserved in `qou-myts`.
