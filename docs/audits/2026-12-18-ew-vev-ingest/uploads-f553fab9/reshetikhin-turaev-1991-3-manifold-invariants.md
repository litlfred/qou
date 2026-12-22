---
doc_id: doi-10.1007-BF01239527
title: "Invariants of 3-manifolds via link polynomials and quantum groups"
authors: [Reshetikhin, Nicolai, Turaev, Vladimir G.]
year: 1991
venue: Invent. Math. 103 (1991) 547–597
doi: 10.1007/BF01239527   # UNVERIFIED (not printed on the scanned pages read)
arxiv: none
source_url: owner upload, qou-private@f553fab9 uploads/Invariants_of_3_-_Manifolds_Via_Link_Polynomials_a.pdf (DigiZeitschriften scan)
access: owner-uploaded scan (image-only; no text layer; personal-use licence per scan cover page)
proposed_ref_key: reshetikhin-turaev1991
in_references_bib: false   # UNVERIFIED — check references.bib
read_depth: pages 547–548, 557–559, 592, 595 read as images (no OCR available); remaining pages not read
assessed_by: {kind: agent, model: claude-opus-5-5, name: ING2}
assessed_at: 2026-12-18
relevance: supporting
slots: [q (normalisation), R3a (global normalisation)]
---

# Reshetikhin–Turaev 1991 — 3-manifold invariants from quantum groups (ingest summary)

*Fair-use summary in our own words; locators are journal page / section numbers. The PDF is an image scan; only the pages
listed in `read_depth` were read.*

## Summary

RT define modular Hopf algebras (§3.1), present closed 3-manifolds by surgery on framed links (§3.2), and define the invariant
F(M;L) = C^{−σ₋(L)}{L} (§3.3, p. 559), where {L} sums over colourings the product of weights d_{λ(L_i)} times the ribbon-graph
invariant. The weights d_i are the unique solution of the linear system Σ_i v_i S_{ij} d_i = v_j^{−1} dim_q V_j (eq. (*), p. 558),
and C = Σ_i v_i^{−1} dim_q(V_i) d_i (a twisted Gauss sum, required nonzero by axiom 3.1.6). Normalisation: F(S³) = 1,
F(S¹×S²) = C^{−1}Σ d_i dim_q V_i (p. 559). §8 builds the U_q(sl₂) example at roots of unity; §9 notes the general modular
data T_{λμ} = δ t^{⟨λ,λ+2ρ⟩} (p. 595).

## Key results

| locator | statement (paraphrase) | use for QOU | claim |
|---|---|---|---|
| p. 558, eq. (*) and C | colour weights d_i solve a twist-weighted S-matrix system; C is a Gauss sum of twists | the only twist-type normalisation is global (C^{−σ₋}), entering once per negative eigenvalue of the surgery linking matrix, not per carrier | D |
| p. 559, §3.3 | F(M;L) = C^{−σ₋(L)}{L}; F(S³) = 1 | normalisation by S³ = 1 (contrast WRT/CS normalisation S₀₀); a global constant — the 3D analogue of Witten's Euler counterterm | R3a, D |
| p. 595, §9 | T_{λμ} = δ_{λμ} t^{⟨λ,λ+2ρ⟩} | doublet twist t^{3/2} (in this t); a single integer power t¹ is not a twist eigenvalue of sl₂ | D |

## This paper's Lean

| # | human-readable statement | Lean sketch | status |
|---|---|---|---|
| L1 | For sl₂ spins j, ⟨λ,λ+2ρ⟩ = 2j(j+1) is never ±1 (no single-power twist). | `example (a : ℕ) : a*(a+2) ≠ 2 := by …` with a = 2j (a(a+2)/2 = ±1 impossible) | `omega`/`nlinarith`; not built |
| L2 | (Cited) F(M;L) = C^{−σ₋}{L} is a 3-manifold invariant (Thm 3.3.2). | `class RTInvariantHypothesis : Prop` — `Cited result: doi-10.1007-BF01239527#thm:3.3.2` | cited-result escalation |

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `reshetikhin-turaev1991` | foundational; check whether already in references.bib |
| new-remark | factor q | RT normalisations are global (C, S³ = 1) or Casimir twists t^{2j(j+1)}; none yields a single q per tree |

## Was anything useful?

**Supporting, negative for q.** Confirms that standard RT normalisations do not supply one power of q. Read depth is partial
(scan, no OCR); a full read (§§4–7) is an open item.
