import QOU.Transcendental.MassTheory.DepthNPolylogLimit.TendstoQPolylog
import QOU.Transcendental.Core.InvSquareSeriesLocatedCut.ConvergesToTsumOfAbsLeInvSq

/-!
# The `q`-polylogarithm on the closed disc as a located cut

The rate is `2/(N+1)`, from `1/[k]_q ≤ 1/k` and weight at least two. The complex value is located through its real and imaginary parts.

Archimedean step: T2 qPolylog_convergesTo
-/

set_option autoImplicit false

namespace QOU.Transcendental.MassTheory.DepthNPolylogLimit

open SymQIntReciprocalBound QOU.Core.CutLimit
open QOU.Transcendental.InvSquareSeriesLocatedCut (convergesTo_tsum_of_abs_le_inv_sq)

/-- **Located cut.** For `q > 0`, `|z| ≤ 1` and weight `a + b ≥ 2` the partial sums of the real and of the imaginary part of the `q`-polylogarithm converge to them as
located cuts. -/
theorem qPolylog_convergesTo {a b : ℕ} (hab : 2 ≤ a + b) {q : ℝ} (hq : 0 < q) {z : ℂ} (hz : ‖z‖ ≤ 1) :
    ConvergesTo (fun N => ∑ k ∈ Finset.range N, (z ^ (k + 1) * (((((k : ℝ) + 1)⁻¹ ^ a * (symQInt q (k + 1))⁻¹ ^ b : ℝ)) : ℂ)).re) (qPolylog a b q z).re ∧
    ConvergesTo (fun N => ∑ k ∈ Finset.range N, (z ^ (k + 1) * (((((k : ℝ) + 1)⁻¹ ^ a * (symQInt q (k + 1))⁻¹ ^ b : ℝ)) : ℂ)).im) (qPolylog a b q z).im := by
  have hb : ∀ k : ℕ, ‖z ^ (k + 1) * (((((k : ℝ) + 1)⁻¹ ^ a * (symQInt q (k + 1))⁻¹ ^ b : ℝ)) : ℂ)‖ ≤ 1 / ((k : ℝ) + 1) ^ 2 := fun k => by
    obtain ⟨h0, h1, -⟩ := inv_symQInt_bound hq (n := k + 1) (by omega)
    push_cast at h1
    have hn : (0 : ℝ) < ((k : ℝ) + 1)⁻¹ := by positivity
    have hn1 : ((k : ℝ) + 1)⁻¹ ≤ 1 := inv_le_one_of_one_le₀ (by linarith [(Nat.cast_nonneg k : (0 : ℝ) ≤ k)])
    rw [norm_mul, norm_pow, Complex.norm_real, Real.norm_of_nonneg (by positivity)]
    calc _ ≤ 1 * (((k : ℝ) + 1)⁻¹ ^ a * ((k : ℝ) + 1)⁻¹ ^ b) := by
          have h2 := pow_le_pow_left₀ h0.le h1 b
          have h3 := pow_le_one₀ (n := k + 1) (norm_nonneg z) hz
          gcongr
      _ = ((k : ℝ) + 1)⁻¹ ^ (a + b) := by rw [one_mul, pow_add]
      _ ≤ ((k : ℝ) + 1)⁻¹ ^ 2 := pow_le_pow_of_le_one hn.le hn1 hab
      _ = _ := by rw [inv_pow, one_div]
  have hs : Summable fun k : ℕ => z ^ (k + 1) * (((((k : ℝ) + 1)⁻¹ ^ a * (symQInt q (k + 1))⁻¹ ^ b : ℝ)) : ℂ) := by
    refine Summable.of_norm_bounded (g := fun k : ℕ => 1 / (((k + 1 : ℕ) : ℝ)) ^ 2) ?_ fun k => ?_
    · exact (summable_nat_add_iff 1).2 (Real.summable_one_div_nat_pow.2 (by norm_num : 1 < 2))
    · exact (hb k).trans_eq (by push_cast; rfl)
  constructor
  · rw [qPolylog, Complex.re_tsum hs]
    exact convergesTo_tsum_of_abs_le_inv_sq fun k => (Complex.abs_re_le_norm _).trans (hb k)
  · rw [qPolylog, Complex.im_tsum hs]
    exact convergesTo_tsum_of_abs_le_inv_sq fun k => (Complex.abs_im_le_norm _).trans (hb k)

end QOU.Transcendental.MassTheory.DepthNPolylogLimit
