# α_EM two loops: exact jet of the Bloch defect, and Clause A proved (qou-l4t2)

**Date:** 2026-12-04 · **Bean:** `qou-l4t2` · **Thread:** "Tighten α_EM two-loop with exact jets"
**Method:** the 4₁ exact-jet method of PR #11408 (inversion parity, exact jet coefficients,
controlled remainder), applied to the Form C two-loop term.

No q₀ change, no master parameter touched, no empirical value in any Lean statement or proof.
CODATA appears only in the probe's comparison column.

## Request

Coordinator, relaying Carl ("dispatch siblings for related"): apply the 4₁ jet method to the
α_EM two-loop Form B (#9911, one-factor measure #9915), aiming to replace parts of the
conditional μ₁ = 1/(8π) (#9932) with proved exact coefficients.

## Literature first

- Polylogarithm about z = 1: DLMF 25.12.12; Lewin, *Polylogarithms and Associated Functions*
  (1981) §7; Wood, "The computation of polylogarithms" (1992) §9. For s = 3:
  Li₃(eᵘ) = ζ(3) + ζ(2)u + (u²/2)(3/2 − log(−u)) + Σ_{k≠2} ζ(3−k)uᵏ/k!, |u| < 2π.
- ζ(1−2m) = −B_{2m}/(2m), ζ(−2m) = 0: Euler; Mathlib `hasSum_zeta_nat`,
  `bernoulli'_odd_eq_zero`.
- Heat-kernel leading coefficient (4πt)⁻¹: Minakshisundaram–Pleijel (1949);
  Berline–Getzler–Vergne (1992) Ch. 2.
- Corpus: `EmFormBLoopMeasure` (#9915), `EmPerLoopMeasureConditional(Real)` (#9932),
  `AlphaEmFormCConditionalContent` (`deltaB3`, `FormCPinned`), `AlphaEmFormBFormCExclusive`
  (#11377), `FourOneShapeDilogJet` (#11408). Carl's tap 2026-12-04 16:53Z: Form C is the
  conjecture, Form B its one-loop truncation. So the two-loop object is Form C's
  `c₂ = [2]_q Δ_{B₃}(q)/(π b₁)²`, `Δ_{B₃}(q) = ζ(3) − Li₃(q⁻²)`.

## Result 1: the two-loop defect has an exact rational jet (Lean, sorry-free)

With q = e^ħ and x = 2ħ:

  Δ_{B₃} = ζ(2)x + (x²/2)(log x − 3/2) + Σ_{k≥3} e_k xᵏ,   e_k = B_{k−2}/((k−2)·k!).

In ħ: Δ_{B₃} = (π²/3)ħ + ħ²(2 log 2ħ − 3) − (2/3)ħ³ + ħ⁴/18 − ħ⁶/1350 + ħ⁸/39690 − ħ¹⁰/850500 + …

- **Exact coefficients** (`QOU/Core/BlochDefectJet.lean`, in divided powers): the jet is
  Σ a_k x^[k] with a_k = k!·e_k = B_{k−2}/(k−2) rational; `dpJetCoeff_third_deriv` shows the
  jet's third derivative is the Bernoulli series of 1/(eˣ − 1), which is where the expansion
  comes from. No factorial is inverted there (divided-power ruling, 2026-12-03); the Taylor
  coefficients e_k = a_k/k! (`jetCoeff`, `jetCoeff_third_deriv`) are the archimedean step and
  live in `QOU/Transcendental/Core/BlochDefectJet.lean`.
- **Inversion parity** (`dpJetCoeff_odd_eq_zero`, `jetCoeff_odd_eq_zero`): e_k = 0 for odd k ≥ 5. The mechanism is the
  evenness of (x/2)coth(x/2) under x ↦ −x, i.e. q ↦ q⁻¹. It plays the role Faddeev's
  inversion relation plays for the 4₁ jet.
- **ζ(3) cancels identically.** The only non-rational inputs are ζ(2) = π²/6 and log 2ħ.
  Consequence for c₂ under the conditional μ₁ = 1/(8π): the leading term is
  c₂ = [2]_q ħ/192 + O(ħ² log ħ). The π² of μ₁² cancels against ζ(2), so the leading two-loop
  jet is rational in (q, log q).
- **Certified cut** (`QOU/Transcendental/MassTheory/BlochDefectExactJet.lean`,
  `deltaB3_jet_cut`): for every truncation order M,
  |Δ − main − Σ_{m<M} e_{2m+4}x^{2m+4}| ≤ (π²x²/72)·r^{M+1}/(1 − r), r = (ħ/π)².
  The coefficient bound comes from Euler's formula for ζ(2k) and ζ(2k) ≤ ζ(2), both proved
  in Mathlib. The expansion itself is the cited hypothesis `BlochDefectJetExpansion`
  (Mathlib has no polylogarithm), exactly as PR #11408 cites the Faddeev expansion. Unlike the
  4₁ jet this series **converges** (radius ħ < π), so no optimal truncation is needed.

## Result 2: Clause A is proved; μ₁ = 1/(8π) now rests on Φ alone (Lean, sorry-free)

`QOU/Transcendental/MassTheory/HeatKernelLeadingCoeffGaussian.lean`:
`gaussMass_eq` proves ∫_{ℝ²} exp(−|z|²/4t) = 4πt (Fubini + Mathlib `integral_gaussian`), so
the unit-mass heat kernel's leading coefficient t/M(t) is 1/(4π) for every t > 0. That gives
an instance of `HeatKernelLeadingCoeff` (Clause A), and
`perLoop_eq_inv_eight_pi_of_share`: μ₁ = 1/(8π) given only `GermPeriodShare` (Φ / R2).

What is not formalised: locality, i.e. that the curved surface's Minakshisundaram–Pleijel
leading term equals the flat one. That is standard and stated in the docstring.
Φ is untouched. It is the owner-gated 08a2 Gauss–Manin keystone and needs Carl's own call.

## Probe (numbers, not proofs)

`computations/probes/alpha_em_two_loop_exact_jet/jet_cut_table.py` (output `.txt`), at the
proton pin q₀ (ħ = 0.104341, r = 1.103·10⁻³):

| order M | true − jet | certified bound |
|---|---|---|
| 0 | 6.6·10⁻⁶ | 6.6·10⁻⁶ |
| 1 | −9.6·10⁻¹⁰ | 7.3·10⁻⁹ |
| 2 | 3.5·10⁻¹³ | 8.0·10⁻¹² |
| 3 | −1.8·10⁻¹⁶ | 8.8·10⁻¹⁵ |

In Form C's 1/α, the jet through ħ⁴ (M = 1) already moves 1/α by 1.6·10⁻¹⁶ (≈ 10⁻¹⁸
relative), far below the 1 ppQ compute goal. The two-loop term can therefore be computed in
exact rational arithmetic plus π², log 2ħ, with a proved error bound, instead of a floating
polylog call.

## Impact

- μ₁ = 1/(8π): two hypotheses → one (Φ). The remaining gap is identified exactly.
- Form C two-loop: c₂'s transcendental content is {π⁻², log 2ħ, log q} after cancellation, with
  every further coefficient an exact rational and a certified convergent remainder. The ζ(3)
  in ζ(3) − Li₃(q⁻²) cancels exactly in the expansion about q = 1, so near the classical limit
  Form C's two-loop term carries weight-two (π²) and logarithmic content only.
- What this does not do: it does not derive μ₁, does not change the α value (the jet and the
  polylog agree to 10⁻³⁰ at M = 8), and does not choose between forms.

## Open

- Formalise the cited expansion (needs Li₂/Li₃ on (0,1] in Mathlib; route via
  Δ'''(x) = 1/(eˣ − 1) and three integrations, all elementary).
- Φ / R2: owner-gated.

## QA

- Lean (lean-direct, cone rebuilt from source): `QOU.Core.BlochDefectJet`,
  `QOU.Transcendental.Core.BlochDefectJet`,
  `QOU.Transcendental.MassTheory.BlochDefectExactJet`,
  `QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian`: OK, sorry-free, axioms
  `propext, Classical.choice, Quot.sound`. Added to `QOU.lean`.
- Transcendental boundary audit: no new file from this change (the one flagged,
  `QOU/BringsSurface/FibonacciAtRootOfUnity.lean`, is already on main).
- Cache note: `MathlibExt.QStep` olean is missing from the lake-cache branch; built from source here.
