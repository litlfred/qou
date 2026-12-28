import Mathlib.Analysis.SpecialFunctions.Gaussian.GaussianIntegral
import Mathlib.MeasureTheory.Integral.DominatedConvergence
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace

/-!
# Laplace's method for a complex phase, along the integers

The phase `φ` is complex valued on a real interval, with `φ x = a x² + o(x²)`, `Re a < 0`, and `Re φ x ≤ -κ x²`. The amplitudes `B N` and the ends of
the interval may depend on `N`. Then `√N ∫ e^{N φ x} B N x dx` tends to `A₀ √(π/(-a))`. The proof substitutes `x = y/√N` and uses dominated
convergence.

Archimedean step: T3 laplace_seq
-/

set_option autoImplicit false

namespace QOU.MathlibExt

open MeasureTheory Filter Topology Set

/-- **Laplace's method** with a complex phase and an amplitude that depends on `N`. -/
theorem laplace_seq {φ : ℝ → ℂ} {B : ℕ → ℝ → ℂ} {κ M l r l' r' : ℝ} {a A₀ : ℂ} (hl : l' < 0) (hr : 0 < r') (hκ : 0 < κ) (ha : a.re < 0)
    (h0 : φ 0 = 0) (q : Tendsto (fun h : ℝ => φ h / (h : ℂ) ^ 2) (𝓝[≠] 0) (𝓝 a)) (le : ∀ x ∈ Icc l r, (φ x).re ≤ -κ * x ^ 2)
    {s t : ℕ → ℝ} (hs : ∀ᶠ N in atTop, l ≤ s N ∧ s N ≤ l') (ht : ∀ᶠ N in atTop, r' ≤ t N ∧ t N ≤ r)
    (cB : ∀ᶠ N : ℕ in atTop, ContinuousOn (fun x : ℝ => Complex.exp (N * φ x) * B N x) (Icc l r))
    (bB : ∀ᶠ N : ℕ in atTop, ∀ x ∈ Icc l r, ‖B N x‖ ≤ M)
    (lB : ∀ y : ℝ, Tendsto (fun N : ℕ => B N (y / √N)) atTop (𝓝 A₀)) :
    Tendsto (fun N : ℕ => ((√N : ℝ) : ℂ) * ∫ x in s N..t N, Complex.exp (N * φ x) * B N x) atTop (𝓝 (A₀ * (Real.pi / -a) ^ (1 / 2 : ℂ))) := by
  have hr2 : Tendsto (fun N : ℕ => √(N : ℝ)) atTop atTop := tendsto_atTop.2 fun b => by
    filter_upwards [(tendsto_natCast_atTop_atTop (R := ℝ)).eventually_ge_atTop (b ^ 2)] with N hN using Real.le_sqrt_of_sq_le hN
  have hy : ∀ y : ℝ, Tendsto (fun N : ℕ => y / √N) atTop (𝓝 0) := fun y => tendsto_const_nhds.div_atTop hr2
  let G : ℕ → ℝ → ℂ := fun N => (Ioc (s N) (t N)).indicator fun x => Complex.exp (N * φ x) * B N x
  have hsub : ∀ N, l ≤ s N → t N ≤ r → Ioc (s N) (t N) ⊆ Icc l r := fun N h1 h2 x hx => ⟨h1.trans hx.1.le, hx.2.trans h2⟩
  have e : ∀ᶠ N : ℕ in atTop, ∫ y, G N (y / √N) = ((√N : ℝ) : ℂ) * ∫ x in s N..t N, Complex.exp (N * φ x) * B N x := by
    filter_upwards [hs, ht] with N h1 h2
    rw [Measure.integral_comp_div (G N) √N, abs_of_nonneg (Real.sqrt_nonneg _), integral_indicator measurableSet_Ioc,
      intervalIntegral.integral_of_le (by linarith [h1.2, h2.1]), Complex.real_smul]
  refine Tendsto.congr' e ?_
  have hg : A₀ * (Real.pi / -a) ^ (1 / 2 : ℂ) = ∫ y : ℝ, A₀ * Complex.exp (-(-a) * y ^ 2) := by
    rw [integral_const_mul, integral_gaussian_complex (by simpa using ha)]
  rw [hg]
  refine tendsto_integral_filter_of_dominated_convergence (fun y => M * Real.exp (-κ * y ^ 2)) ?_ ?_ ((integrable_exp_neg_mul_sq hκ).const_mul _)
    (Eventually.of_forall fun y => ?_)
  · filter_upwards [cB, hs, ht] with N hN a1 a2
    have h1 : AEStronglyMeasurable (G N) := (aestronglyMeasurable_indicator_iff measurableSet_Ioc).2
      ((hN.mono (hsub N a1.1 a2.2)).aestronglyMeasurable measurableSet_Ioc)
    rcases Nat.eq_zero_or_pos N with rfl | hN0
    · simp only [Nat.cast_zero, Real.sqrt_zero, div_zero]; exact aestronglyMeasurable_const
    · have hq : Measure.QuasiMeasurePreserving (fun y : ℝ => y / √N) volume volume := by
        have hc : (√(N : ℝ))⁻¹ ≠ 0 := inv_ne_zero (Real.sqrt_pos.2 (by exact_mod_cast hN0)).ne'
        have := (Homeomorph.mulRight₀ _ hc).measurable
        refine ⟨by fun_prop, ?_⟩
        simp only [div_eq_mul_inv]
        rw [Real.map_volume_mul_right hc]
        exact Measure.smul_absolutelyContinuous
      exact h1.comp_quasiMeasurePreserving hq
  · filter_upwards [bB, eventually_gt_atTop 0, hs, ht] with N hN hN0 a1 a2
    refine Eventually.of_forall fun y => ?_
    have hNr : (0 : ℝ) < N := by exact_mod_cast hN0
    by_cases hx : y / √N ∈ Ioc (s N) (t N)
    · have hx' := hsub N a1.1 a2.2 hx
      have hM : 0 ≤ M := (norm_nonneg _).trans (hN _ hx')
      simp only [G]
      rw [indicator_of_mem hx, norm_mul, Complex.norm_exp, mul_comm]
      refine mul_le_mul (hN _ hx') (Real.exp_le_exp.2 ?_) (Real.exp_pos _).le hM
      have := le _ hx'
      rw [div_pow, Real.sq_sqrt hNr.le] at this
      rw [← Complex.ofReal_natCast, Complex.re_ofReal_mul]
      calc (N : ℝ) * (φ (y / √N)).re ≤ N * (-κ * (y ^ 2 / N)) := by gcongr
        _ = _ := by field_simp
    · simp only [G]
      rw [indicator_of_notMem hx, norm_zero]
      have hM : 0 ≤ M := (norm_nonneg _).trans (hN 0 ⟨by linarith [a1.1, a1.2], by linarith [a2.1, a2.2]⟩)
      positivity
  · -- the pointwise limit
    have h1 : ∀ᶠ N : ℕ in atTop, y / √N ∈ Ioc (s N) (t N) := by
      filter_upwards [(hy y).eventually (Ioo_mem_nhds hl hr), hs, ht] with N hN a1 a2
      exact ⟨a1.2.trans_lt hN.1, hN.2.le.trans a2.1⟩
    have h2 : Tendsto (fun N : ℕ => (N : ℂ) * φ (y / √N)) atTop (𝓝 (a * y ^ 2)) := by
      rcases eq_or_ne y 0 with rfl | hy0
      · simp [h0]
      · have h3 : Tendsto (fun N : ℕ => y / √N) atTop (𝓝[≠] 0) := by
          refine tendsto_nhdsWithin_iff.2 ⟨hy y, ?_⟩
          filter_upwards [eventually_gt_atTop 0] with N hN
          exact div_ne_zero hy0 (Real.sqrt_pos.2 (by exact_mod_cast hN)).ne'
        refine ((q.comp h3).mul_const ((y : ℂ) ^ 2)).congr' ?_
        filter_upwards [eventually_gt_atTop 0] with N hN
        have hNr : (0 : ℝ) < N := by exact_mod_cast hN
        have h4 : (((y / √N : ℝ) : ℂ)) ^ 2 = y ^ 2 / N := by
          rw [← Complex.ofReal_pow, div_pow, Real.sq_sqrt hNr.le]; push_cast; rfl
        have h5 : (N : ℂ) ≠ 0 := by exact_mod_cast hNr.ne'
        have h6 : (y : ℂ) ≠ 0 := by exact_mod_cast hy0
        simp only [Function.comp]
        rw [h4]; field_simp
    have h3 := (h2.cexp.mul (lB y))
    rw [mul_comm, neg_neg]
    refine h3.congr' ?_
    filter_upwards [h1] with N hN
    simp only [G]
    rw [indicator_of_mem hN]

end QOU.MathlibExt
