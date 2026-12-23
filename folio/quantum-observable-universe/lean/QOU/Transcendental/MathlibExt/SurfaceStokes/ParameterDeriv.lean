import QOU.Transcendental.MathlibExt.SurfaceStokes.TransportNormLe
import QOU.Transcendental.MathlibExt.SurfaceStokes.IntegralEqSub
import QOU.Transcendental.MathlibExt.SurfaceStokes.InverseDeriv
import Mathlib.Analysis.Calculus.MeanValue
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.Tactic.NoncommRing

/-!
# How parallel transport changes with a parameter

Let `H(·, t)` transport `a(·, t)`. Then `∂ₜ H(1, t) = (∫ H (∂ₜ a) H⁻¹ ds) H(1, t)`.

Duhamel's formula writes `H(s, t) H(s, t₀)⁻¹ - 1` as the integral of
`H(r, t) (a(r, t) - a(r, t₀)) H(r, t₀)⁻¹`. Divide by `t - t₀` and pass to the limit under the
integral sign: the growth bound and the mean value inequality dominate the integrand.

Step of `QOU.Transcendental.MathlibExt.SurfaceStokes`; bean qou-6ers.

Archimedean step: T3 hasDerivWithinAt_transport
-/

set_option autoImplicit false

namespace SurfaceStokes

open Set Filter Topology MeasureTheory

variable {A : Type*} [NormedRing A] [NormedAlgebra ℝ A]

local notation "I" => Icc (0 : ℝ) 1

