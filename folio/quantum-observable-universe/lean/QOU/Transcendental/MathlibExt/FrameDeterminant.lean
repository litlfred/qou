import QOU.Transcendental.MathlibExt.FrameDeterminant.RadiusColumnsPos

/-!
# The determinant of an operator and its Gram–Schmidt lengths

The absolute value of the determinant of an operator on `𝕜ⁿ` is the product of the lengths of the
Gram–Schmidt vectors of the images of the standard basis.

* `FrameIntegral.gsVec_eq`: the comparison with Mathlib's Gram–Schmidt vectors.
* `FrameIntegral.norm_det_eq_prod_radius`: the formula.

Archimedean step: T1 `FrameIntegral.norm_det_eq_prod_radius`
-/

namespace MathlibExt.FrameIntegral

open Module StarDot GramCoordinates InnerProductSpace
open scoped InnerProductSpace

variable {𝕜 : Type*} [RCLike 𝕜] {n k : ℕ}

variable {N : ℕ}

/-- **The determinant is the product of the Gram–Schmidt lengths**, up to a factor of absolute
value `1`. -/
theorem norm_det_eq_prod_radius (T : (Op 𝕜 N)ˣ) :
    ‖LinearMap.det (T : Op 𝕜 N).toLinearMap‖ = ∏ j : Fin N, radius (columns (T : Op 𝕜 N)) j := by
  let e := EuclideanSpace.basisFun (Fin N) 𝕜
  have he (j : Fin N) : e j = stdVec 𝕜 N j := by
    rw [stdVec, dif_pos j.2]
    exact EuclideanSpace.basisFun_apply _ _ _
  let b := gramSchmidtOrthonormalBasis (𝕜 := 𝕜) 
    (finrank_euclideanSpace (𝕜 := 𝕜) (ι := Fin N)) (columns (T : Op 𝕜 N))
  have h₁ : LinearMap.det (T : Op 𝕜 N).toLinearMap = e.toBasis.det (columns (T : Op 𝕜 N)) := by
    have h := e.toBasis.det_comp (T : Op 𝕜 N).toLinearMap e.toBasis
    rw [Basis.det_self, mul_one] at h
    rw [← h]
    refine congrArg _ (funext fun j => ?_)
    change (T : Op 𝕜 N) (e.toBasis j) = (T : Op 𝕜 N) (stdVec 𝕜 N j)
    rw [e.coe_toBasis, he]
  have h₂ : e.toBasis.det (columns (T : Op 𝕜 N)) =
      e.toBasis.det b * b.toBasis.det (columns (T : Op 𝕜 N)) := by
    have h := congrArg (fun f => f (columns (T : Op 𝕜 N)))
      (AlternatingMap.eq_smul_basis_det b.toBasis e.toBasis.det)
    simpa only [AlternatingMap.smul_apply, smul_eq_mul, b.coe_toBasis] using h
  rw [h₁, h₂, norm_mul, e.det_to_matrix_orthonormalBasis b, one_mul,
    gramSchmidtOrthonormalBasis_det, norm_prod]
  refine Finset.prod_congr rfl fun j _ => ?_
  have h₃ : gramSchmidt 𝕜 (columns (T : Op 𝕜 N)) j ≠ 0 :=
    gramSchmidt_ne_zero j (linearIndependent_columns T)
  have h₄ : gramSchmidtNormed 𝕜 (columns (T : Op 𝕜 N)) j ≠ 0 := by
    rw [← norm_ne_zero_iff, gramSchmidtNormed_unit_length j (linearIndependent_columns T)]
    exact one_ne_zero
  rw [gramSchmidtOrthonormalBasis_apply _ h₄, gramSchmidtNormed, inner_smul_left, radius, gsVec_eq]
  have h₅ : ⟪gramSchmidt 𝕜 (columns (T : Op 𝕜 N)) j, columns (T : Op 𝕜 N) j⟫_𝕜 =
      (‖gramSchmidt 𝕜 (columns (T : Op 𝕜 N)) j‖ : 𝕜) ^ 2 := by
    conv_lhs => rw [gramSchmidt_def'' 𝕜 (columns (T : Op 𝕜 N)) j]
    rw [inner_add_right, inner_sum, Finset.sum_eq_zero, add_zero, inner_self_eq_norm_sq_to_K]
    intro i hi
    rw [inner_smul_right, gramSchmidt_orthogonal 𝕜 _ (Finset.mem_Iio.1 hi).ne', mul_zero]
  rw [h₅, norm_mul, RCLike.norm_conj, norm_inv, norm_pow, RCLike.norm_ofReal, abs_norm, sq,
    inv_mul_cancel_left₀ (norm_ne_zero_iff.2 h₃)]

end MathlibExt.FrameIntegral
