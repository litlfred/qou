import QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand.LeLogBorTermPeakSub

/-!
# `BorromeanSharpBand`, step 20 of 26: `sum_exp_neg_mul_mul_pred_le`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanSharpBand` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BorromeanSharpBand.lean`.

Archimedean step: T3 sum_exp_neg_mul_mul_pred_le
-/

namespace QOU.Knot.FigureEightVolume
open Real QOU.Archimedean BlochWignerLobachevsky _root_.ClausenFunctionMathlibFiller

/-! ## Part 4 — the band for `⟨B⟩_N` -/

/-- `Σ_{m<n} e^{−a·m(m−1)} ≤ 2 + ½√(π/a)`. -/
theorem sum_exp_neg_mul_mul_pred_le {a : ℝ} (ha : 0 < a) (n : ℕ) :
    ∑ m ∈ Finset.range n, Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1)))
      ≤ 2 + Real.sqrt (π / a) / 2 := by
  have hmono : ∑ m ∈ Finset.range n, Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1)))
      ≤ ∑ m ∈ Finset.range (2 + n), Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) :=
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.range_mono (by omega))
      (fun _ _ _ => (Real.exp_pos _).le)
  rw [Finset.sum_range_add] at hmono
  have h2 : ∑ m ∈ Finset.range 2, Real.exp (-a * ((m : ℝ) * ((m : ℝ) - 1))) = 2 := by
    simp [Finset.sum_range_succ]; norm_num
  have hshift : ∑ x ∈ Finset.range n,
        Real.exp (-a * (((2 + x : ℕ) : ℝ) * (((2 + x : ℕ) : ℝ) - 1)))
      ≤ ∑ x ∈ Finset.range n, Real.exp (-a * ((x : ℝ) + 1) ^ 2) := by
    refine Finset.sum_le_sum fun x _ => Real.exp_le_exp.mpr ?_
    push_cast
    have hx : (0:ℝ) ≤ x := by positivity
    nlinarith
  have hG := MathlibExt.sum_exp_neg_mul_succ_sq_le ha n
  linarith

end QOU.Knot.FigureEightVolume
