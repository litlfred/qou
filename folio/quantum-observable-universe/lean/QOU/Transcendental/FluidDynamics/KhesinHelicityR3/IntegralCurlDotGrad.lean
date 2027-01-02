import QOU.Transcendental.FluidDynamics.KhesinHelicityR3.HelicityPushVFPullPot
import Mathlib.Analysis.Calculus.LineDeriv.IntegrationByParts

/-!
# `KhesinHelicityR3`: a curl is orthogonal to compactly supported gradients

For a `C¹` field `A` on `ℝ³` and a compactly supported `C²` function `g`,
`∫ curl A ⬝ᵥ ∇g = 0`. Integrating each of the six terms by parts moves the derivative from `A`
to `∇g`, and the second derivatives of `g` cancel in pairs by symmetry.

Archimedean step: T3 `integral_curl_dot_grad`
-/

namespace QOU.FluidDynamics.KhesinHelicityR3
open MeasureTheory

/-- The gradient of a function on `ℝ³`. -/
noncomputable def grad (g : E3 → ℝ) (y : E3) : E3 := fun i => fderiv ℝ g y (e i)

theorem integral_curl_dot_grad {A : E3 → E3} {g : E3 → ℝ} (hA : ContDiff ℝ 1 A)
    (hg : ContDiff ℝ 2 g) (hs : HasCompactSupport g) :
    ∫ y, curl A y ⬝ᵥ grad g y = 0 := by
  have hAd : Differentiable ℝ A := hA.differentiable (by simp)
  have hDg : ContDiff ℝ 1 (fderiv ℝ g) := hg.fderiv_right (by norm_num)
  let G : Fin 3 → E3 → ℝ := fun i y => fderiv ℝ g y (e i)
  let a : Fin 3 → E3 → ℝ := fun k y => A y k
  have hG : ∀ i, ContDiff ℝ 1 (G i) := fun i => hDg.clm_apply contDiff_const
  have ha : ∀ k, ContDiff ℝ 1 (a k) := fun k => contDiff_pi.mp hA k
  have hGs : ∀ i, HasCompactSupport (G i) := fun i => hs.fderiv_apply (𝕜 := ℝ) (e i)
  have hG's : ∀ i j, HasCompactSupport fun y => fderiv ℝ (G i) y (e j) := fun i j =>
    (hGs i).fderiv_apply (𝕜 := ℝ) (e j)
  have hG'c : ∀ i j, Continuous fun y => fderiv ℝ (G i) y (e j) := fun i j =>
    ((hG i).continuous_fderiv (by simp)).clm_apply continuous_const
  have ha'c : ∀ k j, Continuous fun y => fderiv ℝ (a k) y (e j) := fun k j =>
    ((ha k).continuous_fderiv (by simp)).clm_apply continuous_const
  have i1 : ∀ i j k, Integrable fun y => G i y * fderiv ℝ (a k) y (e j) := fun i j k =>
    ((hG i).continuous.mul (ha'c k j)).integrable_of_hasCompactSupport (hGs i).mul_right
  have i2 : ∀ i j k, Integrable fun y => fderiv ℝ (G i) y (e j) * a k y := fun i j k =>
    ((hG'c i j).mul (ha k).continuous).integrable_of_hasCompactSupport (hG's i j).mul_right
  have parts : ∀ i j k, ∫ y, G i y * fderiv ℝ (a k) y (e j)
      = - ∫ y, fderiv ℝ (G i) y (e j) * a k y := fun i j k =>
    integral_mul_fderiv_eq_neg_fderiv_mul_of_integrable (i2 i j k) (i1 i j k)
      (((hG i).continuous.mul (ha k).continuous).integrable_of_hasCompactSupport
        (hGs i).mul_right)
      (fun x _ => (hG i).differentiable (by simp) x) (fun x _ => (ha k).differentiable (by simp) x)
  have symm : ∀ i j y, fderiv ℝ (G i) y (e j) = fderiv ℝ (G j) y (e i) := by
    intro i j y
    have h : ∀ i, fderiv ℝ (G i) y = (fderiv ℝ (fderiv ℝ g) y).flip (e i) := by
      intro i
      have := ((hDg.differentiable (by simp) y).hasFDerivAt.clm_apply
        (hasFDerivAt_const (e i) y)).fderiv
      rw [this]; simp
    rw [h, h]
    simp only [ContinuousLinearMap.flip_apply]
    exact (hg.contDiffAt.isSymmSndFDerivAt (by simp)).eq _ _
  have comp : ∀ k j y, fderiv ℝ A y (e j) k = fderiv ℝ (a k) y (e j) := by
    intro k j y
    have := (hasFDerivAt_pi'.1 (hAd y).hasFDerivAt k).fderiv
    rw [show a k = fun z => A z k from rfl, this]; rfl
  have expand : ∀ y, curl A y ⬝ᵥ grad g y
      = (G 0 y * fderiv ℝ (a 2) y (e 1) - G 0 y * fderiv ℝ (a 1) y (e 2))
        + (G 1 y * fderiv ℝ (a 0) y (e 2) - G 1 y * fderiv ℝ (a 2) y (e 0))
        + (G 2 y * fderiv ℝ (a 1) y (e 0) - G 2 y * fderiv ℝ (a 0) y (e 1)) := by
    intro y
    rw [curl_eq_classical (hAd y)]
    simp [comp, grad, dotProduct, Fin.sum_univ_three, G]
    ring
  simp_rw [expand]
  have split : ∀ {f₁ f₂ f₃ f₄ f₅ f₆ : E3 → ℝ}, Integrable f₁ → Integrable f₂ → Integrable f₃ →
      Integrable f₄ → Integrable f₅ → Integrable f₆ →
      ∫ y, (f₁ y - f₂ y + (f₃ y - f₄ y) + (f₅ y - f₆ y))
        = (∫ y, f₁ y) - (∫ y, f₂ y) + ((∫ y, f₃ y) - ∫ y, f₄ y) + ((∫ y, f₅ y) - ∫ y, f₆ y) := by
    intro f₁ f₂ f₃ f₄ f₅ f₆ h₁ h₂ h₃ h₄ h₅ h₆
    show ∫ y, ((f₁ - f₂) + (f₃ - f₄) + (f₅ - f₆)) y = _
    rw [integral_add' ((h₁.sub h₂).add (h₃.sub h₄)) (h₅.sub h₆),
      integral_add' (h₁.sub h₂) (h₃.sub h₄), integral_sub' h₁ h₂, integral_sub' h₃ h₄,
      integral_sub' h₅ h₆]
  rw [split (i1 0 1 2) (i1 0 2 1) (i1 1 2 0) (i1 1 0 2) (i1 2 0 1) (i1 2 1 0)]
  simp only [parts]
  simp_rw [symm 1 0, symm 2 0, symm 2 1]
  ring

end QOU.FluidDynamics.KhesinHelicityR3
