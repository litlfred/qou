import QOU.Transcendental.HyperbolicVolume.QTetrahedron.Angles
import QOU.Transcendental.HyperbolicVolume.QTetrahedron.ArctanSum

set_option autoImplicit false

/-!
# The ideal q-tetrahedron, its angles and its mirror image: `ideal_q_tetrahedron`

One archimedean statement per module (transcendental per-theorem strangler); the
overview is in `QOU.Transcendental.HyperbolicVolume.QTetrahedron`.

Archimedean step: T3 `ideal_q_tetrahedron`
-/

open Complex

namespace QOU.HyperbolicVolume.QTetrahedron

/-- **The ideal q-tetrahedron.** Let `q > 0`, `s = √(1 + q + q⁻¹)` and `z = (1 + i s)/(1 + q)`.
Then `z` lies in the upper half plane, `z z̄ = q⁻¹` and `(1 + q)(z + z̄) = 2`; the three dihedral
angles have tangents `s`, `s / q`, `q s` and sum to `π`; the shape for `q⁻¹` is `q z`, the
inverse of `z̄`, and it has the same angles with the second and third exchanged. -/
theorem ideal_q_tetrahedron {q : ℝ} (hq : 0 < q) :
    0 < (qShape q).im ∧ qShape q * (starRingEnd ℂ) (qShape q) = ((q⁻¹ : ℝ) : ℂ) ∧
    (1 + (q : ℂ)) * (qShape q + (starRingEnd ℂ) (qShape q)) = 2 ∧
    (arg (qShape q) = Real.arctan √(1 + q + q⁻¹) ∧
      arg (1 / (1 - qShape q)) = Real.arctan (√(1 + q + q⁻¹) / q) ∧
      arg ((qShape q - 1) / qShape q) = Real.arctan (q * √(1 + q + q⁻¹))) ∧
    arg (qShape q) + arg (1 / (1 - qShape q)) + arg ((qShape q - 1) / qShape q) = Real.pi ∧
    qShape q⁻¹ = q * qShape q ∧ qShape q⁻¹ * (starRingEnd ℂ) (qShape q) = 1 ∧
    arg (qShape q⁻¹) = arg (qShape q) ∧
    arg (1 / (1 - qShape q⁻¹)) = arg ((qShape q - 1) / qShape q) ∧
    arg ((qShape q⁻¹ - 1) / qShape q⁻¹) = arg (1 / (1 - qShape q)) := by
  have hqi := inv_pos.mpr hq
  have p := qShapePair hq
  have a := arg_qShape hq
  have b := arg_qShape hqi
  have e : 1 + q⁻¹ + q⁻¹⁻¹ = 1 + q + q⁻¹ := by rw [inv_inv]; ring
  rw [e] at b
  have h1 : 1 + q ≠ 0 := by positivity
  have hs : 0 < √(1 + q + q⁻¹) := Real.sqrt_pos.mpr (by positivity)
  have m : qShape q⁻¹ = q * qShape q := by
    have h2 : 1 + q⁻¹ ≠ 0 := by positivity
    have h3 : q ≠ 0 := hq.ne'
    apply Complex.ext
    · rw [re_ofReal_mul]; simp only [qShape]; field_simp; ring
    · rw [im_ofReal_mul]; simp only [qShape]; rw [e]; field_simp; ring
  refine ⟨?_, p.norm, p.trace, a, ?_, m, ?_, ?_, ?_, ?_⟩
  · simp only [qShape]; positivity
  · rw [a.1, a.2.1, a.2.2]
    exact arctan_angles_sum hq hs (Real.sq_sqrt (by positivity))
  · rw [m]; exact p.mirror_mul_conj
  · rw [a.1, b.1]
  · rw [a.2.2, b.2.1]; congr 1; field_simp
  · rw [a.2.1, b.2.2]; congr 1; field_simp

end QOU.HyperbolicVolume.QTetrahedron
