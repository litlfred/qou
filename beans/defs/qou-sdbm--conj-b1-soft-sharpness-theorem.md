---
# qou-sdbm
$schema: bean/1.0.0
title: Prove or refute conj:b1-soft-sharpness-theorem (non-vanishing depth-2 regulator)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - conjecture-tracking
created_at: 2026-12-08T00:45:00Z
updated_at: 2026-12-27T18:03:57Z
parent: qou-vwtg
---

folio/quantum-observable-universe/appendix-surreals/b1-soft-sharpness-theorem.ts was demoted from prop: to conj: on 2026-12-08 (owner card 2026-12-08). Its Lean (QOU.AppendixSurreals.B1SoftSharpnessTheorem.b1_soft_sharpness) combines two hypothesis fields of an uninstantiated context class.

The two external inputs are classical: Borel's rank theorem (borel1974) gives rank K_{2n-1}^ind(F) (x) Q >= r_2 >= 1, and D(z) != 0 for non-real z (D(z) is the volume of the ideal tetrahedron with vertices 0, 1, infinity, z; milnor1982). The paper's own step is the identification of the depth-2 component of tau_arch(Li_2^q(z_K)) with the class of [z_K] and its regulator D(z_K), which is conj:depth-2-identification-bloch-suslin (qou-d61q).

## Done when
qou-d61q is resolved and a Lean statement over a formal model of tau_arch proves the non-vanishing from it (with Borel and D(z) != 0 as cited hypotheses or proved), after which the block is restored to prop: with an agreement review; or the identification is refuted.

2026-12-27: proved as `QOU.Transcendental.MassTheory.depth_two_regulator_ne_zero` on the same branch as qou-d61q; same card.

2026-12-27: same PR #20866. Complete this bean when it merges.



## 2026-12-27 16:25Z
Proved and approved by the owner; in litlfred/qou#20866, which is with the merge thread. Close this bean when that PR merges.

2026-12-27: PR #20866 merged into main as 0dff95290e (18:01Z). Proved as QOU.Transcendental.MassTheory.depth_two_regulator_ne_zero.
