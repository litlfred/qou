import QOU.Transcendental.MathlibExt.DeterminantNormalisation.ModulusUnit

/-!
# The normalisation of the cone of Hermitian squares by the determinant, step 7 of 9: `exists_modulus_mem_Icc`

The overview is in `QOU.Transcendental.MathlibExt.DeterminantNormalisation`.

Archimedean step: T3 `HermitianSquares.exists_modulus_mem_Icc`
-/

namespace MathlibExt.HermitianSquares

open Set SmoothForms UnitModulus HomogeneousFunction SquareIntegrableForms
open scoped ContDiff Topology

variable {A : Type} [NormedRing A] [NormedAlgebra ℝ A] [FiniteDimensional ℝ A] [CompleteSpace A]

variable [StarRing A] [StarModule ℝ A] [ContinuousStar A]

variable [Nontrivial A] (hd : ∀ g : Aˣ, |LinearMap.det (LinearMap.mulRight ℝ (g : A))| =
  |LinearMap.det (LinearMap.mulLeft ℝ (g : A))|)

include hd

/-- The part of the group where the homogeneous function is in a bounded interval. -/
theorem exists_modulus_mem_Icc {a : ℝ} (ha : 0 < a) (b : ℝ) : ∃ B : ℝ, ∀ g : Aˣ,
    (determinantNorm hd).toFun ((action A).act g 1) ∈ Ico a b → modulus ℝ g ∈ Icc B⁻¹ B := by
  let D := Module.finrank ℝ A
  have hD : D ≠ 0 := Module.finrank_pos.ne'
  set B := max 1 (max b a⁻¹)
  have hB : 1 ≤ B := le_max_left _ _
  have hB₀ : 0 < B := one_pos.trans_le hB
  have hB₁ : 1 ≤ B ^ D := one_le_pow₀ hB
  refine ⟨B ^ D, fun g h₁ => ?_⟩
  have hm := modulus_pos (R := ℝ) g
  have h₂ : (determinantNorm hd).toFun ((action A).act g 1) ^ D = modulus ℝ g ^ 2 := by
    change (|LinearMap.det (LinearMap.mulLeft ℝ (((action A).act g 1 : Herm A) : A))| ^ _) ^ D = _
    rw [abs_det_act hd, coe_one, LinearMap.mulLeft_one, LinearMap.det_id, abs_one, mul_one]
    exact Real.rpow_inv_natCast_pow (sq_nonneg _) hD
  have h₃ : (determinantNorm hd).toFun ((action A).act g 1) ≤ B :=
    h₁.2.le.trans ((le_max_left _ _).trans (le_max_right _ _))
  have h₄ : B⁻¹ ≤ (determinantNorm hd).toFun ((action A).act g 1) :=
    (inv_le_of_inv_le₀ ha ((le_max_right _ _).trans (le_max_right _ _))).trans h₁.1
  have h₅ : modulus ℝ g ^ 2 ≤ B ^ D := by
    rw [← h₂]
    exact pow_le_pow_left₀ ((inv_pos.2 hB₀).le.trans h₄) h₃ D
  have h₆ : (B ^ D)⁻¹ ≤ modulus ℝ g ^ 2 := by
    rw [← h₂, ← inv_pow]
    exact pow_le_pow_left₀ (inv_pos.2 hB₀).le h₄ D
  have h₈ : (B ^ D)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ hB₁
  constructor
  · by_contra h₇
    rw [not_le] at h₇
    nlinarith
  · by_contra h₇
    rw [not_le] at h₇
    nlinarith

end MathlibExt.HermitianSquares
