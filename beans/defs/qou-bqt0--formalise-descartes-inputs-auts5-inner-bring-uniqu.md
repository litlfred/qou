---
# qou-bqt0
$schema: bean/1.0.0
title: 'Formalise Descartes inputs: Aut(S5) inner, Bring uniqueness among genus-4 S5-curves'
status: in-progress
type: task
priority: low
tags:
    - lean
    - brings-surface
created_at: 2026-12-11T21:10:52Z
updated_at: 2026-12-22T15:30:00Z
parent: qou-rtxm
---

Owner ruling 2026-12-11 (Formalise now). QOU/BringsSurface/DescartesRigidity.lean proves the equivariant rigidity and terminality argument of thm:descartes. Hypotheses still cited: (a) every automorphism of S5 is inner (Hoelder; provable in Lean via transpositions mapping to transpositions by centraliser order); (b) a genus-4 curve with faithful S5-action is Bring's curve with Aut = S5 (edge1978, weber2005); (c) Riemann-Hurwitz and cyclic point stabilisers. Block: brings-surface/descartes.

2026-12-15 (thread "Build Riemann-surface and Bring Lean layer", session_01Qmmkt6KbKDCAexMvPyNHc9): item (a) PROVED. MathlibExt/PermFiveAutInner.lean `PermFiveAut.mulAut_eq_conj` / `conj_surjective`: every automorphism of S5 is inner. Sorry-free, standard axioms. PR #14642 (issue #14641), head b3613007c. Items (b) Bring uniqueness and (c) Riemann-Hurwitz with cyclic stabilisers remain; keep open.


2026-12-22 (thread "Prove cited descent and Bring results in Lean", session_01Qmmkt5SFscHwDpFEuB2awc): claimed (round-5 lane R5-N2, second half).
