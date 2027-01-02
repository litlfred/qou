/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.MeasureTheory.Integral.DivergenceTheorem
import QOU.Transcendental.MathlibExt.ChernSimonsForm.FderivFlux
import QOU.Transcendental.MathlibExt.ChernSimonsForm.HasDerivAtSetIntegral

/-!
# The Chern–Simons integral over a cube

Archimedean step: T3 `hasDerivAt_cubeIntegral`
-/

set_option autoImplicit false

open MeasureTheory Set QOU.Core.ChernSimonsVariation

namespace MathlibExt.ChernSimonsForm

variable {𝔸 : Type*} [NormedRing 𝔸] [NormedAlgebra ℂ 𝔸]

/-- The integral of `τ (A ∧ dA + 2/3 A ∧ A ∧ A)` over the unit cube, at the time `t`. -/
noncomputable def cubeIntegral (τ : 𝔸 →L[ℂ] ℂ) (a : ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸) (t : ℝ) : ℂ :=
  ∫ x in Icc (0 : Fin 3 → ℝ) 1, density τ.toLinearMap.toAddMonoidHom (a (t, x)) (jet a (t, x))

/-- The integral of the flux through the face `xᵢ = c` of the unit cube. -/
noncomputable def faceIntegral (τ : 𝔸 →L[ℂ] ℂ) (a : ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸) (t : ℝ)
    (i : Fin 3) (c : ℝ) : ℂ :=
  ∫ y in Icc (0 : Fin 2 → ℝ) 1,
    flux τ.toLinearMap.toAddMonoidHom (a (t, i.insertNth c y)) (velocity a (t, i.insertNth c y)) i

/-- **The derivative of the Chern–Simons integral over a cube**, for a family of flat connections,
is the flux of `-τ (A ∧ ∂ₜA)` through the faces. -/
theorem hasDerivAt_cubeIntegral (τ : 𝔸 →L[ℂ] ℂ) (hτ : ∀ x y, τ (x * y) = τ (y * x))
    {a : ℝ × (Fin 3 → ℝ) → Fin 3 → 𝔸} (ha : ∀ j, ContDiff ℝ 2 fun p => a p j) (hf : IsFlat a)
    (t : ℝ) : HasDerivAt (cubeIntegral τ a)
      (∑ i, (faceIntegral τ a t i 1 - faceIntegral τ a t i 0)) t := by
  have h1 : ∀ j, ContDiff ℝ 1 fun p => a p j := fun j => (ha j).of_le (by norm_num)
  have hD : ∀ (w : ℝ × (Fin 3 → ℝ)) (j : Fin 3),
      ContDiff ℝ 1 fun p => fderiv ℝ (fun q => a q j) p w := fun w j =>
    ((ha j).fderiv_right (m := 1) (by norm_num)).clm_apply contDiff_const
  have hτc : ∀ {f : ℝ × (Fin 3 → ℝ) → 𝔸}, ContDiff ℝ 1 f →
      ContDiff ℝ 1 fun p => τ.toLinearMap.toAddMonoidHom (f p) := fun h =>
    (τ.restrictScalars ℝ).contDiff.comp h
  have hg : ContDiff ℝ 1 fun p => density τ.toLinearMap.toAddMonoidHom (a p) (jet a p) :=
    (((hτc ((h1 0).mul ((hD _ 2).sub (hD _ 1)))).add (hτc ((h1 1).mul ((hD _ 0).sub (hD _ 2))))).add
      (hτc ((h1 2).mul ((hD _ 1).sub (hD _ 0))))).add
      (contDiff_const.mul (hτc ((h1 0).mul (((h1 1).mul (h1 2)).sub ((h1 2).mul (h1 1))))))
  have hW : ∀ i, ContDiff ℝ 1 fun p =>
      flux τ.toLinearMap.toAddMonoidHom (a p) (velocity a p) i := by
    have hb := hD (1, 0)
    intro i
    fin_cases i
    · exact hτc (((h1 2).mul (hb 1)).sub ((h1 1).mul (hb 2)))
    · exact hτc (((h1 0).mul (hb 2)).sub ((h1 2).mul (hb 0)))
    · exact hτc (((h1 1).mul (hb 0)).sub ((h1 0).mul (hb 1)))
  have hc : Continuous fun x : Fin 3 → ℝ => (t, x) := continuous_const.prodMk continuous_id
  have hW' : ∀ i (x : Fin 3 → ℝ), HasFDerivAt
      (fun x => flux τ.toLinearMap.toAddMonoidHom (a (t, x)) (velocity a (t, x)) i)
      ((fderiv ℝ (fun p => flux τ.toLinearMap.toAddMonoidHom (a p) (velocity a p) i) (t, x)).comp
        (ContinuousLinearMap.inr ℝ ℝ (Fin 3 → ℝ))) x := fun i x =>
    HasFDerivAt.comp x ((hW i).differentiable one_ne_zero (t, x)).hasFDerivAt
      ((hasFDerivAt_const t x).prodMk (hasFDerivAt_id x))
  have key := hasDerivAt_setIntegral (μ := volume)
    (isCompact_Icc (a := (0 : Fin 3 → ℝ)) (b := 1)) hg t
  refine key.congr_deriv ?_
  have hdiv := integral_divergence_of_hasFDerivAt_off_countable' (0 : Fin 3 → ℝ) 1 zero_le_one
    (fun i x => flux τ.toLinearMap.toAddMonoidHom (a (t, x)) (velocity a (t, x)) i) _ ∅
        countable_empty
    (fun i => ((hW i).continuous.comp hc).continuousOn) (fun x _ i => hW' i x)
    (Continuous.integrableOn_Icc (continuous_finsetSum _ fun i _ =>
      (((hW i).continuous_fderiv one_ne_zero).comp hc).clm_apply continuous_const))
  refine Eq.trans (integral_congr_ae (Filter.Eventually.of_forall fun x => ?_)) hdiv
  refine (fderiv_density_eq τ hτ ha hf (hg.differentiable one_ne_zero) (t, x)).trans ?_
  exact (sum_fderiv_flux τ (fun j => (h1 j).differentiable one_ne_zero _)
    fun j => (hD (1, 0) j).differentiable one_ne_zero _).symm

end MathlibExt.ChernSimonsForm
