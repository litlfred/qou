---
doc_id: arxiv-hep-th-9310144
title: "Lectures on 2d gauge theories: topological aspects and path integral techniques"
authors: [Blau, Matthias, Thompson, George]
year: 1993
venue: Trieste Summer School 1993 lectures   # UNVERIFIED venue details
doi: UNVERIFIED
arxiv: hep-th/9310144 (v1)
source_url: owner upload, qou-private@f553fab9 uploads/9310144v1.pdf
access: open (arXiv); owner-uploaded copy read
proposed_ref_key: blau-thompson1993-lectures
in_references_bib: false
read_depth: §§1–3 in full (pdftotext); appendices skimmed
assessed_by: {kind: agent, model: claude-opus-5-5, name: ING2}
assessed_at: 2026-12-18
relevance: supporting
slots: [z (1/π), e]
---

# Blau–Thompson 1993 — lectures on 2D gauge theories (ingest summary)

*Fair-use summary in our own words; locators are arXiv equation numbers.*

## Summary

The lectures derive the 2DYM partition function by abelianisation/localisation (diagonalising φ, a sum over the weight
lattice with a ghost determinant giving dim^{2−2g}), compare with the lattice result and show that the two differ by
area-dependent renormalisations (p. 25 above eq. 2.91). They exhibit the small-coupling analytic structure (2.91)–(2.93), the
treatment of non-regular (reducible) points (2.94)–(2.95), the correctly normalised volume (2.96)–(2.100), intersection
pairings (2.101), and marked points (2.118)–(2.120).

## Key results

| locator | statement (paraphrase) | use for QOU | claim |
|---|---|---|---|
| (2.90), p. 25 | lattice and localisation answers differ by an area-dependent renormalisation β ∝ ε(C₂ − ⟨λ+ρ,λ+ρ⟩) | the Casimir shift is a counterterm; normalisation freedoms are explicit | R3a |
| (2.91)–(2.93) | Z(ε) = polynomial in ε up to ε^{g−2} + a_{g−3/2} ε^{g−3/2} + exp. small; the half-integer term traces to a √(1/ε) piece from the singular (reducible) point (2.92) | the only non-analytic term carries one extra factor √(8π²/ε), i.e. an **odd** power of π, but at order ε^{g−3/2}; −∂_ε ln Z at ε→0 is a₁/a₀, which is a ζ-ratio ∝ π^{−2} (no 1/π, no 1/ε) | E1 |
| (2.94)–(2.95) | the n = 0 (non-regular) term is set to zero by regularisation | the abelian zero mode is removed by hand in SU(2); E1's U(1) 1/(2t) is exactly what survives when it is not | E1 |
| (2.96)–(2.100) | Vol(M_F) = 2ζ(2g−2)/(2π²)^{g−1} = 2^{g−1}|B_{2g−2}|/(2g−2)! — rational | closed surfaces: no odd π | E1 |
| (2.120) | s marked points: prefactor 1/(2^{g−1}π^{2g−2+s}) × Σ_n n^{2−2g−s} Π sin(πj_i n/k) | **one 1/π per marked point** in the prefactor (agrees with Witten 4.114); the sum restores π^{2g−2+s} for rational holonomies | E1 |

## This paper's Lean

| # | human-readable statement | Lean sketch | status |
|---|---|---|---|
| L1 | For g ≥ 2, Vol(M_g, SU(2)) = 2^{g−1}|B_{2g−2}|/(2g−2)! is rational. | from `hasSum_zeta_nat` (Mathlib ζ(2k) Bernoulli formula) | needs_lean_proof |
| L2 | The prefactor's π-exponent in (2.120) is −(2g−2+s); it is odd iff s is odd. | `theorem bt_pi_parity (g s : ℕ) : Odd (2*g-2+s) ↔ Odd s` (g ≥ 1) | `omega`/parity; not built |
| L3 | (Cited) eq. (2.93) non-analytic structure. | `class BlauThompsonSmallAreaHypothesis : Prop` — `Cited result: arxiv-hep-th-9310144#eq:2.93` | cited-result escalation |

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `blau-thompson1993-lectures` | listed in E1 prior art; not in references.bib |
| new-remark | vev zero mode 1/π | odd powers of π in SU(2) 2DYM appear only (i) per marked point in a normalisation prefactor or (ii) in the non-analytic reducible-point term ε^{g−3/2}; neither gives n·g/Area or a lone 1/π at the zero-mode order |

## Was anything useful?

**Supporting; confirms E1.** No 1/π and no g/Area at leading order for SU(2). It sharpens E1: the odd π is tied to the
reducible (abelian) locus, which is where E1's `AbelianZeroModeCoupling` lives.