/-- **Dependence on a parameter.** -/
theorem hasDerivWithinAt_transport [CompleteSpace A] {a a' : ℝ → ℝ → A} {H : ℝ → ℝ → A}
    (ha : ∀ t ∈ I, ContinuousOn (fun s => a s t) I)
    (hda : ∀ s ∈ I, ∀ t ∈ I, HasDerivWithinAt (a s) (a' s t) I t)
    {M M' : ℝ} (hM : ∀ s ∈ I, ∀ t ∈ I, ‖a s t‖ ≤ M) (hM' : ∀ s ∈ I, ∀ t ∈ I, ‖a' s t‖ ≤ M')
    (hH : ∀ t ∈ I, IsTransport (fun s => a s t) (fun s => H s t))
    (hu : ∀ t ∈ I, ∀ s ∈ I, IsUnit (H s t)) {t₀ : ℝ} (ht₀ : t₀ ∈ I) :
    (∀ s ∈ I, ContinuousWithinAt (H s) I t₀) ∧
    HasDerivWithinAt (H 1)
      ((∫ s in (0 : ℝ)..1, H s t₀ * a' s t₀ * Ring.inverse (H s t₀)) * H 1 t₀) I t₀ := by
  set G : ℝ → A := fun s => Ring.inverse (H s t₀) with hG
  have hGd : ∀ s ∈ I, HasDerivWithinAt G (-(a s t₀ * G s)) I s := fun s hs => by
    have := hasDerivWithinAt_ringInverse ((hH t₀ ht₀).2 s hs) (hu t₀ ht₀ s hs)
    rwa [← mul_assoc, Ring.inverse_mul_cancel _ (hu t₀ ht₀ s hs), one_mul] at this
  have hGc : ContinuousOn G I := fun s hs => (hGd s hs).continuousWithinAt
  have hG0 : G 0 = 1 := by simp [hG, (hH t₀ ht₀).1]
  have hGH : ∀ s ∈ I, G s * H s t₀ = 1 := fun s hs => Ring.inverse_mul_cancel _ (hu t₀ ht₀ s hs)
  have hHG : ∀ s ∈ I, H s t₀ * G s = 1 := fun s hs => Ring.mul_inverse_cancel _ (hu t₀ ht₀ s hs)
  obtain ⟨C', hC'⟩ := isCompact_Icc.exists_bound_of_continuousOn hGc
  set C := ‖(1 : A)‖ * Real.exp M
  have hC : ∀ t ∈ I, ∀ s ∈ I, ‖H s t‖ ≤ C := fun t ht => (hH t ht).norm_le fun s hs => hM s hs t ht
  have hC0 : 0 ≤ C := by positivity
  have hM'0 : 0 ≤ M' := (norm_nonneg _).trans (hM' t₀ ht₀ t₀ ht₀)
  have hlip : ∀ s ∈ I, ∀ t ∈ I, ‖a s t - a s t₀‖ ≤ M' * ‖t - t₀‖ := fun s hs t ht =>
    (convex_Icc 0 1).norm_image_sub_le_of_norm_hasDerivWithin_le (hda s hs) (hM' s hs) ht₀ ht
  -- Duhamel's formula
  have hD : ∀ t ∈ I, ∀ s ∈ I, ∫ r in (0 : ℝ)..s, H r t * (a r t - a r t₀) * G r
      = H s t * G s - 1 := fun t ht s hs => by
    have hd : ∀ r ∈ I, HasDerivWithinAt (fun r => H r t * G r)
        (H r t * (a r t - a r t₀) * G r) I r := fun r hr => by
      refine (((hH t ht).2 r hr).mul (hGd r hr)).congr_deriv ?_
      noncomm_ring
    have hc : ContinuousOn (fun r => H r t * (a r t - a r t₀) * G r) I :=
      ((hH t ht).continuousOn.mul ((ha t ht).sub (ha t₀ ht₀))).mul hGc
    rw [integral_eq_sub hd hc hs, show H 0 t = 1 from (hH t ht).1, hG0, one_mul]
  have hb : ∀ t ∈ I, ∀ r ∈ I, ‖H r t * (a r t - a r t₀) * G r‖ ≤ C * (M' * ‖t - t₀‖) * C' :=
    fun t ht r hr => (norm_mul_le _ _).trans (mul_le_mul ((norm_mul_le _ _).trans
      (mul_le_mul (hC t ht r hr) (hlip r hr t ht) (norm_nonneg _) hC0)) (hC' r hr) (norm_nonneg _)
      (by positivity))
  have hcont : ∀ s ∈ I, ContinuousWithinAt (H s) I t₀ := fun s hs => by
    have h1 : Tendsto (fun t => H s t * G s - 1) (𝓝[I] t₀) (𝓝 0) := by
      refine squeeze_zero_norm' (a := fun t => C * (M' * ‖t - t₀‖) * C' * |s - 0|) ?_ ?_
      · filter_upwards [self_mem_nhdsWithin] with t ht
        rw [← hD t ht s hs]
        refine intervalIntegral.norm_integral_le_of_norm_le_const fun r hr => ?_
        rw [uIoc_of_le hs.1] at hr
        exact hb t ht r ⟨hr.1.le, hr.2.trans hs.2⟩
      · have : Continuous fun t => C * (M' * ‖t - t₀‖) * C' * |s - 0| := by fun_prop
        simpa using (this.tendsto t₀).mono_left nhdsWithin_le_nhds
    have h2 := (h1.add_const 1).mul_const (H s t₀)
    simp only [sub_add_cancel, zero_add, one_mul, mul_assoc, hGH s hs, mul_one] at h2
    exact h2
  refine ⟨hcont, ?_⟩
  have one : (1 : ℝ) ∈ I := ⟨zero_le_one, le_rfl⟩
  have key : HasDerivWithinAt (fun t => H 1 t * G 1)
      (∫ s in (0 : ℝ)..1, H s t₀ * a' s t₀ * G s) I t₀ := by
    rw [hasDerivWithinAt_iff_tendsto_slope]
    have heq : ∀ t ∈ I \ {t₀}, ∫ s in (0 : ℝ)..1, H s t * slope (a s) t₀ t * G s
        = slope (fun t => H 1 t * G 1) t₀ t := fun t ht => by
      rw [slope_def_module, hHG 1 one, ← hD t ht.1 1 one, ← intervalIntegral.integral_smul]
      refine intervalIntegral.integral_congr fun r _ => ?_
      simp only [slope_def_module, mul_smul_comm, smul_mul_assoc]
    refine Tendsto.congr' (eventually_of_mem self_mem_nhdsWithin heq) ?_
    refine intervalIntegral.tendsto_integral_filter_of_dominated_convergence
      (fun _ => C * M' * C') ?_ ?_ intervalIntegrable_const ?_
    · filter_upwards [self_mem_nhdsWithin] with t ht
      refine ContinuousOn.aestronglyMeasurable ?_ measurableSet_uIoc
      rw [uIoc_of_le zero_le_one]
      refine ContinuousOn.mono ?_ Ioc_subset_Icc_self
      refine ((hH t ht.1).continuousOn.mul ?_).mul hGc
      simp only [slope_def_module]
      exact ((ha t ht.1).sub (ha t₀ ht₀)).const_smul _
    · filter_upwards [self_mem_nhdsWithin] with t ht
      refine ae_of_all _ fun r hr => ?_
      rw [uIoc_of_le zero_le_one] at hr
      have hr' : r ∈ I := Ioc_subset_Icc_self hr
      have hs : ‖slope (a r) t₀ t‖ ≤ M' := by
        rw [slope_def_module, norm_smul, norm_inv]
        have : 0 < ‖t - t₀‖ := norm_pos_iff.2 (sub_ne_zero.2 ht.2)
        rw [inv_mul_le_iff₀ this, mul_comm]
        exact hlip r hr' t ht.1
      exact (norm_mul_le _ _).trans (mul_le_mul ((norm_mul_le _ _).trans
        (mul_le_mul (hC t ht.1 r hr') hs (norm_nonneg _) hC0)) (hC' r hr') (norm_nonneg _)
        (by positivity))
    · refine ae_of_all _ fun r hr => ?_
      rw [uIoc_of_le zero_le_one] at hr
      have hr' : r ∈ I := Ioc_subset_Icc_self hr
      exact (((hcont r hr').mono_left (nhdsWithin_mono _ diff_subset)).mul
        (hasDerivWithinAt_iff_tendsto_slope.1 (hda r hr' t₀ ht₀))).mul_const _
  have := key.mul_const (H 1 t₀)
  simpa only [mul_assoc, hGH 1 one, mul_one] using this

end SurfaceStokes
