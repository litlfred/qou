import QOU.Transcendental.MathlibExt.EisensteinHalf.Voronoi.SummableSq

/-!
# Voronoi's formula at spectral parameter ½: `hasSum_ker`

A step of `Voronoi`.

Archimedean step: T2 hasSum_ker
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

section
variable {c : ℂ} (hc : 0 < c.re)
include hc

omit hc in
/-- `L(x) = Σ_m 2x / (c²m² + x²)`. -/
theorem hasSum_ker (hc : 0 < c.re) {x : ℝ} (hx : 0 < x) : HasSum (fun m : ℕ => ker (c * (m + 1)) x)
    ((Real.pi + 2 * Real.pi / (exp (2 * Real.pi / c * x) - 1)) / c - 1 / x) := by
  have hc0 : c ≠ 0 := fun h => by simp [h] at hc
  have hx0 : (x : ℂ) ≠ 0 := by exact_mod_cast hx.ne'
  have hy : 0 < ((x : ℂ) / c).re := by
    have : ((x : ℂ) / c).re = x * c.re / normSq c := by simp [div_re]
    rw [this]; have := normSq_pos.2 hc0; positivity
  have h1 := (hasSum_coth hy).mul_left (1 / c)
  have e : 1 / c * (Real.pi + 2 * Real.pi / (exp (2 * Real.pi * (x / c)) - 1) - 1 / (x / c)) =
      (Real.pi + 2 * Real.pi / (exp (2 * Real.pi / c * x) - 1)) / c - 1 / x := by
    rw [show 2 * Real.pi * ((x : ℂ) / c) = 2 * Real.pi / c * x by ring]; field_simp
  rw [e] at h1
  refine h1.congr_fun fun m => ?_
  have h2 : ((x : ℂ) / c) ^ 2 + ((m : ℂ) + 1) ^ 2 = ((c * (m + 1)) ^ 2 + (x : ℂ) ^ 2) / c ^ 2 := by
    field_simp; ring
  rw [ker, h2]; field_simp

end

end MathlibExt.EisensteinHalf
