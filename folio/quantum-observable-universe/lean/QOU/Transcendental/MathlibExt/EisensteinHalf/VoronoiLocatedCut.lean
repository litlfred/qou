import QOU.Transcendental.MathlibExt.EisensteinHalf.Tau
import QOU.Transcendental.Core.InvSquareRateLocatedCut.ConvergesToTsumOfAbsLeInvSq

/-!
# The double series is a pair of located cuts

If the terms `τ(cm + ij)` are at most `D / (m + j)³`, the terms on the diagonal `m + j = n + 1` add
up to at most `D / (n + 1)²`. So the sums over the diagonals converge with an explicit rate.

Archimedean step: T2 convergesTo_dbl
-/

set_option autoImplicit false

open Complex QOU.Core.CutLimit QOU.Transcendental.InvSquareRateLocatedCut

namespace MathlibExt.EisensteinHalf

/-- **`dbl` is a pair of located cuts**, after division by a constant `D > 0` which bounds the
terms, with the inverse-square rate. -/
theorem convergesTo_dbl {c : ℂ} (hc : c ∈ cutImag) {D : ℝ} (hD : 0 < D)
    (h : ∀ q : ℕ × ℕ, ‖tau (c * (q.1 + 1) + I * q.2)‖ ≤ D * (1 / ((q.1 : ℝ) + 1 + q.2) ^ 3)) :
    ConvergesTo (fun N => ∑ n ∈ Finset.range N,
      ((∑ q ∈ Finset.antidiagonal n, tau (c * (q.1 + 1) + I * q.2)) / D).re) (dbl c / D).re ∧
    ConvergesTo (fun N => ∑ n ∈ Finset.range N,
      ((∑ q ∈ Finset.antidiagonal n, tau (c * (q.1 + 1) + I * q.2)) / D).im) (dbl c / D).im := by
  have hle : ∀ n : ℕ, ‖(∑ q ∈ Finset.antidiagonal n, tau (c * (q.1 + 1) + I * q.2)) / D‖ ≤
      1 / ((n : ℝ) + 1) ^ 2 := fun n => by
    rw [norm_div, Complex.norm_real, Real.norm_of_nonneg hD.le, div_le_iff₀ hD]
    refine (norm_sum_le_of_le _ (n := fun _ => D * (1 / ((n : ℝ) + 1) ^ 3)) fun q hq => ?_).trans
      (le_of_eq ?_)
    · have h1 : (q.1 : ℝ) + 1 + q.2 = n + 1 := by
        rw [← Finset.mem_antidiagonal.1 hq]; push_cast; ring
      have h2 := h q
      rwa [h1] at h2
    · rw [Finset.sum_const, Finset.Nat.card_antidiagonal, nsmul_eq_mul]
      push_cast; field_simp
  have hs := ((Finset.HasAntidiagonal.sigmaAntidiagonalEquivProd (A := ℕ)).hasSum_iff.2 (summable_term hc).hasSum).sigma
    fun n => (Finset.hasSum (Finset.antidiagonal n) fun q : ℕ × ℕ => tau (c * (q.1 + 1) + I * q.2))
  have hk := hs.div_const (D : ℂ)
  have e : dbl c / D =
      ∑' n : ℕ, (∑ q ∈ Finset.antidiagonal n, tau (c * (q.1 + 1) + I * q.2)) / D :=
    hk.tsum_eq.symm
  rw [e, re_tsum hk.summable, im_tsum hk.summable]
  exact ⟨convergesTo_tsum_of_abs_le_inv_sq fun n => (abs_re_le_norm _).trans (hle n),
    convergesTo_tsum_of_abs_le_inv_sq fun n => (abs_im_le_norm _).trans (hle n)⟩

end MathlibExt.EisensteinHalf
