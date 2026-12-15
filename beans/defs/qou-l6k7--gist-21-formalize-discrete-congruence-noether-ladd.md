---
# qou-l6k7
$schema: bean/1.0.0
title: 'Gist §2.1: Formalize discrete congruence Noether ladder via two-sided Groebner idealizers over [CommRing R]'
status: todo
type: task
priority: normal
tags:
    - noether
    - groebner
    - lean
created_at: 2026-12-08T14:04:39Z
updated_at: 2026-12-15T04:50:00Z
parent: qou-o9iw
---

From Gist `35e9fe5c41880fc549b66e553a6bc00b` §2.1. Generalize Hattori–Takesue (1991, DOI `10.1016/0167-2789(91)90130-2`) and Boykett (`arXiv:nlin/0312003`) discrete congruence conservation laws to non-commutative algebra towers over `[CommRing R]`: prove the idealizer quotient `N(I_L; T) = {J in A : T J - J T in I_L} / I_L` is a subalgebra closed under products and Lie brackets, admits natural emergent-invariant maps across ideal inclusions `I_{L-1} subseteq I_L`, and recovers dual-number `R_0[eps]/(eps^2)` derivation Noether conservation.

## 2026-12-15 — literature check (PR #14568)
The DOI given above for Hattori-Takesue, 10.1016/0167-2789(91)90130-2, resolves on Crossref to a different paper (Cenys, Lasiene, Pyragas, Physica D 52, 332-337). The correct citation is Physica D 49 (1991) 295-322, added as `hattori-takesue1991` without a DOI. `boykett2003` was added too.
