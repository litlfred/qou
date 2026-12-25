# V8 report: a photon on an extra strand

2026-12-25. Preregistration: `PREREGISTRATION.md`, written before any computation. Probe:
`extra_strand_probe.py` (exact rationals, spin-½^{⊗4} quantum trace = Markov trace on TL₄,
δ = q + q⁻¹, at q = 1, 11/10 and 2). Lean: `QOU/StandardModel/CupLineAnyStrandSignNoGo.lean`
(checks with `lean -DautoImplicit=false`, no sorry).

## T2 (one-cup sign): no-go, as predicted
`firstOrder_state_nonpos`: for every word on any number of strands and every functional that is
non-negative on cups (every positive state), the one-cup term is ≤ 0. Each letter contributes
−(positive scalar)·ω(eᵢ). The probe agrees: every coefficient is negative.

| vertex | one-cup coeff / tree, q = 1 | q = 11/10 | q = 2 |
|---|---|---|---|
| X1 = σ₂σ₃⁻¹ | −1 | −1 | −1 |
| X2 = A₄ (photon loops the lepton) | −3 | −600/221 | −6/5 |
| X3 = σ₃² | −1 | −200/221 | −2/5 |

The coefficient is the same for e, μ and τ in every case: the first order counts the vertex's letters.

## T1 (tree), reported as found
- **X1:** ρ(μ) = ρ(τ) = 1, but ρ(e) ≠ 1 (1/4 at q = 1, 67/340 at q = 2). The electron fails tree-level g = 2.
- **X2:** ρ is lepton-dependent at generic q, and 1 at q = 1.
- **X3:** ρ is lepton-universal but not 1 (24641/22100 at q = 11/10), and 1 at q = 1.

None of the three gives tree g = 2 for every lepton at generic q. That is a second strike against
X1 and X2.

## Verdict (preregistered rule)
No-go for the sign. A photon on extra strands cannot make the one-cup term positive in any positive
state. Together with V7 (no graded cup sign) and the class-function no-go, the positive sign does not
come from the readout, from the strand count, or from any positive state. What is left is a
braid-breaking deformation with a stated principle, whose coefficients depend on the word
(`CupLineWordArtefacts`), or a change to the cup-line coupling itself (its sign, ε ↦ −αλ), which
would be a definition for the owner.
