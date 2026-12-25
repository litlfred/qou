# N46 as co-amenability in a general braided category, and the Morrison–Peters–Snyder survivors

Date: 2026-12-13. Preregistration: `2026-12-13-n46-coamenability-braided-preregistration.md`
(commit af1f9001b, before any Lean ran). Synthesis attack A1 (PR 14200), with B3 and B5 in
passing. Lean: `QOU/BraidsAndKnots/FibreCoamenabilityBraided.lean`.

## Result in one line

For any generator X of any rigid braided category, a faithful fibre functor is co-amenable
exactly when its rank equals FPdim(X). So N46 restated as co-amenability says "the fibre functor
preserves Frobenius–Perron dimension", and the number 2 comes from the category (Temperley–Lieb,
FPdim V = 2), not from the functor. N46 stays a premise; the N-count does not fall.

## Literature

Kyed 2008 Thm 4.3–4.4 (Kesten criterion); Neshveyev–Tuset 2014 §2.7 (co-amenability and the
dimension function); EGNO 2015 §3.3 (FPdim as growth rate); Bichon 2003 (TL fibre functors of
every rank n ≥ 2); Banica–Vergnioux 2009 Prop 2.1; Morrison–Peters–Snyder 2017 (arXiv
1501.06869), as read in PR 14197. All held as references. Prior corpus work, not repeated:
PR 14108 (`FibreCoamenability.lean`, TL Kesten ⇔ n = 2), PR 14188 (`FibreGrowthWeakPremises.lean`).

## Predictions against outcome

| | Prediction | Outcome |
|---|---|---|
| P1 | Co-amenable ⇔ n = d, from the two inequalities alone, for any period p ≥ 1 | **Confirmed.** `coamenable_iff_eq_FPdim`; also `le_rank_of_FPdim` (d ≤ n always). The only new arithmetic is an exponential-gap lemma via Bernoulli, `2a^a ≤ (a+1)^a`. |
| P2 | TL instance gives N46 | **Confirmed.** `tl_FPdim` (Catalan bounds proved), `tl_coamenable_iff_eq_two`, `tl_three_not_coamenable`. |
| P3 | Rank-3 survivor is the adjoint shadow of rank 2 | **Confirmed.** `adjoint_coamenable_iff`: a rank-n TL fibre has rank n² − 1 on V₂; co-amenable there (FPdim V₂ = 3) iff n = 2. |
| P4 | MPS does not narrow the TL rank | **Confirmed.** `survivor_rank`: in any category with generator FPdim d, co-amenability forces rank d (3 for SO(3)_q, 7 for (G₂)_q). It never chooses the category. Agrees with the N46 thread's 21:26Z finding. |
| P5 | Colour sector is outside MPS | **Confirmed for sl₃, now formalised (see addendum).** W is not self-dual (3 ⊗ 3 = 3̄ ⊕ 6 has no invariant), and the self-dual adjoint 8 has two invariant trivalent tensors (f and d), above the MPS bound of 1. So MPS does not narrow the colour rank to {3, 7}. For a general Hecke symmetry with Λ³W ≅ 𝟙, self-duality of W is not settled here. |

## What this changes

- **The question moves from the functor to the category.** Under co-amenability, "why rank 2"
  becomes "why the generating object is the TL object (FPdim 2, no trivalent vertex)". That is a
  categorical datum, which the owner's braided-monoidal framing makes visible.
- **The rank-3 "survivor" is not a rival.** SO(3)_q is the even part of TL; its rank 3 = 2² − 1 is
  what rank 2 restricts to. Only (G₂)_q (rank 7) is a separate category.
- **B3 in the same theorem.** The colour object W (p = 3, invariants in W^{⊗3k}) is covered by
  `coamenable_iff_eq_FPdim` once its FPdim data are supplied: co-amenable ⇔ dim W = FPdim W.
  FPdim W = 3 is the Hecke-rank data of PR 14174, not proved here.

## Inputs taken as hypotheses (cited, not formalised)

