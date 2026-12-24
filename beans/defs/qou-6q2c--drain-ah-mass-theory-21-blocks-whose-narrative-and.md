---
# qou-6q2c
$schema: bean/1.0.0
title: 'Drain a–h mass-theory: 21 blocks whose narrative and Lean disagree'
status: completed
type: task
priority: normal
created_at: 2026-12-07T23:30:26Z
updated_at: 2026-12-24T11:41:00Z
parent: qou-lpep
---

Claimed by session cse_01Qmmkt6GDuj7Rv61te1Yp3G, thread 'Drain mass-theory proofs, blocks a–h' (claude.ai/code/session_01Qmmkt6GDuj7Rv61te1Yp3G), 2026-12-07T23:45Z. Scope: mass-theory blocks a–h in docs/audits/result-completeness-baseline.json (agreement disagree). Excluded: blocks touched by open PRs #13027, #13061, #13189.

Blocks:
- alpha-shift-torus-knot
- binding-period-involution-statistic
- canonical-closure-torus-chain
- commutative-chirality-vanishes
- confinement-nf-partial-proof
- confinement-sdp
- content-genfun-palindromic
- crystal-r-matrix-sub-lemma
- degree-one-braid-trivial-volume
- demazure-fiber-markov-trace
- diagonal-insertion-trace-expansion
- em-spectral-completeness
- exterior-square-borromean
- feynman-eigenbasis-decomposition
- frobenius-gram-matrix
- frobenius-self-duality-forces-lp-dual-extraction
- full-pole-structure-mass-trace
- gb-residue-spectral-sum
- habiro-residue-sum-equivalence
- hoefsmit-seminormal-form
- hyperbolic-knot-shape-fields

Done when: each block above leaves the baseline (result-completeness-ratchet --update) or carries a recorded reason it cannot, and the PR is handed to the merge steward.

## 2026-12-07 review pass (bean qou-9x7j): 13 more blocks need a fix

Reviewed and NOT passed; each needs a statement narrowing or Lean addition (owner card before a math PR):

