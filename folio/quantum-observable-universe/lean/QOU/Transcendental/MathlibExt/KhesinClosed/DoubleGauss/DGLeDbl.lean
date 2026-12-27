import QOU.Transcendental.MathlibExt.KhesinClosed.DoubleGauss.AbsGaussPieceLe

/-!
# The absolute Gauss integral over the parts of two curves in a chart: `dG_le_dbl`

One step towards `dG_geodesics`; see `DoubleGauss.lean`.

Archimedean step: T1 Tonelli's theorem for two curves
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set ENNReal
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

section

variable {M : Type*} [MetricSpace M] {k : OpenPartialHomeomorph M R3} {R : ℝ}

/-- **The bound by the kernel.** -/
theorem dG_le_dbl {a e : ℝ → M} {A E : ℝ}
    (hA : ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → a s ∈ k.source → nrm (k (a s)) ≤ R →
      nrm (deriv (fun t => k (a t)) s) ≤ A)
    (hE : ∀ᵐ s : ℝ, s ∈ Icc (0 : ℝ) 1 → e s ∈ k.source → nrm (k (e s)) ≤ R →
      nrm (deriv (fun t => k (e t)) s) ≤ E) :
    dG k R a e ≤ ENNReal.ofReal (6 * (A * E)) * dbl k R a e := by
  rw [dbl, ← lintegral_const_mul' _ _ ofReal_ne_top]
  refine lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
  filter_upwards [hA] with s h1 hs
  rw [lineL, ← lintegral_const_mul' _ _ ofReal_ne_top]
  refine lintegral_mono_ae ((ae_restrict_iff' measurableSet_Icc).2 ?_)
  filter_upwards [hE] with t h2 ht
  by_cases hx : a s ∈ chartBall k R
  · by_cases hy : e t ∈ chartBall k R
    · have hx' : a s ∈ k.source ∧ nrm (k (a s)) ≤ R :=
        ⟨hx.1, le_of_lt (show nrm (k (a s)) < R from hx.2)⟩
      have hy' : e t ∈ k.source ∧ nrm (k (e t)) ≤ R :=
        ⟨hy.1, le_of_lt (show nrm (k (e t)) < R from hy.2)⟩
      have h3 := h1 hs hx'.1 hx'.2
      have h4 := h2 ht hy'.1 hy'.2
      have hA0 : 0 ≤ A := (nrm_nonneg _).trans h3
      have hE0 : 0 ≤ E := (nrm_nonneg _).trans h4
      rw [gD_of_mem hx hy, kap_of_mem hx' hy', Real.enorm_eq_ofReal_abs,
        ← ENNReal.ofReal_mul (by positivity)]
      refine ENNReal.ofReal_le_ofReal ((abs_gauss_le _ _ _ _).trans ?_)
      have h5 := mul_le_mul ((norm_le_nrm _).trans h3) ((norm_le_nrm _).trans h4)
        (norm_nonneg _) hA0
      have h6 := mul_le_mul_of_nonneg_left h5 (mul_nonneg (by norm_num : (0 : ℝ) ≤ 6)
        (ker_nonneg (k (a s) - k (e t))))
      linarith
    · rw [gD_right hy]; exact zero_le _
  · rw [gD_left hx]; exact zero_le _

end

end

end MathlibExt.KhesinClosed
