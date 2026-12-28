import QOU.Transcendental.HyperbolicVolume.QTetrahedron.Shape

set_option autoImplicit false

/-!
# The dihedral angles of the q-tetrahedron: `arg_qShape`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.QTetrahedron`.

Archimedean step: T3 `arg_qShape`
-/

open Complex

namespace QOU.HyperbolicVolume.QTetrahedron

/-- **The shape of the q-tetrahedron.** The dihedral angles, the arguments of the three edge
parameters `z`, `1/(1 - z)`, `(z - 1)/z`, have tangents `s`, `s / q`, `q s` with
`s = √(1 + q + q⁻¹)`: their cotangents are in the ratio `1 : q : q⁻¹`. -/
theorem arg_qShape {q : ℝ} (hq : 0 < q) :
    arg (qShape q) = Real.arctan √(1 + q + q⁻¹) ∧
    arg (1 / (1 - qShape q)) = Real.arctan (√(1 + q + q⁻¹) / q) ∧
    arg ((qShape q - 1) / qShape q) = Real.arctan (q * √(1 + q + q⁻¹)) := by
  have hqi := inv_pos.mpr hq
  have h1 : 0 < 1 + q := by positivity
  have hs : √(1 + q + q⁻¹) ^ 2 = 1 + q + q⁻¹ := Real.sq_sqrt (by positivity)
  set s := √(1 + q + q⁻¹) with hsdef
  have key : ∀ {u : ℂ} {r t : ℝ}, 0 < r → u = (r : ℂ) * (1 + t * I) →
      arg u = Real.arctan t := by
    intro u r t hr hu
    have hn : ‖(1 + (t : ℂ) * I)‖ = √(1 + t ^ 2) := by
      rw [Complex.norm_def, normSq_apply]; congr 1; simp; ring
    rw [hu, arg_real_mul _ hr, arg_of_re_nonneg (by simp), hn, Real.arctan_eq_arcsin]
    simp
  have hz : qShape q = ((1 / (1 + q) : ℝ) : ℂ) * (1 + s * I) := by
    apply Complex.ext
    · rw [re_ofReal_mul]; simp [qShape]
    · rw [im_ofReal_mul]; simp only [qShape, ← hsdef]; simp; ring
  have hs' : (s : ℂ) ^ 2 * q = q ^ 2 + q + 1 := by
    have : s ^ 2 * q = q ^ 2 + q + 1 := by rw [hs]; field_simp; ring
    exact_mod_cast this
  have cq : (q : ℂ) ≠ 0 := by exact_mod_cast hq.ne'
  have c1 : (1 + q : ℂ) ≠ 0 := by exact_mod_cast h1.ne'
  have c2 : (q ^ 2 + 1 : ℂ) ≠ 0 := by exact_mod_cast (by positivity : q ^ 2 + 1 ≠ 0)
  have z0 : qShape q ≠ 0 := fun h => by
    have := congrArg Complex.re h
    simp only [qShape, zero_re] at this
    exact (one_div_pos.mpr h1).ne' this
  have z1 : 1 - qShape q ≠ 0 := fun h => by
    have := congrArg Complex.re h
    simp only [qShape, sub_re, one_re, zero_re] at this
    have e : 1 - 1 / (1 + q) = q / (1 + q) := by field_simp; ring
    rw [e] at this
    exact (div_pos hq h1).ne' this
  have hz2 : qShape q = (1 + s * I) / (1 + q) := by
    rw [hz]; push_cast; field_simp
  have e2 : (q + s * I) * (q - s * I) * q = (1 + q) * (q ^ 2 + 1) := by
    linear_combination hs' - q * s ^ 2 * I_sq
  have e3 : (1 + q * s * I) * (1 + s * I) = (1 + q) * (s * I - q) := by
    linear_combination q * s ^ 2 * I_sq - hs'
  refine ⟨key (by positivity) hz,
    key (r := q ^ 2 / (q ^ 2 + 1)) (t := s / q) (by positivity) ?_,
    key (r := 1 / (1 + q)) (t := q * s) (by positivity) ?_⟩
  · have w : 1 - qShape q = (q - s * I) / (1 + q) := by
      rw [hz2, eq_div_iff c1, sub_mul, div_mul_cancel₀ _ c1]; ring
    rw [div_eq_iff z1, w]
    push_cast
    calc (1 : ℂ) = ((q + s * I) * (q - s * I) * q) / ((1 + q) * (q ^ 2 + 1)) := by
          rw [e2, div_self (mul_ne_zero c1 c2)]
      _ = _ := by field_simp
  · have w : qShape q - 1 = (1 + q) * (s * I - q) / ((1 + q) * (1 + q)) := by
      rw [hz2, mul_div_mul_left _ _ c1, eq_div_iff c1, sub_mul, div_mul_cancel₀ _ c1]; ring
    rw [div_eq_iff z0, w, ← e3, hz2]
    push_cast
    field_simp

end QOU.HyperbolicVolume.QTetrahedron
