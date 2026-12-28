import QOU.Transcendental.QCalculus.ComplexDilogarithm.CLiTwoEqIntervalIntegral
import QOU.Transcendental.QCalculus.LiOneOne.DilogSlope
import Mathlib.Analysis.Normed.Group.Tannery
import Mathlib.Analysis.PSeries

/-!
# The series and the integral of the dilogarithm agree on the closed unit disc

Archimedean step: T1 cLiTwo_eq_cLiTwoExt_of_norm_le_one
-/

set_option autoImplicit false

namespace QOU.MathlibExt

open Filter Topology

/-- The series `∑ zⁿ / n²` is the integral form of the dilogarithm on the closed unit disc, except at `z = 1`. -/
theorem cLiTwo_eq_cLiTwoExt_of_norm_le_one {z : ℂ} (hz : ‖z‖ ≤ 1) (h1 : z ≠ 1) : cLiTwo z = cLiTwoExt z := by
  have hre : 0 < (1 - z).re := by
    rw [Complex.sub_re, Complex.one_re, sub_pos]
    refine lt_of_le_of_ne ((Complex.re_le_norm z).trans hz) fun h => h1 ?_
    have h2 : Complex.normSq z ≤ 1 := by rw [Complex.normSq_eq_norm_sq]; exact pow_le_one₀ (norm_nonneg z) hz
    rw [Complex.normSq_apply, h] at h2
    exact Complex.ext h (by rw [Complex.one_im]; nlinarith)
  have hr : Tendsto (fun r : ℝ => (r : ℂ) * z) (𝓝[<] 1) (𝓝 z) := by
    have h : Tendsto (fun r : ℝ => (r : ℂ) * z) (𝓝 1) (𝓝 (((1 : ℝ) : ℂ) * z)) := (Complex.continuous_ofReal.tendsto 1).mul_const z
    rw [Complex.ofReal_one, one_mul] at h
    exact h.mono_left nhdsWithin_le_nhds
  obtain ⟨d, hd⟩ := exists_hasDerivAt_cLiTwoExt (z := z) (Or.inl hre)
  have hE : Tendsto (fun r : ℝ => cLiTwoExt ((r : ℂ) * z)) (𝓝[<] 1) (𝓝 (cLiTwoExt z)) := hd.1.continuousAt.tendsto.comp hr
  have hsum : Summable fun k : ℕ => 1 / ((k : ℝ) + 1) ^ 2 := by
    have := (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 (by norm_num : 1 < 2))
    exact_mod_cast this
  have hev : ∀ᶠ r : ℝ in 𝓝[<] 1, 0 < r ∧ r < 1 := (Ioo_mem_nhdsLT (show (0 : ℝ) < 1 by norm_num))
  have hS : Tendsto (fun r : ℝ => cLiTwo ((r : ℂ) * z)) (𝓝[<] 1) (𝓝 (cLiTwo z)) := by
    refine tendsto_tsum_of_dominated_convergence hsum (fun k => (hr.pow (k + 1)).div_const _) ?_
    filter_upwards [hev] with r hr k
    have h2 : ‖(k : ℂ) + 1‖ = (k : ℝ) + 1 := by exact_mod_cast Complex.norm_natCast (k + 1)
    rw [norm_div, norm_pow, norm_pow, h2]
    refine div_le_div_of_nonneg_right (pow_le_one₀ (norm_nonneg _) ?_) (by positivity)
    rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hr.1.le]
    exact mul_le_one₀ hr.2.le (norm_nonneg z) hz
  refine tendsto_nhds_unique (hS.congr' ?_) hE
  filter_upwards [hev] with r hr
  refine cLiTwo_eq_intervalIntegral ?_
  rw [norm_mul, Complex.norm_real, Real.norm_of_nonneg hr.1.le]
  nlinarith [norm_nonneg z]

end QOU.MathlibExt
