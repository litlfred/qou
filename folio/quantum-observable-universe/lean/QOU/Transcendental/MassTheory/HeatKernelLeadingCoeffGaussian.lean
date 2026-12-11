import QOU.Transcendental.MassTheory.HeatKernelLeadingCoeffGaussian.LeadingCoeffEq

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

The earlier steps of this file are a chain of modules under `HeatKernelLeadingCoeffGaussian/`, one
archimedean step each (issue #12834).

Archimedean step: T1 perLoop_eq_inv_eight_pi_of_share
-/
set_option autoImplicit false

namespace QOU.Archimedean
namespace HeatKernelLeadingCoeffGaussian

open Real MeasureTheory
open QOU.MassTheory.EmPerLoopMeasureConditional
open QOU.Archimedean.EmPerLoopMeasureConditionalReal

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
