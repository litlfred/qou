---
# qou-qd8k
$schema: bean/1.0.0
title: 'GAP: L self-adjoint on each weight block B_s, giving the alpha=s little q-Jacobi basis'
status: completed
type: task
priority: normal
created_at: 2026-11-27T22:02:56Z
updated_at: 2026-11-27T22:35:01Z
blocking:
    - qou-pa7n
---

From PR #9746. Block pairings proved nondegenerate (q_ns_block_pairing_nondegenerate.lean); #9714 gives h(X+a.X-b) = -q^{2(s-1)} h(a.Lb). Open: L self-adjoint for the block pairing, so eigenpolynomials on B_s are orthogonal (expected little q-Jacobi, alpha = s). Model: OqSU2LittleQJacobiBasis.lean (s = 0). Feeds qou-pa7n (q-NS Part A).



2026-11-27: Self-adjointness proved, sorry-free, in PR #9785 (QOU/FluidDynamics/q_ns_block_self_adjoint.lean). lap_block_self_adjoint gives <Lb P,Q>_s = <P,Lb Q>_s for every s = r+1, and lap_block_eigen_orthogonal gives orthogonality of eigenvectors with distinct eigenvalues. Still open, so the bean stays open: distinctness of the diagonal of Lb r, which gives the polynomial eigenbasis (little q-Jacobi with alpha = s).



2026-11-27 (later): PR #9785 merged. Follow-up PR #9791 proves the rest: distinct diagonal (closed form bdiag_mul_eq, bdiag_injective), an eigenpolynomial of every degree spanning K[X] (blockPoly_span), orthogonal with nonzero norms (blockPoly_orthogonal, blockPoly_norm_ne_zero). Complete this bean when #9791 merges. Only the match to a classical little q-Jacobi normalisation is left, which is cosmetic, not a gap.



2026-11-27: closed. PR #9785 (per-block self-adjointness) and PR #9791 (full eigenbasis blockPoly r n, orthogonal under the block pairing, nonzero norms) are both merged, sorry-free, in QOU/FluidDynamics/q_ns_block_self_adjoint.lean. Matching blockPoly to the classical little q-Jacobi normalisation p_n(x; q^{2s}, 1 | q²) is cosmetic and not done.
