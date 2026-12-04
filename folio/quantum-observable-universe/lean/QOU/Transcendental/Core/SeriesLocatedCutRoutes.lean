import QOU.Transcendental.Core.InvSquareSeriesLocatedCut
import QOU.Transcendental.BraidsAndKnots.Cl3Zeta5PslqIndependence
import QOU.Transcendental.QCalculus.ComplexDilogarithm
import QOU.Transcendental.MassTheory.AlphaEmFormCConditionalContent

/-!
# More series as located cuts, by the inverse-square rate

Owner rulings 2026-11-27 and 2026-11-30 ("push coev"): a transcendental value
defined as a `tsum` is routed through the cut layer by an explicit rate. This
file applies `convergesTo_tsum_of_abs_le_inv_sq`
(`QOU/Transcendental/Core/InvSquareSeriesLocatedCut.lean`, rate `2/(n+1)`,
modulus `N > 2/ε`) to three more quantities, and adds its complex form
(`re_convergesTo_tsum_of_norm_le_inv_sq`, `im_…`):

* the cosine Clausen series `∑ cos((n+1)θ)/(n+1)³` (`clausenCos3 θ`), every `θ`;
* the complex dilogarithm `Li₂ z` (`cLiTwo z`) on the closed disc `‖z‖ ≤ 1`,
  real and imaginary parts;
* the two-loop series `δB₃(q) = ∑ (1 − q^{−2(n+1)})/(n+1)³` (`deltaB3 q`),
  for `q ≥ 1`.

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.SeriesLocatedCutRoutes

open QOU.Core.CutLimit QOU.Transcendental.InvSquareSeriesLocatedCut

/-! ### Complex series -/

section Complex

variable {f : ℕ → ℂ} (hf : ∀ k : ℕ, ‖f k‖ ≤ 1 / ((k : ℝ) + 1) ^ 2)
include hf

theorem summable_of_norm_le_inv_sq : Summable f := by
  refine Summable.of_norm (Summable.of_nonneg_of_le (fun _ => norm_nonneg _)
    (fun k => ?_) (hasSum_telescope_from 0).summable)
  rw [Nat.add_zero]
  exact (hf k).trans (inv_sq_le_telescope _ (by positivity))

/-- **The real part of a complex inverse-square series is a located cut**, by the
rate `2/(n+1)`. -/
theorem re_convergesTo_tsum_of_norm_le_inv_sq :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, f k).re) (∑' k, f k).re := by
  have h := convergesTo_tsum_of_abs_le_inv_sq (f := fun k => (f k).re)
    (fun k => (Complex.abs_re_le_norm _).trans (hf k))
  rw [← Complex.re_tsum (summable_of_norm_le_inv_sq hf)] at h
  simpa [Complex.re_sum] using h

/-- **The imaginary part of a complex inverse-square series is a located cut**, by
the rate `2/(n+1)`. -/
theorem im_convergesTo_tsum_of_norm_le_inv_sq :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, f k).im) (∑' k, f k).im := by
  have h := convergesTo_tsum_of_abs_le_inv_sq (f := fun k => (f k).im)
    (fun k => (Complex.abs_im_le_norm _).trans (hf k))
  rw [← Complex.im_tsum (summable_of_norm_le_inv_sq hf)] at h
  simpa [Complex.im_sum] using h

end Complex

/-! ### The cosine Clausen series `∑ cos((n+1)θ)/(n+1)³` -/

theorem abs_clausenCos3Term_le (θ : ℝ) (k : ℕ) :
    |Real.cos ((k + 1 : ℝ) * θ) / ((k : ℝ) + 1) ^ 3| ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  have hk1 : (1 : ℝ) ≤ (k : ℝ) + 1 := by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
  rw [abs_div, abs_of_pos (show (0 : ℝ) < ((k : ℝ) + 1) ^ 3 by positivity)]
  calc |Real.cos ((k + 1 : ℝ) * θ)| / ((k : ℝ) + 1) ^ 3
      ≤ 1 / ((k : ℝ) + 1) ^ 3 := by
        gcongr; exact Real.abs_cos_le_one _
    _ ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
        apply one_div_le_one_div_of_le (by positivity)
        exact pow_le_pow_right₀ hk1 (by norm_num)

/-- **`clausenCos3 θ` is a located cut, by the rate `2/(n+1)`, for every `θ`.** -/
theorem clausenCos3_convergesTo (θ : ℝ) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n, Real.cos ((k + 1 : ℝ) * θ) / ((k : ℝ) + 1) ^ 3)
      (QOU.BraidKnot.Cl3Zeta5PslqIndependence.clausenCos3 θ) :=
  convergesTo_tsum_of_abs_le_inv_sq (abs_clausenCos3Term_le θ)

