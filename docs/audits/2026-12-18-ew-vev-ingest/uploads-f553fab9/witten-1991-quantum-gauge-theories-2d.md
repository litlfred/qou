---
doc_id: doi-10.1007-BF02100009
title: "On quantum gauge theories in two dimensions"
authors: [Witten, Edward]
year: 1991
venue: Commun. Math. Phys. 141 (1991) 153–209
doi: 10.1007/BF02100009   # UNVERIFIED (not printed in the extracted text)
arxiv: none
source_url: owner upload, qou-private@f553fab9 uploads/Download.pdf
access: owner-uploaded PDF (fair use; nothing copied beyond short locators)
proposed_ref_key: witten1991-2d-qgt
in_references_bib: false
read_depth: full text via pdftotext (§§1–4.7); scanned-OCR quality, some equations garbled (marked)
assessed_by: {kind: agent, model: claude-opus-5-5, name: ING2}
assessed_at: 2026-12-18
relevance: core
slots: [e (dressing / Euler weight), z (1/π), R3a sewing]
---

# Witten 1991 — On quantum gauge theories in two dimensions (ingest summary)

*Fair-use summary in our own words; locators are the CMP equation numbers / page numbers.*

## Summary

Witten builds 2D Yang–Mills on a lattice with Migdal's plaquette weight (sum over irreps of dim·character·heat-kernel
factor, eq. 2.42), proves subdivision invariance from the character convolution identity (2.48), and obtains by cutting into
three-holed spheres the closed-surface partition function (2.51) and the labelled-boundary amplitudes (2.66), (2.68), plus the
holonomy-basis form (2.79). He is explicit that two normalisation freedoms survive: an Euler-characteristic counterterm
(eqs. 2.6–2.9; also 2.20, 3.13) and a per-boundary class-function rescaling of puncture states (2.80, 3.21). §3 compares
with the Verlinde formula (ζ(2g−2), Hurwitz ζ for punctures, 3.11, 3.18, 3.25); §4 redoes everything with Reidemeister
torsion and finds the symplectic volumes (4.72), (4.114), (4.116).

## Key results

| locator | statement (paraphrase) | use for QOU | claim |
|---|---|---|---|
| (2.42)–(2.48) | Migdal weight Σ_α dim α χ_α e^{−ρc₂/2}; the factor dim α is fixed by the ρ→0 delta-function limit (2.43) and is what makes subdivision invariance (2.47) work | the *relative* α-dependence dim α^{χ} is not a convention | R3a |
| (2.51) / (2.67) | closed genus g: Σ_α (dim α)^{2−2g} e^{−ρc₂/2} | exponent is **+χ** | R3a |
| (2.66) | three-holed sphere in rep basis: δ_{αβγ} e^{−ρc₂(α)/2}/dim α | Z(S_{0,3}) = D^{−1} in a single-rep sector, opposite to R3a's imposed Z(S_{0,3}) = D | R3a |
| (2.68) | genus g, n labelled holes: δ_{α_i} (dim α)^{2−2g−n} e^{…} | pure Euler weight λ^χ μ^n with λ = dim, μ = 1; gluing pairing (2.63) is the character orthonormality, the same for self- and two-surface sewing (checked, `check.py` C1c/C1d) | R3a |
| (2.79)–(2.80) | holonomy basis: Σ_α (dim α)^{2−2g−n} Π χ_α(Θ_i) e^{…}; changing the measure on conjugacy classes multiplies each hole by f(Θ_i) | boundary normalisation = μ-type freedom only; cannot alter closed surfaces (C1b) | R3a |
| (2.6)–(2.9), (2.20), (3.13) | Euler counterterm v∫R gives an overall e^{Δv·χ}, Σ- and α-independent; it relates lattice Z, CS on Σ×S¹ and symplectic volume | in a **single-representation (doublet) sector** e^{Δv} = D^{−2} turns D^{χ} into D^{−χ} (C1a). It cannot flip the relative α-weights of the full sum | R3a sign |
| (3.11), p.154 | SU(2): Vol(M_g) = 2ζ(2g−2)/(2π²)^{g−1} | even π powers only, closed surfaces | E1 |
| (3.25) | one puncture: Vol ∝ Hurwitz ζ(2−2g, θ/2), rational for rational θ | odd-π prefactors cancel; no 1/π | E1 |
| (4.72), (4.114)–(4.116), p.208 | torsion volume with s punctures; SU(2) prefactor Vol(G)^{2g−2+s}/((2π)^{dim M} Vol(T)^s) with Vol(G)=2^{5/2}π², Vol(T)=2^{3/2}π | prefactor carries π^{2−2g−s}, i.e. **1/(2π) per puncture** (C2), but the character sum Σ sin(πnθ)/n^{2g−2+s} returns π^{2g−2+s}·rational (e.g. g=4, s=1, θ=½: Dirichlet β(7)=61π⁷/184320) → total rational | E1 |
| §3.1 / p.155 | no area term of the form g/ρ anywhere; area enters only through e^{−ρc₂/2} | no n·g/Area for SU(2) | E1 |

