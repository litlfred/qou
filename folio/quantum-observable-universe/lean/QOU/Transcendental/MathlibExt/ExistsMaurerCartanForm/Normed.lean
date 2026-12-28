import Mathlib.Analysis.Calculus.ContDiff.RCLike
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import MathlibExt.SmoothnessOrder
import QOU.Transcendental.MathlibExt.ExpLogDeriv

/-!
# The Maurer-Cartan form of a space of elements that is closed under commutators

The overview is in `QOU.Transcendental.MathlibExt.ExistsMaurerCartanForm`.

Archimedean step: T3 `MathlibExt.exists_maurerCartan_form_normed`
-/

namespace MathlibExt

open NormedSpace Filter Topology
open scoped ContDiff

/-- **The Maurer-Cartan form of a space of elements that is closed under commutators.** It is the
logarithmic derivative of the exponential. -/
theorem exists_maurerCartan_form_normed {𝔸 W : Type*} [NormedRing 𝔸] [NormedAlgebra ℝ 𝔸]
    [FiniteDimensional ℝ 𝔸] [NormedAddCommGroup W] [NormedSpace ℝ W] (v : W →L[ℝ] 𝔸)
    (hv : Function.Injective v) (hS : ∀ a b, ∃ c, v c = v a * v b - v b * v a) :
    ∃ ϑ : W → W →L[ℝ] W, ContDiff ℝ ∞ ϑ ∧ ϑ 0 = ContinuousLinearMap.id ℝ W ∧
      (∀ a h, v (ϑ a h) = exp (-v a) * fderiv ℝ (fun a => exp (v a)) a h) ∧
      ∀ a h k, v (fderiv ℝ ϑ a h k - fderiv ℝ ϑ a k h) =
        -(v (ϑ a h) * v (ϑ a k) - v (ϑ a k) * v (ϑ a h)) := by
  haveI := FiniteDimensional.complete ℝ 𝔸
  let _ : NormedAlgebra ℚ 𝔸 := NormedAlgebra.restrictScalars ℚ ℝ 𝔸
  obtain ⟨p', hp'⟩ := v.toLinearMap.exists_leftInverse_of_injective (LinearMap.ker_eq_bot.mpr hv)
  let p : 𝔸 →L[ℝ] W := LinearMap.toContinuousLinearMap p'
  have hp (a : W) : p (v a) = a := LinearMap.congr_fun hp' a
  have se : ContDiff ℝ ∞ (exp : 𝔸 → 𝔸) :=
    contDiff_iff_contDiffAt.mpr fun x => (exp_analytic (𝕂 := ℝ) x).contDiffAt
  let κ (a : W) : 𝔸 := exp (v a)
  let κ' (a : W) : 𝔸 := exp (-v a)
  have sκ : ContDiff ℝ ∞ κ := se.comp v.contDiff
  have sκ' : ContDiff ℝ ∞ κ' := se.comp v.contDiff.neg
  have m1 (a : W) : κ' a * κ a = 1 := by
    rw [← exp_add_of_commute_of_mem_ball (𝕂 := ℝ) (Commute.refl (v a)).neg_left (by simp [expSeries_radius_eq_top]) (by simp [expSeries_radius_eq_top]), neg_add_cancel, exp_zero]
  have m2 (a : W) : κ a * κ' a = 1 := by
    rw [← exp_add_of_commute_of_mem_ball (𝕂 := ℝ) (Commute.refl (v a)).neg_right (by simp [expSeries_radius_eq_top]) (by simp [expSeries_radius_eq_top]), add_neg_cancel, exp_zero]
  have mem (a h : W) : ∃ c, v c = logDeriv κ κ' a h := by
    have h1 : fderiv ℝ κ a = (fderiv ℝ exp (v a)).comp v :=
      ((se.differentiable (by simp) _).hasFDerivAt.comp a v.hasFDerivAt).fderiv
    have h2 := logDeriv_exp_mem (S := LinearMap.range v.toLinearMap) (by
      rintro _ ⟨a, rfl⟩ _ ⟨b, rfl⟩
      exact hS a b) ⟨a, rfl⟩ ⟨h, rfl⟩
    change ∃ c, v c = κ' a * fderiv ℝ κ a h
    rw [h1]
    exact h2
  have sL : ContDiff ℝ ∞ (logDeriv κ κ') :=
    ((ContinuousLinearMap.mul ℝ 𝔸).contDiff.comp sκ').clm_comp
      (sκ.fderiv_right (m := ∞) (by simp))
  let ϑ (a : W) : W →L[ℝ] W := p.comp (logDeriv κ κ' a)
  have hϑ (a h : W) : v (ϑ a h) = logDeriv κ κ' a h := by
    obtain ⟨c, hc⟩ := mem a h
    change v (p (logDeriv κ κ' a h)) = _
    rw [← hc, hp]
  have sϑ : ContDiff ℝ ∞ ϑ := contDiff_const.clm_comp sL
  refine ⟨ϑ, sϑ, ?_, hϑ, fun a h k => ?_⟩
  · ext1 h
    refine hv ((hϑ 0 h).trans ?_)
    have h0 : HasFDerivAt exp (1 : 𝔸 →L[ℝ] 𝔸) (v 0) := by
      rw [map_zero]; exact hasFDerivAt_exp_zero
    have h1 : HasFDerivAt κ ((1 : 𝔸 →L[ℝ] 𝔸).comp v) 0 := h0.comp (0 : W) v.hasFDerivAt
    change exp (-v 0) * fderiv ℝ κ 0 h = v h
    rw [h1.fderiv, map_zero, neg_zero, exp_zero, one_mul]
    rfl
  · have h1 := logDeriv_maurerCartan (sκ.contDiffAt.of_le two_le_infty)
      (sκ'.differentiable (by simp) a) (Eventually.of_forall m1) (m2 a) h k
    have h2 (h k : W) : v (fderiv ℝ ϑ a h k) = fderiv ℝ (logDeriv κ κ') a h k := by
      have k1 := (sL.differentiable (by simp) a).hasFDerivAt
      have k2 := ((sϑ.differentiable (by simp) a).hasFDerivAt.clm_apply (hasFDerivAt_const k a))
      have k3 := v.hasFDerivAt.comp a k2
      have k4 := k1.clm_apply (hasFDerivAt_const k a)
      have k5 := DFunLike.congr_fun (k3.unique (k4.congr_of_eventuallyEq
        (Eventually.of_forall fun b => hϑ b k))) h
      simpa using k5
    rw [hϑ, hϑ, ← h1, map_sub, h2, h2]

end MathlibExt
