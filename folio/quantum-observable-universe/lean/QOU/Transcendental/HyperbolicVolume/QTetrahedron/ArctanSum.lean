import Mathlib.Analysis.SpecialFunctions.Trigonometric.Arctan
import Mathlib.Tactic

set_option autoImplicit false

/-!
# The angles of the q-tetrahedron sum to `π`: `arctan_angles_sum`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.QTetrahedron`.

Archimedean step: T3 `arctan_angles_sum`
-/

namespace QOU.HyperbolicVolume.QTetrahedron

/-- If `s² = 1 + q + q⁻¹`, the three angles with tangents `s`, `s / q`, `q s`
(cotangents in ratio `1 : q : q⁻¹`) sum to `π`. -/
theorem arctan_angles_sum {q s : ℝ} (hq : 0 < q) (hs : 0 < s) (h : s ^ 2 = 1 + q + q⁻¹) :
    Real.arctan s + Real.arctan (s / q) + Real.arctan (q * s) = Real.pi := by
  have hqi : 0 < q⁻¹ := inv_pos.mpr hq
  have h2 : q * s ^ 2 = q ^ 2 + q + 1 := by rw [h]; field_simp; ring
  have hlt : 1 < s * (q * s) := by nlinarith
  have hd : 1 - s * (q * s) = -(q * (q + 1)) := by linear_combination -h2
  have e : (s + q * s) / (1 - s * (q * s)) = -(s / q) := by
    rw [hd]; field_simp; ring
  have := Real.arctan_add_eq_add_pi hlt hs
  rw [e, Real.arctan_neg] at this
  linarith

end QOU.HyperbolicVolume.QTetrahedron
