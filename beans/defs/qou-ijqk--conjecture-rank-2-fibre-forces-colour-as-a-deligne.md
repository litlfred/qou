---
# qou-ijqk
$schema: bean/1.0.0
title: 'Conjecture: rank-2 fibre forces colour as a Deligne factor (flavour ⊠ Sp(A2))'
status: todo
type: task
priority: normal
created_at: 2026-12-18T19:23:54Z
updated_at: 2026-12-31T15:44:25Z
parent: b9cj
---


## Conjecture (open — do NOT complete while open; AGENTS.md rule 13a)

Owner ruling 2026-12-18 (Carl): the Noetherian-vacuum observability axiom is equivalent to fibre rank
n = 2, so each strand carries the 2-dim V of U_q(sl2). Result A12 (`a12-spider-functor.md`, obstruction O2,
outside the repo at /mnt/project-files/alpha-s-conditional-2026-12-18/) says the SU(3) colour junction
ε ∈ (W^{⊗3})^* cannot live on V-strands. Intended reading: colour enters as a separate Deligne factor,
flavour ⊠ Sp(A2)_p.

**Lean carrier (no instance):**
`QOU.StandardModel.RankTwoColourJunction.RankTwoColourIsDeligneFactor` in
`folio/quantum-observable-universe/lean/QOU/StandardModel/RankTwoColourJunction.lean`.
Field `product_form`: every invertible crossing S on U⊗U (U = V⊗W, V = R²) satisfying Yang–Baxter and
commuting with the fibre gauge family Gf (on V⊗V) and colour gauge family Gc (on W⊗W) equals
c • (X ⊗ Y) (transported by `tensorTensorTensorComm`) for a unit c. Claimed only for the intended families
(U_q(gl2) via Jimbo coproduct, U_p(gl3)); false for degenerate (e.g. empty) families.

**Proved in the same file (sorry-free, std 3 axioms):** `no_K_invariant_odd_tensor`,
`no_trivalent_vertex_rank_two` — the K-weight part of O2: for q not a root of unity and R a domain, the
K-invariant subspace of V^{⊗n} is 0 for odd n. Only K-invariance is used; a U_q(sl2)-invariant is K-invariant.

**Evidence, not proof:** A12 O1 (braided ⇒ quadratic crossing) and A2 Theorem A (nine product lines of the
equivariant commutant). Ref: [kuperberg1996spiders].

**Next honest step:** prove `product_form` from the commutant decomposition
End_{Gf×Gc}(U⊗U) = End_{Gf}(V⊗V) ⊗ End_{Gc}(W⊗W) plus Yang–Baxter (rank-one-tensor argument), at least
for W = R³ with the U_p(gl3) generators; or find a counterexample (a sum of two product terms solving YB).

## 2026-12-19 progress (thread "Finish colour SU(3) and strong CP")
- Reduction proved symbolically (branch `claude/rank2-deligne-product-form-2026-12-19`, commit 25fe93746; preregistered probe `computations/probes/rank2_deligne_product_form/`, audit `docs/audits/2026-12-19-rank2-deligne-product-form-reduction.md`).
- Assuming the gauge commutant on U ⊗ U is span{1,g} ⊗ span{1,h}: every invertible braided S = a + bg + ch + dgh has ad = bc (product form) whenever pq(q²−1)(q²+1)(p²+1)(p⁴+p²+1) ≠ 0. 18/18 non-product ratio patterns give the unit ideal.
- Exceptions only at q = ±1 or [3]_p = 0. p = q is NOT exceptional.
- Still open (do not complete): the commutant input (quantum Schur–Weyl, 2 factors) and a Lean statement. Next: ring-first Lean of the 18-case split.
- 2026-12-19 later: Lean done for the block-level step (commit 7b4cfbf99, `QOU/StandardModel/RankTwoProductForm.lean`): `braidTwo_cases`, 18 case lemmas, `product_form` (s11 s22 = s12 s21) under explicit genericity incl. [3]_q ≠ 0 and p² ≠ 1. Sorry-free, axioms propext/choice/Quot.sound, lean -j 1 236 s, strangler clean. Still open: the commutant / block-decomposition input and the link to the class over arbitrary Gf, Gc. Bean stays open.

- 2026-12-19 commutant input (branch claude/gauge-commutant-tensor-2026-12-19, head cc828030d, no PR yet, awaiting owner card): GaugeCommutantTensor.joint_commutant (tensor splitting), GaugeCommutantGl2.gl2_commutant (+ gl2G_commutes), GaugeCommutantGl3.gl3_commutant (+ gl3H_commutes), flavour_colour_commutant: commutant on (VxV)x(WxW) = span{1x1,1xh,gx1,gxh}, over a domain, q,p units, not +-1, square not -1. Ring-first explicit kernels, standard axioms. Uses only Cartan + E generators (F not needed). Still open: link to the RankTwoColourIsDeligneFactor class (basis transport, combine with product_form of PR 15880). Faithfulness and Matrix-free blocks: Koszul-dual thread. Bean stays open.

## 2026-12-19 13:45Z basis-free restatement
Owner card "Restate basis-free first". PR 15880 head fcbf9b7850: RankTwoProductForm.lean now works in an R-algebra with two commuting braided Hecke pairs (TL on flavour side); faithfulness = linear independence of 30 words; product_form gives a d = b c. Strangler clean, compute green, KG pass. PR 15906 (gauge commutant) rewrite pending. Bean stays open.

