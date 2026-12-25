---
# qou-7l5v
$schema: bean/1.0.0
title: 'O_q(SL3): minimal definition + PBW normal form in Lean (base for SU(3) Haar rows)'
status: in-progress
type: task
parent: qou-rtxm
priority: normal
created_at: 2026-12-13T04:16:27Z
updated_at: 2026-12-23T07:40:00Z
---

2026-12-13: step 1 done: OqMatDefs.lean (O_q(M_n) FRT quotient, relations, lift). Next: qdet for n=3, O_q(SL3), spanning by ordered monomials, then independence via a representation.

2026-12-13 queued from Peter-Weyl thread: class SU3FundamentalWeights (w_{j+1}/w_j = q^2, h(u_ij S(u_kl)) = delta_il delta_jk w_j) as a named Conditional hypothesis; derive ratio from S^2(u_ij)=q^{2(i-j)}u_ij plus modularity. Needs first: qdet n=3, coproduct, antipode on O_q(SL3) (none exist yet in OqMatDefs).

Step 2: OqMatQdet.lean (qdet2, qdet3, qdet2_comm) pushed on PR 14012. Next: qdet3 centrality, coproduct, SU3FundamentalWeights.

Step 3: SU3FundamentalWeights Conditional class pushed (PR 14012). Open: qdet3 centrality, coproduct, derive ratio q² from S²(u_ij)=q^{2(i-j)}u_ij + modularity.

Step 4: OqMatCoprod.lean (PR 14140): cop_isFRT3 — coproduct matrix satisfies FRT for n=3 over a field (36 instances by one tactic). Next: Δ(qdet3)=qdet3⊗qdet3, centrality, quotient O_q(SL3).

PREREG 2026-12-13 (ratio gap): Literature (not in held library; Woronowicz 1987 Thm 5.7 orthogonality, Klimyk-Schmuedgen 11.4): h(u_ij S(u_kl)) = delta_il delta_jk * F_jj / tr F with F = diag(q^{2 rho}) the S^2-modular matrix of the fundamental. Claim to test: S^2(u_ij) = q^{2(i-j)} u_ij (convention-fixed) and modularity h(ab)=h(b sigma(a)) force w_{j+1}/w_j = q^2. Falsifier: any convention in which S^2 diagonal weights are not geometric with ratio q^2. Attack: after Delta(qdet3) and antipode on O_q(SL3); conditional step possible earlier: derive ratio from S^2 + modularity abstractly (class with S^2 and sigma fields).

Step 5: qdet3_central (OqMatQdetCentral.lean, stacked on PR 14140). Next: Delta(qdet3)=qdet3⊗qdet3, quotient O_q(SL3), antipode.

Step 6: Delta3 (OqMatCopHom.lean, PR 14166). Next: Delta3(qdet3)=qdet3⊗qdet3 via (a) vanishing of q-antisymmetrised x_{k,σ} for repeated k, (b) x_{0τ0}x_{1τ1}x_{2τ2} reorder to (-q)^ℓ(τ)-weighted qdet3 form.

## Filed 2026-12-15

Filed under milestone qou-rtxm (Lean / Mathlib foundations (a Lean formalisation item)) in the round-3 unfiled sweep (thread "Drain figure and chore backlogs").

## 2026-12-22 claimed
Thread "Work the backlog, lane 1 of 3 (evening)": step 7, Delta3(qdet3) = qdet3 (x) qdet3, then the quotient O_q(SL3).
### Steps 7 and 8 done (local branch wip-oqsl3; copies in /mnt/project-files/backlog-lanes-2026-12-20/)
`OqMatGroupLike.lean`: `Delta3_qdet3` (Delta(qdet3) = qdet3 (x) qdet3), from the q-alternating row minors `minor2`, `minor3`. `OqSL3.lean`: `mul_cof`, `cof_mul` (x cof = cof x = qdet3), `OqSL3` = O_q(M3)/(qdet3 - 1), `u_mul_v`, `v_mul_u`, `lift`, `comul`, `counit`. Any CommRing, any unit q, standard axioms.
### Steps 9 to 11 done, 2026-12-22 (same branch and copies)
`OqCofactorFRT.lean` (minors satisfy the reversed FRT relations), `OqSL3Hopf.lean` (`HopfAlgebra` instance, `antipode_u`, `antipode_antipode_u`: S^2(u_ij) = q^{2(i-j)} u_ij), `OqSL3HaarWeights.lean` (nine generators linearly independent, via explicit dual functionals; `haar_pairing`; `fundamentalWeights`: every normalised bi-invariant functional is an instance of `SU3FundamentalWeights`, so the ratio q^2 is a theorem). Any CommRing, any unit q, standard axioms; no modularity needed.
Open: existence of the invariant functional; PBW basis (spanning and independence). Waiting on a card for the PR.

### 2026-12-23: the structure for every n
Thread "Prove cited information and knot results in Lean". Over any CommRing, any unit q, every n: `OqMatBialgebra` (bialgebra), `OqMatMinors` (minors as coefficients of the coaction on the quantum exterior algebra, Laplace, `comul_qdet`), `OqMatCofactor` (`minor_transpose`, cofactors, `qdet_mul_comm`), `OqMatLeibniz` (sum over permutations), `OqSL` (`instHopfAlgebraSL`, `antipode_slx`, `slCoaction_top`), collected in `quantum_volume_form`. Files and bundle: /mnt/project-files/milestone-drain-2026-12-22/round5/oqsln/. Waits for an owner card. It covers steps 2 to 9 above for n = 3; still separate: S^2(u_ij), independence of the generators, Haar weights, invariant functional, PBW basis.

- 2026-12-23: the structure for every n is PR litlfred/qou#18155 (issue #18154), approved by the owner on a card. S^2 on the generators is proved too (round5/oqsln/CompactQuantumMetrics/OqSLAntipodeSq.lean), left for lane 1, which builds the Haar weights on it.

- 2026-12-23 09:26Z: PR 18155 merged. Open here: the Haar weights for every n (lane 1), the invariant functional, the PBW basis.

## 2026-12-25 note from qou-oqm2
Thread "Prove the quantum plane is Noetherian" is generalising `MathlibExt/SkewMonomialNoetherian.lean` to leading-term shifts: generators act on a PBW basis as unit·b_{m+e_i} plus terms strictly lower in a monomial order ⇒ left and right Noetherian (bean qou-oqm2, branch claude/filtered-skew-hilbert-2026-12-25). Once the O_q(SL3) PBW basis here lands, O_q(SL3) Noetherian should follow from it directly.
