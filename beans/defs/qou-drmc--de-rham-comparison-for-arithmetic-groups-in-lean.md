---
# qou-drmc
$schema: bean/1.0.0
title: De Rham comparison for arithmetic groups, then Borel's stable range, in Lean
status: in-progress
type: task
tags:
    - lean-formalisation
created_at: 2026-12-22T23:11:24Z
updated_at: 2026-12-22T23:11:24Z
parent: qou-g7f9
---

Items 4 and 6 of qou-g7f9: compare the cohomology of a discrete group acting on a symmetric space with invariant differential forms, then prove Borel's stable-range theorem. Project thread "Prove de Rham comparison for arithmetic groups", session https://claude.ai/code/session_01Qmmkt6rFnga8TqzgAfJNRa. litlfred, 2026-12-22 22:57Z: "Do all formalization that is necessary".

## Route
The symmetric space of GL_N(R) is the set of positive definite symmetric forms, and that of GL_N(C) the positive definite Hermitian forms. Both are open convex cones in a real vector space, and so are finite products of them. So the comparison can be done with Mathlib's forms on normed spaces (extDeriv), for a group acting smoothly and properly discontinuously on an open star-shaped set. No manifold is needed for Borel's theorem. The version for a contractible manifold is more general and needs forms on manifolds (qou-jvua, not claimed here).

## Slices
- S1 Duality: H^n(G; Hom(A, E)) = Hom(H_n(G; A), E) for E injective over any commutative ring k. Over a field, E = k.
- S2 Acyclic resolutions compute group cohomology: 0 -> A -> C^0 -> C^1 -> ... exact with C^i acyclic gives H^n(G; A) = H^n of the invariants of C.
- S3 Poincare lemma for smooth forms on an open star-shaped set.
- S4 Acyclicity of the G-module of smooth forms, for a properly discontinuous action, by a smooth partition of unity.
- S5 Comparison: H^n(G; R) = H^n of the G-invariant forms.
- S6 Forms invariant under the real group: the relative cochains C^*(g, K), closed on symmetric spaces. Definition of C^*(g, K) from "Prove relative Lie algebra cohomology of gl_N".
- S7 Borel's stable range. Needs Siegel sets from qou-rdgl.

## Done when
S1 to S7 are proved in Lean with no sorry and no new axioms. A finished slice does not close this bean.
