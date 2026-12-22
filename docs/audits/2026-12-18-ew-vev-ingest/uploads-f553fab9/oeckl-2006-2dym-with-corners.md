---
doc_id: arxiv-hep-th-0608218
title: "Two-dimensional quantum Yang-Mills theory with corners"
authors: [Oeckl, Robert]
year: 2006
venue: J. Phys. A 41 (2008) 135401   # UNVERIFIED
doi: UNVERIFIED
arxiv: hep-th/0608218 (v2, 17 Jul 2007)
source_url: owner upload, qou-private@f553fab9 uploads/0608218v2.pdf
access: open (arXiv); owner-uploaded copy read
proposed_ref_key: oeckl2008-2dym-corners
in_references_bib: false
read_depth: full text (pdftotext)
assessed_by: {kind: agent, model: claude-opus-5-5, name: ING2}
assessed_at: 2026-12-18
relevance: core
slots: [R3a sewing, CarrierStateNotSewn]
---

# Oeckl 2006 — 2D quantum Yang–Mills with corners (ingest summary)

*Fair-use summary in our own words; locators are arXiv v2 equation/section numbers.*

## Summary

Oeckl states a TQFT-like axiom system (general boundary formulation) allowing corners and infinite-dimensional state spaces
(§2), specialises it to 2D with open-string and closed-string hypersurfaces (§3), and realises it by 2DYM (§4). The disc is the
only elementary region; every other amplitude follows by gluing. Two consistency conditions do all the work: (i) shrinking a
disc with two open-string boundary pieces must reproduce the Hilbert-space inner product (axiom T3x, eq. 9), which forces
α_V(0) = 1 (eqs. 23–25); (ii) disc gluing forces α_V(s) = e^{β_V s} (eq. 28). The result is ρ_{g,n} = δ e^{β s}(dim V)^{2−2g−n}
(eq. 33) and Σ_V e^{β_V s}(dim V)^{2−2g} (eq. 34). §5 adds a vacuum axiom set (V1–V5) and Wilson loops as *labelled empty
regions* (eq. 36), whose labels are arbitrary states.

## Key results

| locator | statement (paraphrase) | use for QOU | claim |
|---|---|---|---|
| (9), (23)–(25) | the zero-area disc with two open-string pieces must equal the inner product ⇒ α_V(0) = 1 and open pairing 1/dim V | **removes the Euler-counterterm freedom**: with Haar L² as the pairing, the disc weight is fixed and the Euler exponent is +χ. A D^{−χ} theory needs α_V(0) = D^{−2}, i.e. an open-string pairing that is *not* the Haar inner product | R3a sign |
| (27), (32) | closed pairing (χ_V, χ_W) = δ_{VW}; cylinder = δ e^{β s} | same pairing for every gluing (T5), self-gluing obtained by gluing with an empty region (§4.4) — R3a's "one pairing" requirement holds by construction | R3a |
| (33)–(34) | ρ_{g,n}(χ_{V_i}) = δ e^{β s}(dim V)^{2−2g−n} | identical to Witten (2.68): λ = dim, μ = 1 in R3a's notation | R3a |
| (V5), §5.1 | vacuum state = constant 1 = χ₀, amplitude 1 | a capping state is a *state*, not a glued region | CarrierStateNotSewn |
| (36), §5.2 | Wilson loops = labelled empty regions; label is any ψ ∈ H (class function for closed strings); labelled regions preserve the axioms | gives a consistent formal home for **carriers as unsewn labels/boundary states**: evaluation ρ_M(ψ) on a state is distinct from gluing (sum over dual basis, eqs. 26, 28). The label normalisation (e.g. [c]·χ_V) is free — consistent, but not derived | CarrierStateNotSewn |

## This paper's Lean

| # | human-readable statement | Lean sketch | status |
|---|---|---|---|
| L1 | If the zero-area disc amplitude on a rep-V matrix element is a_V/dim V and must equal the inner product 1/dim V, then a_V = 1. | `theorem oeckl_disc_norm (a d : ℝ) (hd : d ≠ 0) (h : a/d = 1/d) : a = 1` | trivial; not built |
| L2 | Multiplicative + a(0)=1 + continuity ⇒ exponential in area. | Mathlib `MonoidHom` continuous ℝ→ℝ>0 is exp(β·) | available in Mathlib (`Real.exp` characterisation); not built |
| L3 | Gluing a single-rep Euler-weight theory with disc weight a ≠ 1: closed genus g picks up a^{1−g}·… ; so a = D^{−2} turns D^{2−2g} into D^{2g−2}. | `theorem disc_weight_flips (D : ℝ) (hD : 0<D) (g : ℕ) : D^(2-2*g:ℤ) * (D^(-2:ℤ))^(2-2*g:ℤ) = D^(2*g-2:ℤ)` | trivial; not built |
| L4 | (Cited) eq. (33). | `class OecklCornerAmplitudeHypothesis : Prop` — `Cited result: arxiv-hep-th-0608218#eq:33` | cited-result escalation |

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `oeckl2008-2dym-corners` | not in references.bib |
| cite-in-block | `CarrierStateNotSewn` | eq. (36)/§5.2: labelled empty regions are the standard way to insert Wilson-loop carriers without sewing |
| new-remark | `RawEulerWeight` (λ = D^{−1}) | name the exact non-standard ingredient: the open-string pairing is Haar L² rescaled by D^{−2} (disc weight α(0) = D^{−2}); otherwise (T3x) forces D^{+χ} |

## Was anything useful?

**Core.** Gives the cleanest statement of *why* the sign is +χ (disc = inner product) and therefore of exactly what QOU must
change to get D^{−χ}. Supports `CarrierStateNotSewn` as consistent (labelled regions, §5.2), without deriving the [c] label.
