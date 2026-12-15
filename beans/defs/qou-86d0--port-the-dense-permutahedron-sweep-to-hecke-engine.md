---
# qou-86d0
$schema: bean/1.0.0
title: Port the dense permutahedron sweep to hecke-engine gb_nf_reducer
status: completed
type: task
priority: high
tags:
    - graph-theory
created_at: 2026-11-29T17:10:47Z
updated_at: 2026-12-14T23:45:46Z
parent: qou-tpzf
---

gb_nf_reducer uses the same sparse BTreeMap right-multiplication rule as gs-basis. Port DensePermutahedron (PR #10380) with the hybrid sparse-to-dense switch; benchmark against the current path on the nuclear chain inputs; output must be identical (exact BigRational Laurent). Done when: benchmark table and identical-output test merged.

Report: /mnt/project-files/braid-graph-rewrites-2026-11-29/report.md (thread 'Explore braid relations as graph rewrites', 2026-11-29). Issue #10379.

## 2026-12-14 — reconciled: completed (milestone drain wave 2, batch B, qou-sfms)
Verified on main @ bef0c2941dd. Session https://claude.ai/code/session_01Qmmkt5rgZTGsBSSqJSYpHA.
Done on main: PR #10879 "Completes beans qou-86d0": `DensePermutahedron` hybrid sparse-to-dense reducer in `crates/hecke-engine/src/gb_nf_reducer.rs`, identical-output test `test_dense_and_hybrid_match_legacy_pos_inv_avg`, benchmark table in the PR body and witness `computations/probes/hecke-dense-and-seminormal-mpfr-speedup.witness.json`. Matches Done-when.
