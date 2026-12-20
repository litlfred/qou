---
doc_id: arxiv-hep-th-9405126
title: "Two dimensional lattice gauge theory based on a quantum group"
authors: [Buffenoir, Eric, Roche, Philippe]
year: 1994
venue: Commun. Math. Phys. 170 (1995) 669   # UNVERIFIED (from E1's prior-art list)
doi: UNVERIFIED
arxiv: hep-th/9405126 (v2)
source_url: owner upload, qou-private@f553fab9 uploads/9405126v2.pdf
access: open (arXiv); owner-uploaded copy read
proposed_ref_key: buffenoir-roche1995-qlattice
in_references_bib: false
read_depth: full text (pdftotext), §§1–7
assessed_by: {kind: agent, model: claude-opus-5-5, name: ING2}
assessed_at: 2026-12-18
relevance: core
slots: [e, q, R3a sign]
---

# Buffenoir–Roche 1994 — 2D lattice gauge theory on a quantum group (ingest summary)

*Fair-use summary in our own words; locators are arXiv v2 equation/proposition numbers.*

## Summary

Using the Alekseev–Grosse–Schomerus lattice algebra, the authors define a q-deformed Haar functional (Prop. 4, eqs. 74–75),
whose basic two-link integral carries 1/[d_α] (Prop. 5, eqs. 78–79), a Boltzmann weight Σ_α [d_α] W^α e^{−a C_α} (eq. 82), and
Wilson loops normalised by a free complex number t_α per representation (definition around eq. 92–93, "let t_α be any complex
numbers"). They obtain the two- and three-holed sphere (Prop. 10, eqs. 95–96) and the general surface (Prop. 11–12,
eqs. 97–99): Z_{g,n} = Σ_α (v_α^{1+t_α}[d_α])^{2−2g−n} Π χ_α(C_i) (e^{−A C_α} with area, eq. 98), where v_α is the ribbon
element (twist). They then fix t_α = −1 for q ↔ q⁻¹ symmetry and relate the root-of-unity case to Turaev–Viro (p. 29–30).

## Key results

| locator | statement (paraphrase) | use for QOU | claim |
|---|---|---|---|
| Prop. 5, (78)–(79) | q-Haar integral of U⊗U on one link = P₁₂/[d_α] | the quantum analogue of Witten (2.48): each integration gives 1/[d] (standard, not inverse, measure) | R3a |
| (96) | S_{0,3}: Σ_α v_α^{−1−t_α}[d_α]^{−1} Π χ_α | Z(S_{0,3}) ∝ [d]^{−1}, again the inverse of R3a's imposed D | R3a |
| (97)–(99) | Z_{g,n} = Σ_α (v_α^{1+t_α}[d_α])^{χ} Π χ_α(C_i) (·e^{−A C_α}) | quantum dimension with exponent **+χ**, same sign as Witten; a ribbon factor v_α^{(1+t_α)χ} rides on the Euler characteristic | R3a sign, D |
| p. 29 ("choices of t_α completely arbitrary") | t_α is a free per-representation constant until symmetry fixes t_α = −1 | t_α is a **per-α Euler counterterm**: v_α^{1+t_α} can be set to [d_α]^{−2} (giving [d]^{−χ}) or to a q-power — but only by choosing t_α, i.e. a fit; at the paper's choice t_α = −1 the factor is 1 | R3a sign, D |
| (100)–(102) | renormalised holonomy H^α with a v_α power fixed by the curve's turning; then W_F = Σ [d_α] χ_α(∂F) | twist/framing powers are tied to curve geometry (turning number), not a free single q | D |

## This paper's Lean

| # | human-readable statement | Lean sketch | status |
|---|---|---|---|
| L1 | With t_α = −1, (v^{1+t}[d])^{χ} = [d]^{χ} for every χ (the twist drops out). | `theorem br_tminus1 (v d : ℝ) (hv : v ≠ 0) (χ : ℤ) : (v^(1+(-1):ℤ) * d)^χ = d^χ` | trivial; not built |
| L2 | For the doublet, v_V = q^{3/2} (corpus convention); (v_V^{1+t})^{χ} = q^{1} on S_{0,n} requires (1+t)(2−n)·3/2 = 1, so t is not an integer for any n ≥ 3 (n = 3: t = −5/3). | `theorem br_single_q_needs_fractional_t (n : ℕ) (hn : 3 ≤ n) : ¬ ∃ t : ℤ, (1+t)*(2-(n:ℤ))*3 = 2` (parity) | provable by `omega`; not built |
| L3 | (Cited) Prop. 12, eq. (99). | `class BuffenoirRocheAmplitudeHypothesis : Prop` — `Cited result: arxiv-hep-th-9405126#eq:99` | cited-result escalation |

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `buffenoir-roche1995-qlattice` | the q-deformed parent of the Witten formula; not in references.bib |
| new-remark | R3a / E1 "inverse Witten measure" | the q-deformed lattice theory has the standard [d]^{+χ}; an inverse measure is *not* a Buffenoir–Roche convention. Only the free t_α can mimic it, which is a per-sector choice |
| new-remark | factor q | twist powers enter as v^{(1+t)χ}; an integer t never gives q¹ (L2) |

## Was anything useful?

**Core, mostly negative for QOU.** Confirms the +χ sign in the q-deformed theory and that every integration yields 1/[d].
The sign of QOU's D^{−χ} is **not** resolved by an inverse-measure convention here; the only knob (t_α) is free and set to −1.
For the single q it shows twist powers are multiples of χ·(3/2), never q¹ with integer t.