- **a8-partition-function-identity**: Lean partitionCount is a value table; link to Fintype.card (Nat.Partition n) is an uninstantiated class PartitionCountBridge. Fix: prove the bridge for n<=5 (enumerate) so the identity is about p(n).
- **beta-decay-transfer-matrix**: Boxed Δ_β = ½(q−q⁻¹)·I not in Lean (only T_mix−T_nn = T_pp−T_mix); T_{3,5}-mediation sentence unformalised (caveat). Add theorem T_pp − T_mix = (½(q−q⁻¹))•1; move T_{3,5} claim out of statement. Over ℝ.
- **binding-genfun-qdifference**: Lean proves only the recurrence from an abstract annihilation identity (structure BindingQDifferenceRecurrence); item 1's derivation of the annihilation from G(qx)=RG and item 2 (confluent limit) are not in Lean. Narrow statement to item 1 with the coefficient extraction formalised, or add a Lean coefficient-extraction lemma; item 2 to prose/remark.
- **borromean-markov-trace-closed-form**: trM_borromean is DEFINED as num/den (line 192); Lean rearranges a definition. The link Markov trace of (σ1⁻¹σ2)^3 = V(B3)/[2]² and V(B3) = −u³+3u²+u−2 is not in Lean. Either compute the trace in Lean (Hecke H3 is small) or narrow the statement to "given V(B3) (Jones 1987), V/[2]² = …".
- **bring-trilog-imaginary-tate-rational**: Lean ref im_li3_zeta5_closed_form only evaluates a defined closed form at K=5. Easy fix: add a theorem specialising imLi3_zeta_hasSum (CyclotomicTrilogImaginaryReal, sorry-free HasSum Σ sin(2πm/n)/m³ = (n−1)(n−2)π³/(3n³)) at n = 5 composed with im_li3_zeta5_closed_form, and repoint lean.ref.
- **cellular-depth-filtration**: Items 1, 2, 4 formalised (F_mono, gen_mul_gen_mem, one_mem_F_iff, map_F_eq, map_F_stable_iff, aDepth_transpose, odd_component_*). Item 3 (e_λ #-fixed iff λ=λ'; ± eigenvectors; dim Z^± = ½(p(n) ± sc(n)) for char ≠ 2) has no Lean. Add Lean or move the dimension count to prose.
- **chirality-writhe-ribbon-derivation**: Lean chirality_writhe_ribbon: for fixed q, ∃ R, factor = 1 + w h ⟨c⟩ + R h². For h ≠ 0 any value has this form, so O(h²) is not captured (R must be bounded as q→1). Restate with R given by an explicit expression bounded near q = 1, or as a polynomial-in-(q−1) Taylor statement.
- **cl3-zeta5-orbit-sum-identity**: Lean orbit_sum_identity: cl3OrbitSumPredicted 5 ζ3 = −(24/25)ζ3, a defined closed form (full k=1..4 orbit) ; the statement is the half-orbit Cl3(2π/5)+Cl3(4π/5) = −(12/25)ζ(3). Neither the Clausen sum nor the factor-2 relation is in Lean. True by distribution relation Σ_{k=1}^{N−1} Cl3(2πk/N) = (N^{−2}−1)ζ(3); cite or prove, and align the factor.
- **confined-knot-binding**: Lean confined_knot_weighted_cancellation proves only W·χ_sym + W·χ_alt = 0 at (c,d) = (1,−h/2). Statement's V̂_pn = W_std(z − h/2) and the failure for Markov weights y_λ are not in Lean. Add the two theorems or narrow the statement.
- **frobenius-codim-universal**: Lean frobenius_codim_universal proves Σ (1/(d_μ τ_μ))·τ_μ = Σ 1/d_μ, a scalar identity over the class SemisimpleFrobeniusAlgebra Λ. That C_{dim_q} is central and that τ(C) = Σ c_λ τ(p_λ) (linearity of τ on the idempotent expansion) are not in Lean. Restate the Lean on Z(A) with the idempotents, or narrow the statement.
- **graded-markov-trace-from-gs-filtration**: Lean gradedTrace_exists_unique gives ∃! descended trace on J^ℓ/J^{ℓ+1} for a structure whose trace already respects the filtration (liftQ uses that hypothesis). The statement's 'if and only if tr_M vanishes on J^{ℓ+1}' (only-if direction) and the non-degenerate clause 'iff J^{ℓ+1} = 0' are not in Lean.
- **habiro-precision-ladder-equivalence**: lean.ref habiro_integral only says an integer polynomial evaluated at an integer is an integer; the statement's existence/uniqueness of the finite integer Habiro expansion is what habiro_expansion_atomic proves. Repoint lean.ref (or add a wrapper theorem) and re-review.
- **hahn-exton-second-order-qdifference**: Lean qbessel_second_order_recurrence derives the coefficientwise form of (⋆⋆) from the first-order relation (and the module has the closed forms). The converse direction of 'equivalent to' and the q → 1⁻ contraction to the classical Bessel operator are not in Lean. Add the converse (qbessel_second_order_factor may give it) and move the limit to prose.

Also noted: binding-error-amplification.lean has a second theorem using AME/CODATA ⁴He masses (measured values in a formal proof); not its lean.ref.

2026-12-08: batch 1 PR #13226 (draft, owner review): fixed bring-trilog, habiro-tail, coloured-jones (provedIn), frakD, beta-decay, cl3-zeta5 with independent passes. habiro-ladder repointed but still needs narrowing (batch 2). a8 partition bridge deferred to batch 2 (Nat.Partition card does not reduce by decide).

2026-12-08: batch 2 PR #13244 (draft, owner review): a8 partition bridge proved, habiro-ladder narrowed, graded-markov full descent (false 'generic q' aside corrected), frobenius central trace, hahn-exton power-series form; all independently passed. Batch 3 next: cellular-depth item 3, confined-knot, chirality-writhe, borromean trace, binding-genfun, older 21.

2026-12-08: batch 3 PR #13246: cellular-depth item 3 (dims narrowed to prose), confined-knot V_pn + equal-weight criterion, binding-genfun power-series iff (narrowed to polynomial R); all independently passed. Open: chirality-writhe, borromean trace, older 21.


## Batch 4 (2026-12-14, owner: "Work those")
Claimed on branch claude/mass-theory-ah-fixes-b4-1214: canonical-closure-torus-chain, confinement-nf-partial-proof, confinement-sdp, exterior-square-borromean, content-genfun-palindromic, feynman-eigenbasis-decomposition, hoefsmit-seminormal-form, chirality-writhe-ribbon-derivation, borromean-markov-trace-closed-form. The other 14 of the older 21 were fixed by siblings by 2026-12-11.


Batch 4 done 2026-12-14: PR #14269 (all 9 independently passed; gates clean). Handed to the merge steward.

## 2026-12-24 11:41Z — closed post-merge (qou-bstl audit)
Verified landed on `origin/main` (`c02fe860a7a`) via merged PRs #13226 (`7b3b3c30d6`), #13244 (`ce8f59f45c`), #13246 (`10d43c6520`), and final Batch 4 PR #14269 (`1ce1b5485ae`): all 9 remaining a–h blocks passed independent review and Lean backing (`BorromeanHeckeTrace.lean`, `RibbonTwistRemainder.lean`, 0 sorry) is on `origin/main`.
