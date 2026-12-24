---
# qou-hc2l
$schema: bean/1.0.0
title: Point Hecke blocks whose cited input is now proved on main at the Lean (seminormal irreducibility, Wedderburn blocks, seminormal σ action)
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T18:50:00Z
updated_at: 2026-12-24T13:18:09Z
parent: qou-1oif
---

Self-serve (round 5) from thread "Restate the three-strand port cap" (session_01Qmmkt85ToaaBtxQ34JPSN2). Corpus-derived fix: several Hecke blocks still say an input is "cited, not formalised" although main now proves it.

Proved on main: BraidKnotOctonion/SeminormalIrreducibles.lean (Ram 1997 Thm 3.23: seminormalRepEndOf_surjective, seminormalRepEndOf_not_equiv_of_isUnit, heckeProductEndOf_bijective, seminormal_irreducibles); BraidKnotOctonion/HeckeWedderburnAnyChar.lean (heckeWedderburnF); HeckeTemperleyLieb/SeminormalRep.lean genMat_diag.

Candidates:
- mass-theory/knot-indexed-convolution-grid-hoefsmit (irreducibility of the shape-λ representation)
- mass-theory/wedderburn-mass-formula (block-partition correspondence at generic q)
- mass-theory/h3-character-sum-of-sigma-power (σ₁ acts by q, −q⁻¹ on the seminormal basis)
- mass-endomorphism/markov-gram-star-positive (Hoefsmit model existence)
Each: a Lean bridge lemma in the block's sibling if the statement needs it, then the note/proof text. Math PR: owner card first.

2026-12-22 PROGRESS: prop:h3-character-sum-of-sigma-power done on branch claude/hc2l-h3-sigma-power-7rv0kw (no PR; owner card). New HeckeTemperleyLieb/SeminormalSigmaOnePower.lean (seminormalRepEndOf_σ_zero, trace_σ_zero_pow, h3_sigma_one_pow_characters); block lean.ref -> h3_character_sum_of_sigma_power_seminormal. All gates clean (strangler 14/14, preflight, KG, lean-verify). Checked and left: knot-indexed-convolution-grid-hoefsmit (ratData is a different seminormal framework, SeminormalGeneral; bridging to seminormalRepEndOf_surjective is its own task), wedderburn-mass-formula (cited items are in remarks, not the statement).

2026-12-22 19:1xZ SCOPE (knot-indexed-convolution-grid-hoefsmit, left todo): ratData = hoefsmitData qX (coupling c_ρ = q⁻¹ + a_ρ, QOU/BraidsAndKnots/SeminormalGeneral). HeckeTemperleyLieb/SeminormalBridge.seminormalRepEndOf_eq_conj identifies seminormalRepEndOf with SeminormalGeneral.seminormalRep (seminormalRepData …), whose coupling is offDiag. The two couplings have the same products c(ρ)c(−ρ) = 1 + a(ρ)a(−ρ), so the reps should be conjugate by a diagonal rescaling, but that rescaling needs a consistent choice along the swap graph of SYT(λ) (a cocycle argument, using the braid relations). Estimated 1–2 days, not hours. Once it exists, irreducibility of ratData's rep follows from seminormalRepEndOf_surjective. The block's statement (trace ∈ ℚ(q)) does not depend on it; only the proof's identification with χ_λ does.

2026-12-22 21:50Z: H3 item merged (PR #17608). Claim released; the knot-indexed bridge (scoped above) is the remaining item.

## 2026-12-24 last item proved
Thread "Clear stalled milestone items, part 2". Issue #18722, PR #18723 (Lean only). PROVED over any commutative ring with q and all 1 - q^m, m != 0, units: seminormalRep D mu m is onto the endomorphisms, with the character of shape mu, for every SeminormalData D, so for Hoefsmit's coupling and for ratData over Q(q) (BraidKnotOctonion/SeminormalCouplingFree.lean). No cocycle argument is needed: the rescaling is a product over all pairs of entries. Open: the proof text of prop:knot-indexed-convolution-grid-hoefsmit still cites hoefsmit1974 for this step; changing it needs the owner's card. Close after that and the merge.



## 2026-12-24 05:08Z
The last item is in litlfred/qou#18723 ('Clear stalled milestone items, part 2'), which is with the merge steward. Close this bean when it merges.

2026-12-24: PR 18723 MERGED; paper text is PR 18769.

## Closed 2026-12-24T13:18:09Z (post-merge bean hygiene, qou-bstl)

Completed via merged Lean PR #18723 and merged text PR #18769 (`90a6a0b988`, merged 2026-12-24T13:11:13Z, closes #18753): both Lean and text PRs landed on `origin/main`.
