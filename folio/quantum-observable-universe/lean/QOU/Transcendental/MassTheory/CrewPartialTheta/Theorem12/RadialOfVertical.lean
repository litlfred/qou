import QOU.Transcendental.MassTheory.CrewPartialTheta.Theorem12.VerticalLimit

/-!
# Resurgence of partial theta series: Theorem 1.2: `radial_of_vertical`

A step of `Theorem12`.

Archimedean step: T2 radial_of_vertical
-/

set_option autoImplicit false

open Complex Filter Topology MeasureTheory Set MathlibExt.MedianSum MathlibExt.PartialTheta
open QOU.MassTheory.McSpiritRolenModularResurgence (HasGerm)
open scoped Real

namespace QOU.MassTheory.CrewPartialTheta

variable {M k₁ k₂ : ℕ} {c : ℝ}

/-- A vertical limit of `Σ n g(n) q^{n²}` at `α/b` gives a radial limit at `-1/(2πiα)`. -/
theorem radial_of_vertical {g : ℤ → ℂ} (h : EvenPeriodic M g) {b : ℕ} (hb : 0 < b) {α : ℚ}
    (hα : α ≠ 0) {L : ℂ}
    (hL : Tendsto (fun t : ℝ => partialTheta g ((α / b : ℚ) + I * t)) (𝓝[>] 0) (𝓝 L)) :
    HasRadialLimit (fun x => partialTheta g (toUpper b x)) (-1 / (2 * π * I * α)) L := by
  have hbc : (b : ℂ) ≠ 0 := by exact_mod_cast hb.ne'
  have hbq : (b : ℚ) ≠ 0 := by exact_mod_cast hb.ne'
  have hπ : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hαc : (α : ℂ) ≠ 0 := by exact_mod_cast hα
  have hr : (((α / b : ℚ) : ℝ)) ≠ 0 := by exact_mod_cast div_ne_zero hα hbq
  have := radialLimit_of_sector hb hr (F := partialTheta g) (L := L) fun δ hδ => by
    simpa using h.tendsto_rat (α / b) hL hδ
  convert this using 1
  push_cast; field_simp; rw [I_sq]

end QOU.MassTheory.CrewPartialTheta