- FPdim data of V₂ (counts with growth 3^k, Riordan type) and of the (G₂)_q generator (growth 7^k).
- Faithfulness of the fibre functor (`InvariantsFit`).
- Co-amenability itself: a premise, no instance.

## Verification

- `scripts/lean-verify.sh` (lean-direct, `-DautoImplicit=false -s 65536`): exit 0, sorry-free.
- `#print axioms` on the three main theorems: propext, Classical.choice, Quot.sound only.
- `scripts/strangler-ratchet-diff.py --base origin/main`: clean on all 13 ratchets.
- Over ℕ: no q, no reals, no C*-algebras, no measured values.

## Scope

Scope (a) throughout: a restatement and a narrowing of where the question lives. Nothing here
derives N46, and no register row changes without the N-table thread.

## Addendum: inputs formalised (owner, 22:06Z, "formalize and elan prove")

Same file, lean-direct exit 0, sorry-free, standard axioms only.

- **SO(3)_q counts.** `adjMult` / `so3Hom` define dim Hom(𝟙, V₂^{⊗k}) from the spin fusion
  rule; `so3Hom_values` checks the Riordan numbers 1, 0, 1, 1, 3, 6, 15, 36; `so3Hom_le` proves
  ≤ 3^k. Hence `adjoint_coamenable_forces_two`: co-amenability on V₂ forces n = 2 with **no**
  hypothesis on the counts (only n ≥ 2).
- **Lower bound, proved (22:20Z, "contune").** `dim_identity` (Σ_{i≤k} (2i+1)·mult = 3^k),
  `exists_large_mult` (pigeonhole), `walk_symm` and `walk_concat` (self-dual summands, walk
  concatenation) give `nine_pow_le`: 9^k ≤ 4(k+1)⁴·dim Hom(𝟙, V₂^{⊗2k}). With the upper bound this
  is `so3_FPdim` (FPdim V₂ = 3), and `adjoint_coamenable_iff_two`: co-amenable on V₂ ⇔ n = 2,
  both directions, no hypothesis on the counts. This is the Banica–Vergnioux Cauchy–Schwarz step
  done on the fusion graph.
- **Colour (B5).** `pieriCount` counts sl₃ invariants from the Pieri rule.
  `colour_not_selfDual` (Hom(𝟙, W⊗W) = 0, Hom(𝟙, W⊗W̄) = 1), `colour_volume`
  (Hom(𝟙, W^{⊗3}) = 1), `adjoint_trivalent_two` (from W⊗W̄ ≅ 𝟙 ⊕ 8: h₁ = 0, h₂ = 1, h₃ = 2).
  B5 is now proved, not cited: the colour sector is outside the MPS hypotheses.
- **(G₂)_q, proved (22:45Z, "do it").** `g2Nbrs` is the fusion graph of the 7-dimensional object
  (V_(a,b) ⊗ V₇ = Σ over the seven weights ±(1,0), ±(2,−1), ±(1,−1), 0 that stay dominant, the
  zero weight only when a ≥ 1). `g2Hom_values` checks 1, 0, 1, 1, 4, 10. `nb7_g2Dim`: the Weyl
  dimension (times 120) is a 7-eigenvector of the graph; `g2Sum_eq` turns it into the dimension
  identity; `g2_exists_large` is the pigeonhole (7^k ≤ (k+1)⁸·mult); `g2Walk_symm` and
  `g2Walk_concat` square it. Result: `fortynine_pow_le` (49^k ≤ (k+1)^16·dim Hom(𝟙, V₇^{⊗2k})),
  `g2_FPdim` (FPdim V₇ = 7) and `g2_coamenable_iff`: co-amenable on V₇ ⇔ n = 7, for n ≥ 7, no
  hypothesis on the counts. So the second MPS survivor's forced rank is now proved, not cited.
  One lemma (`mem_g2Nbrs`, a 112-way case split) runs with a raised heartbeat budget.
- **Still hypotheses:** the fusion rules of SO(3)_q and (G₂)_q and the Pieri rule (taken as definitions);
  W⊗W̄ ≅ 𝟙 ⊕ 8 and additivity of Hom(𝟙, –); co-amenability itself.