## 2026-12-19 faithfulness discharged on the model (PR 16013)
Owner asked (15:25Z) to use the highest-weight commutant (PR 15906, full gl2/gl3 highest-weight proofs) to close derivation gaps. PR 16013 (branch claude/rank2-product-form-closed-2026-12-19, stacked on 15880 + 15906): RankTwoProductFormModel.lean builds three strands of V (x) W (V rank 2, W rank 3, Jimbo), proves the 30 words independent (flavour_indep, colour_indep by triangular entry certificates, tens_indep by linearity), and product_form_model: a d = b c with no faithfulness hypothesis. Sorry-free, standard axioms. Uses Module.End (T3 crossing, held with 15891/15906 until the owner's T3 card). Still open: lemma identifying S's coefficients with flavour_colour_commutant's c1..c4 across the two spaces; the conjecture over arbitrary gauge families (TensorProduct carrier, PR 15575). Bean stays open.
- 2026-12-19 15:55Z PR 16013 head 739a0684ec adds RankTwoProductFormGlue.gauge_crossing_product_form: S on (VxV)x(WxW) commuting with gl2 x gl3 generators, whose strand 1-2 and 2-3 placements braid, is c1 1x1 + c2 1xh + c3 gx1 + c4 gxh with c1 c4 = c2 c3. The Jimbo-model chain (commutant -> product form) is closed with no faithfulness hypothesis. Open: arbitrary fibres (TensorProduct carrier, PR 15575). Bean stays open.

- 2026-12-25 14:30Z: claimed by thread "Attack the α_s conditional" for the last link: transport the Jimbo-model chain (RankTwoProductFormGlue.gauge_crossing_product_form) to the TensorProduct carrier of DeligneFactor.lean, i.e. an instance of RankTwoColourIsDeligneFactor for the intended gl2 / gl3 gauge families (W = R³). Bean stays open until that instance is sorry-free.
- 2026-12-25 PR #19243 (branch claude/deligne-factor-instance-2026-12-25, head 80c05bc23d, ready for review): DeligneFactorInstance.deligneFactor_intended proves RankTwoColourIsDeligneFactor for the transported gl2 (K,E) x gl3 (L0,L1,E1,E2) families over a FIELD, hypotheses as gauge_crossing_product_form. Standard axioms. Still open: domain case (needs IsUnit S or Bezout), and the docstring's degenerate-family failure claim (paper only: Jimbo gl6 crossing is not a product). Bean stays open.
- 2026-12-25: PR #19243 head f56dfdc967 adds DeligneFactorDegenerate.not_deligneFactor_empty (class fails for empty families, 2 ≠ 0; non-vacuous). Only the domain case remains open.
- 2026-12-25 17:35Z: claimed by thread "Attack the α_s conditional" for the domain case. Plan: rank-one 2x2 split (ad = bc ⇒ column × row) holds over a domain iff it is a DecompositionMonoid (pre-Schreier); GCD domains included, Z[√-5] fails. Then restate deligneFactor_intended over [CommRing R] [IsDomain R] [DecompositionMonoid R]. Bean stays open.
- 2026-12-25 17:45Z: domain case done on branch claude/deligne-factor-domain-2026-12-25 (head 613cee83c6, no PR yet; card first). RankOneSplit.lean: rankOneSplits_iff_decompositionMonoid (rank-one 2x2 splits iff every element primal, over CancelCommMonoidWithZero); deligneFactor_intended_of_decomposition over [CommRing R] [IsDomain R] [DecompositionMonoid R], same ten hypotheses. Standard axioms, lean-direct exit 0. Remaining: whether the class holds over a non-pre-Schreier domain by another route (rank_one_factor was the only field step; the condition is necessary for that proof, not shown necessary for the class). Bean stays open.
- 2026-12-25 18:00Z: pre-Schreier is NOT necessary. Branch claude/deligne-factor-domain-2026-12-25 head 653838f2d5 (e0c562a579): deligneFactor_intended_of_domain over any [CommRing R] [IsDomain R], same ten hypotheses. The braid defect gives b·c·(c+dτ)=0 and b·(c+dq)(b+dπ)=0, so with all coefficients nonzero S = d(g−τ)(g′−π) = d·g⁻¹⊗h⁻¹; a zero coefficient splits trivially. Standard axioms, lean-direct exit 0 (re-checked by the thread). PR waits on owner card. For the intended families the conjecture is now proved over every domain; arbitrary gauge families are not covered, so the bean stays open pending owner decision.

## 2026-12-31 — b9cj closure sweep (qou-sw31, https://claude.ai/code/session_01EucfRpmx5vQ5s5BZrP4uTV)

Status note; not closed. PR #19470 (merge e2bd8c921d, 2026-12-26) put RankTwoColourJunction/RankOneSplit.lean on main and generalised DeligneFactorInstance.deligneFactor_intended from fields to any [CommRing R] [IsDomain R], under the same ten hypotheses (gauge_crossing_product_form). The domain case listed as open on 2026-12-25 is therefore on main. Whether this settles the conjecture block (what the ten hypotheses still assume) is a statement-level question for the block's owner, so the bean is left open here.
