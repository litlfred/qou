import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.Prod
import QOU.Transcendental.MassTheory.EmPerLoopMeasureConditionalReal

/-!
# Clause A of the per-loop measure, proved: `a₀ = 1/(4π)` from the Gaussian integral

Bean `qou-l4t2`. `EmPerLoopMeasureConditionalReal` states `μ₁ = 1/(8π)` conditional on two
classes with no instances: `GermPeriodShare μ₁ a₀` (Φ / R2, open, owner-gated) and
`HeatKernelLeadingCoeff a₀` (Clause A, `a₀ = 1/(4π)`). This file removes Clause A.

The leading Minakshisundaram–Pleijel coefficient on a surface is the diagonal value, times
`t`, of the unit-mass Gaussian kernel `K_t(x, y) = exp(−|x − y|²/(4t)) / M(t)` on `ℝ²`, where
`M(t) = ∫_{ℝ²} exp(−|z|²/(4t)) dz` is the mass that makes `K_t` a probability kernel. (That
the curved parametrix has the same leading term is the locality of the heat kernel; it is
standard and not formalised here.)

* `gaussMass_eq`: `M(t) = 4πt` for `t > 0` (Fubini + Mathlib's `integral_gaussian`).
* `leadingCoeff_eq`: `a₀ := t / M(t) = 1/(4π)`, the same for every `t > 0`.
* `instance : HeatKernelLeadingCoeff flatLeadingCoeff`: Clause A holds for `a₀ = 1/M(1)`.
* `perLoop_eq_inv_eight_pi_of_share`: `μ₁ = 1/(8π)` now rests on **one** hypothesis,
  `GermPeriodShare μ₁ flatLeadingCoeff`. The `π` of `1/(8π)` is the Gaussian `π`; the `8` is
  the derived channel count `2` times the `4` of `4πt`.

The open identification Φ is untouched: it is the owner-gated 08a2 Gauss–Manin keystone.

-- Ref: [minakshisundaram-pleijel1949] S. Minakshisundaram, Å. Pleijel, Canad. J. Math. 1 (1949), 242–256.
-- Ref: [berline-getzler-vergne1992] N. Berline, E. Getzler, M. Vergne, Heat Kernels and Dirac Operators, Springer (1992), Ch. 2.
-/

set_option autoImplicit false

namespace QOU.Archimedean
namespace HeatKernelLeadingCoeffGaussian

open Real MeasureTheory
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.Archimedean.EmPerLoopMeasureConditionalReal

/-- The Gaussian mass on `ℝ²` at time `t`: `M(t) = ∫ exp(−(x² + y²)/(4t))`. -/
noncomputable def gaussMass (t : ℝ) : ℝ :=
  ∫ p : ℝ × ℝ, Real.exp (-(1 / (4 * t)) * p.1 ^ 2) * Real.exp (-(1 / (4 * t)) * p.2 ^ 2)

/-- The integrand is the radial Gaussian `exp(−|z|²/(4t))`. -/
theorem gaussMass_integrand (t : ℝ) (p : ℝ × ℝ) :
    Real.exp (-(1 / (4 * t)) * p.1 ^ 2) * Real.exp (-(1 / (4 * t)) * p.2 ^ 2) =
      Real.exp (-(p.1 ^ 2 + p.2 ^ 2) / (4 * t)) := by
  rw [← Real.exp_add]; congr 1; ring

/-- **`M(t) = 4πt`.** -/
theorem gaussMass_eq (t : ℝ) (ht : 0 < t) : gaussMass t = 4 * π * t := by
  unfold gaussMass
  have hp := integral_prod_mul (μ := (volume : Measure ℝ)) (ν := (volume : Measure ℝ))
    (fun x : ℝ => Real.exp (-(1 / (4 * t)) * x ^ 2))
    (fun y : ℝ => Real.exp (-(1 / (4 * t)) * y ^ 2))
  rw [Measure.volume_eq_prod, hp, integral_gaussian]
  have hb : 0 < 1 / (4 * t) := by positivity
  rw [← sq, Real.sq_sqrt (by positivity)]
  field_simp

/-- The leading coefficient `t · K_t(x, x) = t / M(t)`. -/
noncomputable def leadingCoeff (t : ℝ) : ℝ := t / gaussMass t

/-- **Clause A.** `t / M(t) = 1/(4π)` for every `t > 0`. -/
theorem leadingCoeff_eq (t : ℝ) (ht : 0 < t) : leadingCoeff t = 1 / (4 * π) := by
  unfold leadingCoeff
  rw [gaussMass_eq t ht]
  have : π ≠ 0 := pi_ne_zero
  field_simp

/-- The flat leading coefficient at `t = 1`. -/
noncomputable def flatLeadingCoeff : ℝ := leadingCoeff 1

/-- Clause A holds, as a theorem, for the flat leading coefficient. -/
instance : HeatKernelLeadingCoeff flatLeadingCoeff :=
  ⟨leadingCoeff_eq 1 one_pos⟩

/-- **`μ₁ = 1/(8π)` on one hypothesis.** Only Φ (`GermPeriodShare`) remains. -/
theorem perLoop_eq_inv_eight_pi_of_share (μ₁ : ℝ) [GermPeriodShare μ₁ flatLeadingCoeff] :
    μ₁ = 1 / (8 * π) :=
  perLoop_eq_inv_eight_pi μ₁ flatLeadingCoeff

end HeatKernelLeadingCoeffGaussian
end QOU.Archimedean
