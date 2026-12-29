import BraidKnotOctonion.SpecialUnitaryTwoCoordinates
import MathlibExt.CrossAutomorphism

/-!
# Each automorphism of the cross product is a conjugation in `SU(2)`

An injective linear map `ρ` of `ℝ³` with `ρ x × ρ y = ρ (x × y)` is the conjugation by an element of
`SU(2)`, seen on the imaginary parts of unit quaternions. This is the surjection `SU(2) → SO(3)`.
`MathlibExt.CrossSquare.exists_quaternion` gives the quaternion, and a square root in `ℝ` gives it
norm `1`.
-/

namespace QOU.Eightfold.ButruilleNK.SU2

open MathlibExt.DotCross MathlibExt.CrossSquare

/-- An automorphism of the cross product of `ℝ³` is the conjugation by an element of `SU(2)`. -/
theorem exists_conj {ρ : (Fin 3 → ℝ) →ₗ[ℝ] (Fin 3 → ℝ)}
    (hρ : ∀ x y, crossProduct (ρ x) (ρ y) = ρ (crossProduct x y)) (h0 : ∀ x, ρ x = 0 → x = 0) :
    ∃ u : SU 2, ∀ p, re (u * p * u⁻¹) = re p ∧ im (u * p * u⁻¹) = ρ (im p) := by
  obtain ⟨q, hq, h⟩ := exists_quaternion hρ h0
  let v : (Fin 3 → ℝ) := ![q.imI, q.imJ, q.imK]
  have hN : 0 < q.re * q.re + dotProduct v v := by
    by_contra hc
    have h1 := mul_self_nonneg q.re
    have h2 := dot_nonneg v
    have h3 : q.re = 0 := mul_self_eq_zero.1 (by linarith)
    have h4 : v = 0 := dot_self_eq_zero (by linarith)
    refine hq ?_
    ext
    exacts [h3, congrFun h4 0, congrFun h4 1, congrFun h4 2]
  obtain ⟨s, hs⟩ := Real.isSquare_iff.mpr hN.le
  have hs0 : s ≠ 0 := fun h1 => by rw [hs, h1, mul_zero] at hN; exact lt_irrefl _ hN
  obtain ⟨c, hc⟩ : ∃ c, c * s = 1 := ⟨s⁻¹, inv_mul_cancel₀ hs0⟩
  have hc1 : c * c * (q.re * q.re + dotProduct v v) = 1 := by
    rw [hs]; linear_combination (c * s + 1) * hc
  let u : SU 2 := mk (c * q.re) (c • v) (by
    rw [smul_dotProduct, dotProduct_smul, smul_eq_mul, smul_eq_mul]
    linear_combination hc1)
  refine ⟨u, fun p => ?_⟩
  obtain ⟨w, hw1, hw2⟩ : ∃ w : SU 2, re w = re p ∧ im w = ρ (im p) :=
    ⟨mk (re p) (ρ (im p)) (by rw [dot_map hρ h0]; exact norm p), re_mk _ _ _, im_mk _ _ _⟩
  have h1 : u * p = w * u := by
    have h2 := h (im p)
    have r0 := congrArg QuaternionAlgebra.re h2
    have r1 := congrArg QuaternionAlgebra.imI h2
    have r2 := congrArg QuaternionAlgebra.imJ h2
    have r3 := congrArg QuaternionAlgebra.imK h2
    simp [imq] at r0 r1 r2 r3
    have v0 : v 0 = q.imI := rfl
    have v1 : v 1 = q.imJ := rfl
    have v2 : v 2 = q.imK := rfl
    refine ext ?_ ?_
    · rw [re_mul, re_mul, hw1, hw2, re_mk, im_mk]
      simp only [dot_apply, Pi.smul_apply, smul_eq_mul, v0, v1, v2]
      linear_combination c * r0
    · rw [im_mul, im_mul, hw1, hw2, re_mk, im_mk]
      funext i
      simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul]
      fin_cases i
      · change _ + _ + (c * v 1 * im p 2 - c * v 2 * im p 1) =
          _ + _ + (ρ (im p) 1 * (c * v 2) - ρ (im p) 2 * (c * v 1))
        rw [v1, v2]
        change c * q.re * im p 0 + re p * (c * v 0) + _ =
          re p * (c * v 0) + c * q.re * ρ (im p) 0 + _
        linear_combination c * r1
      · change _ + _ + (c * v 2 * im p 0 - c * v 0 * im p 2) =
          _ + _ + (ρ (im p) 2 * (c * v 0) - ρ (im p) 0 * (c * v 2))
        rw [v0, v2]
        change c * q.re * im p 1 + re p * (c * v 1) + _ =
          re p * (c * v 1) + c * q.re * ρ (im p) 1 + _
        linear_combination c * r2
      · change _ + _ + (c * v 0 * im p 1 - c * v 1 * im p 0) =
          _ + _ + (ρ (im p) 0 * (c * v 1) - ρ (im p) 1 * (c * v 0))
        rw [v0, v1]
        change c * q.re * im p 2 + re p * (c * v 2) + _ =
          re p * (c * v 2) + c * q.re * ρ (im p) 2 + _
        linear_combination c * r3
  rw [h1, mul_inv_cancel_right]
  exact ⟨hw1, hw2⟩

end QOU.Eightfold.ButruilleNK.SU2
