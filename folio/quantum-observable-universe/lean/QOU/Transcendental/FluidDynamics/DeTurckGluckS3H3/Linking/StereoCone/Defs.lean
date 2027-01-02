import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.DeformationInvariance
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.ConeKernel
import QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.LinkingIntegral

/-!
# The linking integral on the 3-sphere and the stereographic projection: definitions

Part of `QOU.Transcendental.FluidDynamics.DeTurckGluckS3H3.Linking.StereoCone`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*.
-/

set_option autoImplicit false

open MeasureTheory Set Real

namespace QOU.FluidDynamics.S3

/-- The coefficient `ρ`. -/
noncomputable def cA : Coef where
  f _ ρ := ρ
  f₁ _ _ := 0
  f₂ _ _ := 1
  f₁₂ _ _ := 0
  cf := by fun_prop
  cf₁ := by fun_prop
  cf₂ := by fun_prop
  cf₁₂ := by fun_prop
  d₁ _ _ := hasDerivAt_const _ _
  d₂ _ _ := hasDerivAt_id _
  d₁₂ _ _ := hasDerivAt_const _ _
  d₂₁ _ _ := hasDerivAt_const _ _

/-- The coefficient `1 - ρ`. -/
noncomputable def cB : Coef where
  f _ ρ := 1 - ρ
  f₁ _ _ := 0
  f₂ _ _ := -1
  f₁₂ _ _ := 0
  cf := by fun_prop
  cf₁ := by fun_prop
  cf₂ := by fun_prop
  cf₁₂ := by fun_prop
  d₁ _ _ := hasDerivAt_const _ _
  d₂ _ _ := (hasDerivAt_id _).const_sub 1
  d₁₂ _ _ := hasDerivAt_const _ _
  d₂₁ _ _ := hasDerivAt_const _ _

/-- The coefficient `σ (1 - 2ρ)`: the vertex is `σ p`. -/
noncomputable def cD : Coef where
  f σ ρ := σ * (1 - 2 * ρ)
  f₁ _ ρ := 1 - 2 * ρ
  f₂ σ _ := -2 * σ
  f₁₂ _ _ := -2
  cf := by fun_prop
  cf₁ := by fun_prop
  cf₂ := by fun_prop
  cf₁₂ := by fun_prop
  d₁ σ ρ := ((hasDerivAt_id σ).mul_const (1 - 2 * ρ)).congr_deriv (by ring)
  d₂ σ ρ := ((((hasDerivAt_id ρ).const_mul 2).const_sub 1).const_mul σ).congr_deriv (by ring)
  d₁₂ σ ρ := (((hasDerivAt_id ρ).const_mul 2).const_sub 1).congr_deriv (by ring)
  d₂₁ σ ρ := ((hasDerivAt_id σ).const_mul (-2)).congr_deriv (by ring)

/-- The coefficient from `ρ` to `2ρ(1-ρ)`. -/
noncomputable def cA' : Coef where
  f σ ρ := (1 - σ) * ρ + σ * (2 * ρ * (1 - ρ))
  f₁ _ ρ := -ρ + 2 * ρ * (1 - ρ)
  f₂ σ ρ := (1 - σ) + σ * (2 - 4 * ρ)
  f₁₂ _ ρ := 1 - 4 * ρ
  cf := by fun_prop
  cf₁ := by fun_prop
  cf₂ := by fun_prop
  cf₁₂ := by fun_prop
  d₁ σ ρ := ((((hasDerivAt_id σ).const_sub 1).mul_const ρ).add ((hasDerivAt_id σ).mul_const _)).congr_deriv (by ring)
  d₂ σ ρ := (((hasDerivAt_id ρ).const_mul (1 - σ)).add
    ((((hasDerivAt_id ρ).const_mul 2).mul ((hasDerivAt_id ρ).const_sub 1)).const_mul σ)).congr_deriv (by simp only [id]; ring)
  d₁₂ σ ρ := ((hasDerivAt_id ρ).neg.add
    (((hasDerivAt_id ρ).const_mul 2).mul ((hasDerivAt_id ρ).const_sub 1))).congr_deriv (by simp only [id]; ring)
  d₂₁ σ ρ := (((hasDerivAt_id σ).const_sub 1).add ((hasDerivAt_id σ).mul_const (2 - 4 * ρ))).congr_deriv (by ring)

/-- The coefficient from `1 - ρ` to `2ρ(1-ρ)`. -/
noncomputable def cB' : Coef where
  f σ ρ := (1 - σ) * (1 - ρ) + σ * (2 * ρ * (1 - ρ))
  f₁ _ ρ := -(1 - ρ) + 2 * ρ * (1 - ρ)
  f₂ σ ρ := -(1 - σ) + σ * (2 - 4 * ρ)
  f₁₂ _ ρ := 3 - 4 * ρ
  cf := by fun_prop
  cf₁ := by fun_prop
  cf₂ := by fun_prop
  cf₁₂ := by fun_prop
  d₁ σ ρ := ((((hasDerivAt_id σ).const_sub 1).mul_const (1 - ρ)).add ((hasDerivAt_id σ).mul_const _)).congr_deriv (by ring)
  d₂ σ ρ := ((((hasDerivAt_id ρ).const_sub 1).const_mul (1 - σ)).add
    ((((hasDerivAt_id ρ).const_mul 2).mul ((hasDerivAt_id ρ).const_sub 1)).const_mul σ)).congr_deriv (by simp only [id]; ring)
  d₁₂ σ ρ := (((hasDerivAt_id ρ).const_sub 1).neg.add
    (((hasDerivAt_id ρ).const_mul 2).mul ((hasDerivAt_id ρ).const_sub 1))).congr_deriv (by simp only [id]; ring)
  d₂₁ σ ρ := (((hasDerivAt_id σ).const_sub 1).neg.add ((hasDerivAt_id σ).mul_const (2 - 4 * ρ))).congr_deriv (by ring)

/-- The coefficient `1 - 2ρ`. -/
noncomputable def cD' : Coef where
  f _ ρ := 1 - 2 * ρ
  f₁ _ _ := 0
  f₂ _ _ := -2
  f₁₂ _ _ := 0
  cf := by fun_prop
  cf₁ := by fun_prop
  cf₂ := by fun_prop
  cf₁₂ := by fun_prop
  d₁ _ _ := hasDerivAt_const _ _
  d₂ _ ρ := (((hasDerivAt_id ρ).const_mul 2).const_sub 1).congr_deriv (by ring)
  d₁₂ _ _ := hasDerivAt_const _ _
  d₂₁ _ _ := hasDerivAt_const _ _

end QOU.FluidDynamics.S3
