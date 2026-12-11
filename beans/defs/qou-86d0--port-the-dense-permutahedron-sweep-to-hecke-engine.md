---
# qou-86d0
$schema: bean/1.0.0
title: Port the dense permutahedron sweep to hecke-engine gb_nf_reducer
status: todo
type: task
priority: high
tags:
    - graph-theory
created_at: 2026-11-29T17:10:47Z
updated_at: 2026-11-29T17:14:42Z
parent: qou-tpzf
---

gb_nf_reducer uses the same sparse BTreeMap right-multiplication rule as gs-basis. Port DensePermutahedron (PR #10380) with the hybrid sparse-to-dense switch; benchmark against the current path on the nuclear chain inputs; output must be identical (exact BigRational Laurent). Done when: benchmark table and identical-output test merged.

Report: /mnt/project-files/braid-graph-rewrites-2026-11-29/report.md (thread 'Explore braid relations as graph rewrites', 2026-11-29). Issue #10379.
