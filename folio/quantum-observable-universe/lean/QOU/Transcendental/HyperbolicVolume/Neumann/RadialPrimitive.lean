import Mathlib.Analysis.SpecialFunctions.Trigonometric.InverseDeriv
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.SpecialFunctions.Sqrt

/-!
# A primitive of the volume form of the unit quaternions, outside a small ball around `±1`

On the unit quaternions, the exterior derivative of `ψ(x₀) (x₁ dx₂∧dx₃ + x₂ dx₃∧dx₁ + x₃ dx₁∧dx₂)` is `P(x₀)` times the volume form, with
`P(t) = 3 t ψ(t) - (1 - t²) ψ'(t)`. There is an odd smooth `ψ` with `P = 1` for `|t| ≤ t₁`, for every `t₁ < 1`. Because `ψ` is odd, the form
descends to the rotation group.

With `w = √(1 - t²)` the function is `ψ = χ A / w³`, where `A' = -w`, `A(0) = 0`, and `χ` is a bump function.

Archimedean step: T3 exists_radialPrimitive
-/

set_option autoImplicit false

namespace QOU.HyperbolicVolume.Neumann

open Filter Topology Set ContDiff

/-- **The primitive.** The function `Φ` is an antiderivative that gives the integral of `1 - P`. -/
theorem exists_radialPrimitive {t₁ : ℝ} (h0 : 0 < t₁) (h1 : t₁ < 1) : ∃ ψ P Φ : ℝ → ℝ, ContDiff ℝ ∞ ψ ∧ (∀ t, ψ (-t) = -ψ t) ∧
    (∀ t, P t = 3 * t * ψ t - (1 - t ^ 2) * deriv ψ t) ∧ (∀ t, |t| ≤ t₁ → P t = 1) ∧ Continuous Φ ∧ Φ 1 = -(Real.pi / 4) ∧
      (∀ t, |t| ≤ t₁ → Φ t = 0) ∧ ∀ t, |t| < 1 → HasDerivAt Φ (-(√(1 - t ^ 2) * (1 - P t))) t := by
  let χ : ContDiffBump (0 : ℝ) := ⟨(2 * t₁ + 1) / 3, (t₁ + 2) / 3, by linarith, by linarith⟩
  have hin : t₁ < χ.rIn := show t₁ < (2 * t₁ + 1) / 3 by linarith
  have hout : χ.rOut < 1 := show (t₁ + 2) / 3 < 1 by linarith
  have hχ1 : ∀ t : ℝ, |t| < χ.rIn → ∀ᶠ s in 𝓝 t, χ s = 1 := fun t ht => by
    filter_upwards [(continuous_abs.continuousAt.eventually_lt continuousAt_const ht)] with s hs
    exact χ.one_of_mem_closedBall (by rw [mem_closedBall_zero_iff]; exact hs.le)
  have hχ0 : ∀ t : ℝ, χ.rOut ≤ |t| → χ t = 0 := fun t ht => χ.zero_of_le_dist (by rwa [dist_zero_right])
  let A : ℝ → ℝ := fun t => -(Real.arcsin t + t * √(1 - t ^ 2)) / 2
  have hw : ∀ t : ℝ, |t| < 1 → 0 < 1 - t ^ 2 := fun t ht => by
    have := (sq_lt_one_iff_abs_lt_one t).2 ht
    linarith
  have hws : ∀ t : ℝ, |t| < 1 → HasDerivAt (fun s => √(1 - s ^ 2)) (-t / √(1 - t ^ 2)) t := fun t ht => by
    have e := (((hasDerivAt_id t).pow 2).const_sub 1).sqrt (hw t ht).ne'
    refine e.congr_deriv ?_
    simp only [id]
    field_simp
    simp
  have hA : ∀ t : ℝ, |t| < 1 → HasDerivAt A (-√(1 - t ^ 2)) t := fun t ht => by
    obtain ⟨h2, h3⟩ := abs_lt.1 ht
    have e := (((Real.hasDerivAt_arcsin h2.ne' h3.ne).add ((hasDerivAt_id t).mul (hws t ht))).neg).div_const 2
    refine e.congr_deriv ?_
    have h4 := Real.sqrt_pos.2 (hw t ht)
    have h5 := Real.sq_sqrt (hw t ht).le
    simp only [id]
    field_simp
    rw [h5]; ring
  let ψ : ℝ → ℝ := fun t => χ t * (A t / ((1 - t ^ 2) * √(1 - t ^ 2)))
  have hψ0 : ∀ t : ℝ, χ.rOut < |t| → ψ =ᶠ[𝓝 t] fun _ => 0 := fun t ht => by
    filter_upwards [continuousAt_const.eventually_lt continuous_abs.continuousAt ht] with s hs
    show χ s * _ = 0
    rw [hχ0 s hs.le, zero_mul]
  have hψd : ∀ t : ℝ, |t| < 1 → HasDerivAt ψ (deriv χ t * (A t / ((1 - t ^ 2) * √(1 - t ^ 2))) +
      χ t * ((-√(1 - t ^ 2)) / ((1 - t ^ 2) * √(1 - t ^ 2)) + 3 * t * A t / ((1 - t ^ 2) ^ 2 * √(1 - t ^ 2)))) t := fun t ht => by
    have h4 := Real.sqrt_pos.2 (hw t ht)
    have h5 := Real.sq_sqrt (hw t ht).le
    have h6 := hw t ht
    have e1 : HasDerivAt (fun s : ℝ => 1 - s ^ 2) (-(2 * t)) t := by
      simpa using ((hasDerivAt_id t).pow 2).const_sub 1
    have e := ((χ.contDiff (n := 1)).differentiable (by simp) t).hasDerivAt.mul ((hA t ht).div (e1.mul (hws t ht)) (mul_pos h6 h4).ne')
    refine e.congr_deriv ?_
    congr 1
    congr 1
    have h7 : √(1 - t ^ 2) ^ 2 = 1 - t ^ 2 := h5
    generalize √(1 - t ^ 2) = w at *
    have h8 : (1 - t ^ 2) = w ^ 2 := h7.symm
    simp only [Pi.mul_apply, h8, Real.sqrt_sq h4.le]
    field_simp
    ring
  let P : ℝ → ℝ := fun t => 3 * t * ψ t - (1 - t ^ 2) * deriv ψ t
  have hP : ∀ t : ℝ, |t| < 1 → √(1 - t ^ 2) * P t = √(1 - t ^ 2) * χ t - deriv χ t * A t := fun t ht => by
    have h4 := Real.sqrt_pos.2 (hw t ht)
    have h7 := Real.sq_sqrt (hw t ht).le
    simp only [P, (hψd t ht).deriv, ψ]
    generalize √(1 - t ^ 2) = w at *
    rw [← h7]
    field_simp
    ring
  have hχd : ∀ t : ℝ, |t| < χ.rIn → deriv χ t = 0 := fun t ht => by
    rw [EventuallyEq.deriv_eq (f₁ := χ) (f := fun _ => (1 : ℝ)) (hχ1 t ht), deriv_const]
  refine ⟨ψ, P, fun t => (1 - χ t) * A t, ?_, fun t => ?_, fun t => rfl, fun t ht => ?_, ?_, ?_, fun t ht => ?_, fun t ht => ?_⟩
  · refine contDiff_iff_contDiffAt.2 fun t => ?_
    rcases lt_or_ge |t| 1 with ht | ht
    · obtain ⟨h2, h3⟩ := abs_lt.1 ht
      have e1 : ContDiffAt ℝ ∞ (fun s : ℝ => 1 - s ^ 2) t := contDiffAt_const.sub (contDiffAt_id.pow 2)
      have e2 : ContDiffAt ℝ ∞ (fun s : ℝ => √(1 - s ^ 2)) t := e1.sqrt (hw t ht).ne'
      exact χ.contDiffAt.mul ((((Real.contDiffAt_arcsin h2.ne' h3.ne).add (contDiffAt_id.mul e2)).neg.div_const 2).div (e1.mul e2)
        (mul_pos (hw t ht) (Real.sqrt_pos.2 (hw t ht))).ne')
    · exact contDiffAt_const.congr_of_eventuallyEq (hψ0 t (hout.trans_le ht))
  · simp only [ψ, A, χ.neg, Real.arcsin_neg, neg_sq]; ring
  · have h2 : |t| < 1 := ht.trans_lt h1
    have h3 := hP t h2
    rw [hχd t (ht.trans_lt hin), (hχ1 t (ht.trans_lt hin)).self_of_nhds, zero_mul, sub_zero] at h3
    exact mul_left_cancel₀ (Real.sqrt_pos.2 (hw t h2)).ne' h3
  · exact (continuous_const.sub χ.continuous).mul (((Real.continuous_arcsin.add (continuous_id.mul
      ((continuous_const.sub (continuous_id.pow 2)).sqrt))).neg).div_const 2)
  · simp only [A, Real.arcsin_one]
    rw [hχ0 1 (by rw [abs_one]; exact hout.le)]
    norm_num; ring
  · simp only [(hχ1 t (ht.trans_lt hin)).self_of_nhds, sub_self, zero_mul]
  · refine ((((χ.contDiff (n := 1)).differentiable (by simp) t).hasDerivAt.const_sub 1).mul (hA t ht)).congr_deriv ?_
    linear_combination -hP t ht

end QOU.HyperbolicVolume.Neumann
