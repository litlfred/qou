import QOU.Transcendental.MathlibExt.EisensteinHalf.Voronoi.TauAddTauNeg

/-!
# Voronoi's formula at spectral parameter ½: `norm_ker_le`

A step of `Voronoi`.

Archimedean step: T2 norm_ker_le
-/

set_option autoImplicit false

open Complex Set Filter Topology MeasureTheory

namespace MathlibExt.EisensteinHalf

section
variable {c : ℂ} (hc : 0 < c.re)
include hc

theorem norm_ker_le (m : ℕ) (x : ℝ) :
    ‖ker (c * (m + 1)) x‖ ≤ 2 * |x| / c.re ^ 2 * (1 / ((m : ℝ) + 1) ^ 2) := by
  have h1 := ker_den (a := c * (m + 1)) (by simpa using mul_pos hc m.cast_add_one_pos) x
  have h2 : (c * (m + 1)).re = c.re * (m + 1) := by simp
  rw [h2] at h1
  rw [ker, norm_div, norm_mul, Complex.norm_ofNat, Complex.norm_real, Real.norm_eq_abs]
  calc _ ≤ 2 * |x| / (c.re * (m + 1)) ^ 2 := by gcongr
    _ = _ := by rw [mul_pow]; field_simp

end

end MathlibExt.EisensteinHalf
