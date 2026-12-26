import QOU.Transcendental.MathlibExt.DeterminantNormalisation.AbsDetPos

/-!
# The normalisation of the cone of Hermitian squares by the determinant, step 5 of 9: `determinantNorm_act_one`

The overview is in `QOU.Transcendental.MathlibExt.DeterminantNormalisation`.

Archimedean step: T3 `HermitianSquares.determinantNorm_act_one`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms UnitModulus HomogeneousFunction SquareIntegrableForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A]

variable [Nontrivial A] (hd : ∀ g : Aˣ, |LinearMap.det (LinearMap.mulRight ℝ (g : A))| =
  |LinearMap.det (LinearMap.mulLeft ℝ (g : A))|)

include hd

/-- **The homogeneous function `|det L_x|^(1/d)`.** -/
noncomputable def determinantNorm : HomogeneousFunction A where
  toFun y := |LinearMap.det (LinearMap.mulLeft ℝ (y : A))| ^ ((Module.finrank ℝ A : ℝ)⁻¹)
  contDiffOn := by
    have h₁ : ContDiff ℝ ∞ fun y : Herm A => LinearMap.det (LinearMap.mulLeft ℝ (y : A)) :=
      contDiff_det_mulLeft.comp (selfAdjoint.submodule ℝ A).subtypeL.contDiff
    refine ContDiffOn.rpow_const_of_ne (fun y hy => ?_) fun y hy => (abs_det_pos hy).ne'
    exact ((contDiffAt_abs (abs_pos.1 (abs_det_pos hy))).comp y h₁.contDiffAt).contDiffWithinAt
  pos y hy := Real.rpow_pos_of_pos (abs_det_pos hy) _
  act g y hy := by
    rw [abs_det_act hd, abs_det_act hd, coe_one, LinearMap.mulLeft_one, LinearMap.det_id, abs_one,
      mul_one, Real.mul_rpow (sq_nonneg _) (abs_nonneg _)]
  smul_one r hr := by
    have h₁ : LinearMap.mulLeft ℝ (((r • 1 : Herm A)) : A) = r • LinearMap.id :=
      LinearMap.ext fun x => by
        change r • ((1 : Herm A) : A) * x = r • x
        rw [coe_one, smul_mul_assoc, one_mul]
    rw [h₁, LinearMap.det_smul, LinearMap.det_id, mul_one, abs_of_pos (pow_pos hr _),
      Real.pow_rpow_inv_natCast hr.le Module.finrank_pos.ne']

theorem determinantNorm_act_one {g : Aˣ} (h : modulus ℝ g = 1) :
    (determinantNorm hd).toFun ((action A).act g 1) = 1 := by
  change |LinearMap.det (LinearMap.mulLeft ℝ (((action A).act g 1 : Herm A) : A))| ^ _ = 1
  rw [abs_det_act hd, h, coe_one, LinearMap.mulLeft_one, LinearMap.det_id, abs_one, mul_one,
      one_pow,
    Real.one_rpow]

end MathlibExt.HermitianSquares
