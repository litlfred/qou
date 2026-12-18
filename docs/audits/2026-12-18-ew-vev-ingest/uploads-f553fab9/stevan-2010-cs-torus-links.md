---
doc_id: arxiv-1003.2861
title: "Chern–Simons invariants of torus links"
authors: [Stevan, Sébastien]
year: 2010
venue: Ann. Henri Poincaré 11 (2010) 1201   # UNVERIFIED
doi: UNVERIFIED
arxiv: 1003.2861 (v2)
source_url: owner upload, qou-private@f553fab9 uploads/1003.2861v2.pdf
access: open (arXiv); owner-uploaded copy read
proposed_ref_key: stevan2010-torus-links
in_references_bib: false
read_depth: §§1–6 full, §7 skimmed (pdftotext)
assessed_by: {kind: agent, model: claude-opus-5-5, name: ING2}
assessed_at: 2026-12-18
relevance: supporting
slots: [q (single factor), carrier traces]
---

# Stevan 2010 — Chern–Simons invariants of torus links (ingest summary)

*Fair-use summary in our own words; locators are arXiv equation numbers.*

## Summary

Using torus-knot operators (§3, eqs. 3.2–3.5) built from Adams operations on characters (2.9–2.12) and the "fractional
twist" D (§3.4), Stevan computes CS vevs of torus knots for all classical groups. The S-gluing fixes framing w = mn for
T(n,m) (p. 9), removed by the deframing factor e^{−2πi w h_{ρ+λ}} (5.3). The U(N) result is the Lin–Zheng/Rosso–Jones form
(5.4): H^{(n,m)}_λ = t^{mnκ_λ} v^{m(n−1)|λ|} Σ_ν a^ν_{λ,n} t^{−(m/n)κ_ν} s_ν(t,v), with s_ν the quantum dimension (unknot
value, p. 10). Links follow by fusion (6.1), with framing factor t^{mnΣκ_{λ_α}}.

## Key results

| locator | statement (paraphrase) | use for QOU | claim |
|---|---|---|---|
| (5.3) | deframing e^{−2πi w(K) h_{ρ+λ}} with w = mn | framing factor is θ_λ^{w}: exponent ∝ crossing number (for T(2,m): w = 2m with Stevan's gluing) | D |
| (5.4) | Rosso–Jones/Lin–Zheng: prefactor t^{mnκ_λ}v^{m(n−1)|λ|}, terms t^{−(m/n)κ_ν} s_ν | every monomial prefactor scales with m; the only m-independent pieces are the quantum dimensions s_ν | D |
| (6.1) | torus links: fusion coefficients × t^{mnΣκ} × knot values | a product of quantum dimensions (split link) comes with framing powers additive in the crossing numbers (4+6+8 = 18, 9+10 = 19), never a lone q | D |
| p. 10 | unknot value W_ν(T_{1,0}) = s_ν = quantum dimension | product-of-[d] arises as unknot values, normalised by ⟨ρ|S|ρ⟩ | D |

## This paper's Lean

| # | human-readable statement | Lean sketch | status |
|---|---|---|---|
| L1 | For doublet T(2,m), with θ_j = q^{2j(j+1)}, the RJ value is q^{−3m}·(q^{2m}[3] − 1)/[2]; all monomial exponents are affine in m with nonzero slope. Checked exactly for m = 4,6,8,9 in `check.py` (C3). | `theorem rj_doublet_T2m (m : ℕ) : RJ m = q^(-3*m) * (q^(2*m)*qint 3 - 1)/qint 2` over `ℚ(q)` | needs_lean_proof (Laurent-polynomial ring) |
| L2 | No integer a satisfies 18a = 1 = 19a (writhe/framing cannot give the single q in both sectors). | `example : ¬ ∃ a : ℤ, 18*a = 1 ∧ 19*a = 1 := by omega` | trivial (duplicates Agent D §1.2) |

## Proposed actions

| action | target | rationale |
|---|---|---|
| add-reference | `stevan2010-torus-links` | cite with Rosso–Jones for torus-link framing |
| cite-in-block | Agent D §1.2 (framing refuted) | (5.3)–(5.4), (6.1) are the explicit framing-dependent formulas |

## Was anything useful?

**Supporting, negative for q.** Confirms Agent D and Hikami (E3): framing/twist powers in torus-link invariants scale with the
crossing number; no natural single q accompanies a product of quantum dimensions.
