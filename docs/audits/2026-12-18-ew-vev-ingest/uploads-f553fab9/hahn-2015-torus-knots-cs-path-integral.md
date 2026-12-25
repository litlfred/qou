---
doc_id: arxiv-1508.03804
title: "Torus Knots and the Chern-Simons path integral: a rigorous treatment"
authors: [Hahn, Atle]
year: 2015
venue: UNVERIFIED (arXiv v5, Jan 2016)
doi: UNVERIFIED
arxiv: 1508.03804 (v5)
source_url: owner upload, qou-private@f553fab9 uploads/1508.03804v5.pdf
access: open (arXiv); owner-uploaded copy read
proposed_ref_key: hahn2016-torus-knots-cs
in_references_bib: false
read_depth: §§1, 5, 6.2 and Appendix A (pdftotext); §§2–4 skimmed
assessed_by: {kind: agent, model: claude-opus-5-5, name: ING2}
assessed_at: 2026-12-18
relevance: supporting
slots: [q (single factor), normalisation]
---

# Hahn 2015 — torus knots and the CS path integral (ingest summary)

*Fair-use summary in our own words; locators are arXiv v5 equation numbers.*

## Summary

Hahn derives an S²×S¹ analogue of the Rosso–Jones formula for coloured torus ribbon knots from a rigorous (simplicial,
gauge-fixed) CS path integral (Thms. 5.7–5.8, eqs. 5.8–5.9), with twist θ_λ = e^{(πi/k)⟨λ,λ+2ρ⟩} and d_λ = S_{λ0}/S₀₀ (5.3a–b);
fractional twists θ^{q/p} appear. Surgery recovers the S³ Rosso–Jones formula. Appendix A states the RT normalisation
(RT(U_λ) = S_{λ0}, Reidemeister I changes RT by θ^{±1}) and the deframing relation QI = θ^{−writhe}RT/S_{λ0} (A.1), with
writhe pq for the torus knot (A.2), giving RJ (A.3): QI = d_λ^{−1}θ_λ^{−pq} Σ_μ c^μ_{λ,p} d_μ θ_μ^{q/p}.

## Key results

| locator | statement (paraphrase) | use for QOU | claim |
|---|---|---|---|
| (5.3a)–(5.3b) | θ_λ = exp(πi⟨λ,λ+2ρ⟩/k); d_λ = S_{λ0}/S₀₀ | twist exponent is the Casimir ⟨λ,λ+2ρ⟩: for the SU(2) doublet 3/2, so q^{3/2} per unit framing (matches Agent D / E3-Hikami) | D |
| (5.8), Rem. 5.9 | S₀₀² Σ M d d θ^{q/p} θ^{−q/p}: Wilson-loop values carry an S₀₀² vacuum factor | S₀₀ = 𝒟^{−1} (total quantum dimension) is the CS/RT incarnation of Witten's Euler counterterm; it is global, not per-carrier | R3a, D |
| (A.1)–(A.3) | deframing θ^{−writhe}, writhe = pq; RJ prefactor d_λ^{−1}θ_λ^{−pq} | monomial prefactor θ_λ^{−pq} scales with crossing number; the only m-independent factor is 1/d_λ (normalised invariant) | D |

## This paper's Lean

| # | human-readable statement | Lean sketch | status |
|---|---|---|---|
| L1 | SU(2) doublet Casimir: ⟨λ,λ+2ρ⟩ = 3/2 with ⟨α,α⟩ = 2, λ = α/2, ρ = α/2. | `example : (1/2:ℚ)*(3/2)*2 = 3/2 := by norm_num` | trivial |
| L2 | For p = 2, θ_V^{−2m} = q^{−3m}: no integer m gives q^{±1}. | `example (m : ℤ) : 3*m ≠ 1 ∧ 3*m ≠ -1 := by omega` | trivial |
| L3 | (Cited) Rosso–Jones (A.3). | `class RossoJonesHypothesis : Prop` — `Cited result: arxiv-1508.03804#eq:A.3` | cited-result escalation |

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `hahn2016-torus-knots-cs` | open, rigorous statement of RJ with explicit RT normalisation |
| cite-in-block | Agent D §1.2 / `OneAbelianUnitTwist` | (A.1)–(A.3) give the standard framing/normalisation conventions; the single q is not among them |

## Was anything useful?

**Supporting, negative for q.** The single q is not produced by RT/RJ normalisations: twists come in q^{3/2·writhe}, the
vacuum normalisation S₀₀ is global, and the normalised invariant divides by d_λ.
