import QOU.Transcendental.MassTheory.CrewPartialTheta.BorelKernel.RaySlit

/-!
# Resurgence of partial theta series: the Borel transform as a kernel sum: `ray_props`

A step of `BorelKernel`.

Archimedean step: T2 ray_props
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum
open scoped Real

namespace MathlibExt.PartialTheta

variable {N : ℕ} {g : ℤ → ℂ}

theorem ray_props {ε : ℝ} (hε : Real.sin ε ≠ 0) {P : ℝ} (hP : 0 ≤ P) (t : ℝ) (ht : 0 ≤ t) :
    |Real.sin ε| ≤ ‖1 - (t : ℂ) * (exp (ε * I) / P)‖ ∧
      1 - (t : ℂ) * (exp (ε * I) / P) ∈ slitPlane := by
  have e : (t : ℂ) * (exp (ε * I) / P) = ((t / P : ℝ) : ℂ) * exp (ε * I) := by push_cast; ring
  rw [e]
  exact ⟨sin_le_norm _, ray_slit hε (by positivity)⟩

end MathlibExt.PartialTheta