## This paper's Lean

| # | human-readable statement | Lean sketch | status |
|---|---|---|---|
| L1 | Single-rep sector: for any D > 0 and any integers g,n, D^{χ}·(D^{−2})^{χ} = D^{−χ} (Euler counterterm flips the sign of the Euler exponent). | `theorem euler_counterterm_flip (D : ℝ) (hD : 0 < D) (χ : ℤ) : D^χ * (D^(-2:ℤ))^χ = D^(-χ)` via `zpow_mul`, `zpow_neg` | trivially provable; not built |
| L2 | Boundary rescaling f^n never changes the closed-surface (n = 0) weight. | `theorem boundary_rescale_closed (λ f : ℝ) (g : ℕ) : λ^(2-2*g:ℤ) * f^0 = λ^(2-2*g:ℤ)` | trivial; not built |
| L3 | Pure Euler weights Z(g,n)=λ^{2−2g−n} satisfy both sewing laws with pairing 1. | `theorem euler_weight_sews (λ : ℝ) … : Z g₁ (n₁+1) * Z g₂ (n₂+1) = Z (g₁+g₂) (n₁+n₂) ∧ Z g (n+2) = Z (g+1) n` | ring/zpow_add; not built |
| L4 | (Cited) Witten (2.68)/(2.79): the 2DYM amplitude on Σ_{g,n} in rep basis is δ·dim^{χ}·e^{−ρc₂/2}. | `class Witten1991AmplitudeHypothesis : Prop` — `Cited result: doi-10.1007-BF02100009#eq:2.68` | cited-result escalation |
| L5 | SU(2), g=4, one puncture at θ=½: π^{−7}·β(7) is rational (β(7)=61π⁷/184320). | needs Dirichlet-β Bernoulli/Euler-number formula; not in Mathlib as such | needs_lean_proof (hard) |

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `witten1991-2d-qgt` | not in references.bib (E3 could not fetch it; owner upload now available) |
| cite-in-block | R3a / `RawEulerWeight` | (2.68) is the standard pure-Euler-weight theory; it has λ = dim, the inverse of R3a's λ = D^{−1} |
| new-remark | vev dressing | the only standard mechanism giving D^{−χ} is the Euler counterterm (2.9) restricted to the doublet sector; name it `DoubletSectorEulerCounterterm` (e^{Δv} = D^{−2}) |
| compute-check | E1 zero mode | Witten's π's: even powers on closed surfaces, 1/(2π) per puncture in the prefactor that cancels for rational holonomy |

## Was anything useful?

**Core.** Confirms R3a's structural claim (sewing ⇒ pure Euler weight with one pairing) and its diagnosis that
cylinder-normalised BCBQ is not a TQFT normalisation. **Contradicts** the value λ = D^{−1} as a property of 2DYM: Witten's
λ = dim. The sign can only be reversed by the Euler counterterm in a one-rep sector — a choice, not a derivation.
Confirms E1: no 1/π and no g/Area for SU(2).