/-! ### The complex dilogarithm on the closed disc -/

theorem norm_cLiTwoTerm_le {z : ℂ} (hz : ‖z‖ ≤ 1) (k : ℕ) :
    ‖z ^ (k + 1) / ((k : ℂ) + 1) ^ 2‖ ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  have hcast : ‖((k : ℂ) + 1) ^ 2‖ = ((k : ℝ) + 1) ^ 2 := by
    rw [norm_pow, show ((k : ℂ) + 1) = ((k + 1 : ℕ) : ℂ) by push_cast; ring,
      Complex.norm_natCast]
    push_cast; ring
  rw [norm_div, hcast, norm_pow]
  gcongr
  exact pow_le_one₀ (norm_nonneg z) hz

/-- **`Re Li₂ z` is a located cut on `‖z‖ ≤ 1`, by the rate `2/(n+1)`.** -/
theorem cLiTwo_re_convergesTo {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, z ^ (k + 1) / ((k : ℂ) + 1) ^ 2).re)
      (QOU.MathlibExt.cLiTwo z).re :=
  re_convergesTo_tsum_of_norm_le_inv_sq (norm_cLiTwoTerm_le hz)

/-- **`Im Li₂ z` is a located cut on `‖z‖ ≤ 1`, by the rate `2/(n+1)`.** -/
theorem cLiTwo_im_convergesTo {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ConvergesTo (fun n => (∑ k ∈ Finset.range n, z ^ (k + 1) / ((k : ℂ) + 1) ^ 2).im)
      (QOU.MathlibExt.cLiTwo z).im :=
  im_convergesTo_tsum_of_norm_le_inv_sq (norm_cLiTwoTerm_le hz)

/-! ### The two-loop series `δB₃(q)` for `q ≥ 1` -/

theorem abs_deltaB3Term_le {q : ℝ} (hq : 1 ≤ q) (k : ℕ) :
    |(1 - (q ^ 2)⁻¹ ^ (k + 1)) / ((k + 1 : ℕ) : ℝ) ^ 3| ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
  rw [abs_of_nonneg
    (QOU.Archimedean.AlphaEmFormCConditionalContent.deltaB3_term_nonneg hq k)]
  have hk1 : (1 : ℝ) ≤ (k : ℝ) + 1 := by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)]
  have h0 : 0 ≤ (q ^ 2)⁻¹ ^ (k + 1) := by positivity
  push_cast
  calc (1 - (q ^ 2)⁻¹ ^ (k + 1)) / ((k : ℝ) + 1) ^ 3
      ≤ 1 / ((k : ℝ) + 1) ^ 3 := by gcongr; linarith
    _ ≤ 1 / ((k : ℝ) + 1) ^ 2 := by
        apply one_div_le_one_div_of_le (by positivity)
        exact pow_le_pow_right₀ hk1 (by norm_num)

/-- **`δB₃(q)` is a located cut for `q ≥ 1`, by the rate `2/(n+1)`.** -/
theorem deltaB3_convergesTo {q : ℝ} (hq : 1 ≤ q) :
    ConvergesTo (fun n => ∑ k ∈ Finset.range n,
        (1 - (q ^ 2)⁻¹ ^ (k + 1)) / ((k + 1 : ℕ) : ℝ) ^ 3)
      (QOU.Archimedean.AlphaEmFormCConditionalContent.deltaB3 q) :=
  convergesTo_tsum_of_abs_le_inv_sq (abs_deltaB3Term_le hq)

end QOU.Transcendental.SeriesLocatedCutRoutes
