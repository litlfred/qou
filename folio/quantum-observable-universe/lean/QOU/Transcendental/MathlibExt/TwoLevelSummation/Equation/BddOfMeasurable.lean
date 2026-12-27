import QOU.Transcendental.MathlibExt.TwoLevelSummation.Kernel

/-!
# The two transforms and their difference equations: `Bdd.of_measurable`

A step of `Equation`.

Archimedean step: T2 Bdd.of_measurable
-/

set_option autoImplicit false

namespace MathlibExt.TwoLevel.LaplaceKernel

open MeasureTheory Filter Topology Finset

variable {S : Type*} [MeasurableSpace S] {μ : Measure S} {L : LaplaceKernel S μ}

/-- `(1 + ξ) / (1 - ξ)`. -/
noncomputable def cay (u : ℂ) : ℂ := (1 + Complex.exp u) * (1 - Complex.exp u)⁻¹

variable (L) in
/-- The path keeps away from the poles. -/
structure Avoids : Prop where
  ne₁ : ∀ s, 1 - Complex.exp (L.ω s) ≠ 0
  ne₂ : ∀ s, 1 - Complex.exp (L.ω s) ^ 2 / Complex.exp L.ℓ ≠ 0
  bdd₁ : ∃ M, ∀ s, ‖(1 - Complex.exp (L.ω s))⁻¹‖ ≤ M
  bdd₂ : ∃ M, ∀ s, ‖(1 - Complex.exp (L.ω s) ^ 2 / Complex.exp L.ℓ)⁻¹‖ ≤ M
  bdd₃ : ∃ M, ∀ s, ‖Complex.exp (L.ω s) * (1 - Complex.exp (L.ω s) ^ 2 / Complex.exp L.ℓ)⁻¹‖ ≤ M

theorem Bdd.of_measurable {h : ℂ → ℂ} (hm : Measurable h) {C : ℝ} (hC : ∀ s, ‖h (L.ω s)‖ ≤ C) :
    L.Bdd h := ⟨(hm.comp L.ω_meas).aestronglyMeasurable, C, hC⟩

end MathlibExt.TwoLevel.LaplaceKernel
