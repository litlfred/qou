import Mathlib.Analysis.Convolution
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Calculus.BumpFunction.FiniteDimension
import Mathlib.Analysis.Distribution.FourierSchwartz

/-!
# A band-limited minorant of an interval

`exists_minorant` gives a smooth function `h` with compact support and `h(0) > 0`, whose Fourier transform is real,
bounded above, and at most zero outside an interval `(-D, D)`. It is `h = φ + φ'' / (4 π² D²)` for `φ = ρ ⋆ ρ` with `ρ`
an even bump: then `𝓕h(u) = (1 - u²/D²) (𝓕ρ(u))²`.
-/

set_option autoImplicit false

namespace Tauberian

open MeasureTheory Complex FourierTransform Convolution
open scoped ComplexConjugate

/-- The Fourier transform of a convolution on the line. -/
theorem fourier_conv {f g : ℝ → ℂ} (hf : Integrable f) (hg : Integrable g) (u : ℝ) :
    𝓕 (f ⋆[ContinuousLinearMap.mul ℂ ℂ] g) u = 𝓕 f u * 𝓕 g u := by
  have hi : ∀ {f : ℝ → ℂ}, Integrable f → Integrable fun v => cexp (↑(-2 * Real.pi * v * u) * I) • f v := fun h => by
    have := (Real.fourierIntegral_convergent_iff (V := ℝ) (μ := volume) (f := _) u).2 h
    refine this.congr (Filter.Eventually.of_forall fun v => ?_)
    show Real.fourierChar (-(inner ℝ v u)) • _ = _
    rw [Circle.smul_def, Real.fourierChar_apply]
    congr 3
    simp [mul_comm]; ring
  rw [Real.fourierIntegral_real_eq_integral_exp_smul, Real.fourierIntegral_real_eq_integral_exp_smul,
    Real.fourierIntegral_real_eq_integral_exp_smul]
  have h := integral_convolution (L := ContinuousLinearMap.mul ℂ ℂ) (hi hf) (hi hg)
  rw [ContinuousLinearMap.mul_apply'] at h
  rw [← h]
  refine integral_congr_ae (Filter.Eventually.of_forall fun v => ?_)
  show _ • (∫ t, f t * g (v - t)) = ∫ t, (cexp (↑(-2 * Real.pi * t * u) * I) • f t) *
    (cexp (↑(-2 * Real.pi * (v - t) * u) * I) • g (v - t))
  rw [smul_eq_mul, ← integral_const_mul]
  refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
  have h1 : cexp (↑(-2 * Real.pi * v * u) * I) =
      cexp (↑(-2 * Real.pi * t * u) * I) * cexp (↑(-2 * Real.pi * (v - t) * u) * I) := by
    rw [← Complex.exp_add]; congr 1; push_cast; ring
  show _ * (f t * g (v - t)) = _ • _ * _ • _
  rw [h1, smul_eq_mul, smul_eq_mul]; ring

/-- The Fourier transform of an even real function is real. -/
theorem fourier_even_real {r : ℝ → ℝ} (h : ∀ x, r (-x) = r x) (u : ℝ) :
    conj (𝓕 (fun x => (r x : ℂ)) u) = 𝓕 (fun x => (r x : ℂ)) u := by
  rw [Real.fourierIntegral_real_eq_integral_exp_smul, ← integral_conj, ← integral_neg_eq_self]
  refine integral_congr_ae (Filter.Eventually.of_forall fun v => ?_)
  show conj (cexp _ • (r (-v) : ℂ)) = _ • _
  rw [h, smul_eq_mul, smul_eq_mul, map_mul, conj_ofReal, ← Complex.exp_conj, map_mul, conj_I, conj_ofReal]
  congr 2; push_cast; ring

/-- **A minorant of an interval with a compactly supported transform.** -/
theorem exists_minorant : ∃ (h : ℝ → ℂ) (D K : ℝ), 0 < D ∧ 0 < K ∧ Continuous h ∧ HasCompactSupport h ∧
    0 < (h 0).re ∧ Integrable (𝓕 h) ∧ (∀ u, (𝓕 h u).re ≤ K) ∧ (∀ u, D ≤ |u| → (𝓕 h u).re ≤ 0) := by
  let ρ : ContDiffBump (0 : ℝ) := ⟨1, 2, one_pos, one_lt_two⟩
  let r : ℝ → ℂ := fun x => (ρ x : ℂ)
  have hrs : HasCompactSupport r := ρ.hasCompactSupport.comp_left (g := fun x : ℝ => (x : ℂ)) ofReal_zero
  have hrc : ContDiff ℝ (⊤ : ℕ∞) r := ofRealCLM.contDiff.comp ρ.contDiff
  have hri : Integrable r := hrc.continuous.integrable_of_hasCompactSupport hrs
  set φ : ℝ → ℂ := r ⋆[ContinuousLinearMap.mul ℝ ℂ] r with hφ
  have hφ' : φ = r ⋆[ContinuousLinearMap.mul ℂ ℂ] r := rfl
  have hφs : HasCompactSupport φ := hrs.convolution _ hrs
  have hφc : ContDiff ℝ (⊤ : ℕ∞) φ := hrs.contDiff_convolution_right _ hri.locallyIntegrable hrc
  have hd : ∀ n : ℕ, Continuous (iteratedDeriv n φ) ∧ HasCompactSupport (iteratedDeriv n φ) := fun n => by
    induction n with
    | zero => rw [iteratedDeriv_zero]; exact ⟨hφc.continuous, hφs⟩
    | succ n ih =>
      refine ⟨hφc.continuous_iteratedDeriv _ (by exact_mod_cast le_top), ?_⟩
      rw [iteratedDeriv_succ]; exact ih.2.deriv
  have hφ0 : 0 < (φ 0).re := by
    have h1 : φ 0 = ((∫ t, ρ t * ρ t : ℝ) : ℂ) := by
      refine Eq.trans ?_ (integral_ofReal (𝕜 := ℂ) (f := fun t => ρ t * ρ t))
      show ∫ t, r t * r (0 - t) = _
      refine integral_congr_ae (Filter.Eventually.of_forall fun t => ?_)
      show (ρ t : ℂ) * (ρ (0 - t) : ℂ) = _
      rw [zero_sub, ρ.neg]; exact (ofReal_mul _ _).symm
    rw [h1, ofReal_re]
    refine (ρ.continuous.mul ρ.continuous).integral_pos_of_hasCompactSupport_nonneg_nonzero
      (ρ.hasCompactSupport.mul_right) (fun t => mul_self_nonneg _) (x := 0) ?_
    show ρ 0 * ρ 0 ≠ 0
    rw [ρ.one_of_mem_closedBall (Metric.mem_closedBall_self ρ.rIn_pos.le)]; norm_num
  have hF : ∀ u, 𝓕 φ u = (((𝓕 r u).re ^ 2 : ℝ) : ℂ) := fun u => by
    rw [hφ', fourier_conv hri hri]
    have h1 : ((𝓕 r u).re : ℂ) = 𝓕 r u := conj_eq_iff_re.1 (fourier_even_real (fun x => ρ.neg x) u)
    rw [ofReal_pow, h1, sq]
  set M := |(iteratedDeriv 2 φ 0).re| with hM
  obtain ⟨κ, hκ, hκ1⟩ : ∃ κ : ℝ, 0 < κ ∧ κ * M < (φ 0).re := by
    refine ⟨(φ 0).re / (M + 1), by positivity, ?_⟩
    rw [div_mul_eq_mul_div, div_lt_iff₀ (by positivity)]
    nlinarith
  set h : ℝ → ℂ := φ + (κ : ℂ) • iteratedDeriv 2 φ with hh
  have hcont : ContDiff ℝ (⊤ : ℕ∞) h := by
    refine hφc.add (contDiff_const.smul ?_)
    rw [iteratedDeriv_eq_iterate]
    exact hφc.iterate_deriv 2
  have hsupp : HasCompactSupport h := hφs.add ((hd 2).2.smul_left (f := fun _ => (κ : ℂ)))
  have hFh : ∀ u, (𝓕 h u).re = (1 - κ * (2 * Real.pi * u) ^ 2) * (𝓕 r u).re ^ 2 := fun u => by
    have i1 := hφc.continuous.integrable_of_hasCompactSupport (μ := volume) hφs
    have i2 := (hd 2).1.integrable_of_hasCompactSupport (μ := volume) (hd 2).2
    have h2 : 𝓕 h u = 𝓕 φ u + (κ : ℂ) • 𝓕 (iteratedDeriv 2 φ) u := by
      have e1 := congrFun (VectorFourier.fourierIntegral_add (μ := volume) (e := Real.fourierChar) (L := innerₗ ℝ)
        Real.continuous_fourierChar continuous_inner i1 (i2.smul (κ : ℂ))) u
      have e2 := congrFun (VectorFourier.fourierIntegral_const_smul (μ := volume) (e := Real.fourierChar)
        (L := innerₗ ℝ) (iteratedDeriv 2 φ) (κ : ℂ)) u
      exact e1.trans (congrArg (𝓕 φ u + ·) e2)
    have h3 := congrFun (Real.fourierIntegral_iteratedDeriv (N := ⊤) (n := 2) hφc
      (fun n _ => (hd n).1.integrable_of_hasCompactSupport (hd n).2) le_top) u
    rw [h2, h3, hF, smul_eq_mul, smul_eq_mul]
    have h4 : (2 * Real.pi * I * u) ^ 2 = ((-(2 * Real.pi * u) ^ 2 : ℝ) : ℂ) := by
      push_cast; rw [mul_pow, mul_pow, I_sq]; ring
    rw [h4, ← ofReal_mul, ← ofReal_mul, ← ofReal_add, ofReal_re]; ring
  let S := hsupp.toSchwartzMap hcont
  have hS : (𝓕 h : ℝ → ℂ) = SchwartzMap.fourierTransformCLM ℂ S := (SchwartzMap.fourierTransformCLM_apply ℂ S).symm ▸ rfl
  have hsq : 0 < Real.sqrt κ := Real.sqrt_pos.2 hκ
  have hr : ∀ u, |(𝓕 r u).re| ≤ ∫ v, ‖r v‖ := fun u =>
    (abs_re_le_norm _).trans (VectorFourier.norm_fourierIntegral_le_integral_norm _ _ _ _ _)
  refine ⟨h, 1 / (2 * Real.pi * Real.sqrt κ), (∫ v, ‖r v‖) ^ 2 + 1, by positivity, by positivity, hcont.continuous,
    hsupp, ?_, ?_, fun u => ?_, fun u hu => ?_⟩
  · show 0 < (φ 0 + (κ : ℂ) * iteratedDeriv 2 φ 0).re
    rw [add_re, re_ofReal_mul]
    have := neg_abs_le (iteratedDeriv 2 φ 0).re
    nlinarith
  · rw [hS]; exact SchwartzMap.integrable _
  · rw [hFh]
    have h5 := sq_le_sq' (neg_le_of_abs_le (hr u)) (le_of_abs_le (hr u))
    nlinarith [mul_nonneg (mul_nonneg hκ.le (sq_nonneg (2 * Real.pi * u))) (sq_nonneg (𝓕 r u).re)]
  · rw [hFh]
    refine mul_nonpos_of_nonpos_of_nonneg ?_ (sq_nonneg _)
    rw [div_le_iff₀ (by positivity)] at hu
    have h6 : (|u| * (2 * Real.pi * Real.sqrt κ)) ^ 2 = κ * (2 * Real.pi * u) ^ 2 := by
      rw [mul_pow, mul_pow, sq_abs, Real.sq_sqrt hκ.le]; ring
    rw [← h6]
    nlinarith

end Tauberian
