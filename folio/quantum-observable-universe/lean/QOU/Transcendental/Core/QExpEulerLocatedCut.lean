import QOU.Transcendental.Core.RatioMajorantLocatedCut
import QOU.Transcendental.Nuclear.QHankelOrthogonalityAndInversionReal

/-!
# Euler's `q`-exponential `E_Q(w)` and the Hahn–Exton function `Φ(b, z; Q)` as located cuts

Owner rulings 2026-11-30 ("push coev": locatedness from an explicit rate) and
2026-12-04 (per-theorem strangler: one archimedean statement per module).
For `0 < Q < 1` the terms of `qExpEuler Q w` are bounded by the majorant
`Q^{i(i−1)/2}·c^i` with `c = |w|/(1−Q)` (`norm_qExpEulerTerm_le`), whose ratio is
`Q^i·c`. Once `Q^{K₀}·(c+1) < 1/2` the majorant halves, so the halving-majorant rate
(`convergesTo_tsum_of_halving_majorant`) gives the located cut. The Hahn–Exton terms are bounded by `M_b` times the same
majorant in `|z|` (`norm_qExpEuler_le_majorant`), so `Φ(b, z; Q)` follows the same way.

Archimedean step: T2 qExpEuler_convergesTo

No `[Coev E]`, no `axiom`, no empirical value.
-/

namespace QOU.Transcendental.QExpEulerLocatedCut

open QOU.Core.CutLimit QOU.Transcendental.RatioMajorantLocatedCut
open QOU.Transcendental.Nuclear.QHankelReal

/-- **`E_Q(w)` and the Hahn–Exton function `Φ(b, z; Q)` are located cuts for
`0 < Q < 1`, with a geometric rate.** -/
theorem qExpEuler_convergesTo {Q : ℝ} (hQ0 : 0 < Q) (hQ1 : Q < 1) :
    (∀ w : ℝ, ConvergesTo (fun n => ∑ i ∈ Finset.range n, qExpEulerTerm Q w i)
      (qExpEuler Q w)) ∧
    ∀ b z : ℝ, ConvergesTo (fun n => ∑ j ∈ Finset.range n,
        (-1 : ℝ) ^ j * Q ^ (j * (j - 1) / 2) * qExpEuler Q (b * Q ^ j) * z ^ j / qPoch Q Q j)
      (hahnExtonPhi Q b z) := by
  have h1Q : 0 < 1 - Q := sub_pos.mpr hQ1
  -- the majorant `Q^{i(i-1)/2} (B/(1-Q))^i` halves from some index on
  have halving : ∀ B : ℝ, 0 ≤ B → ∃ K₀ : ℕ, ∀ i, K₀ ≤ i →
      eulerMajorant Q B (i + 1) ≤ eulerMajorant Q B i / 2 := by
    intro B hB
    set c : ℝ := B / (1 - Q) with hc
    have hc0 : 0 ≤ c := by positivity
    obtain ⟨K₀, hK₀⟩ := exists_pow_lt_of_lt_one
      (show (0 : ℝ) < 1 / (2 * (c + 1)) by positivity) hQ1
    refine ⟨K₀, fun i hi => ?_⟩
    have hstep : eulerMajorant Q B (i + 1) = (Q ^ i * c) * eulerMajorant Q B i := by
      unfold eulerMajorant
      simp only [Ring.inverse_eq_inv', ← div_eq_mul_inv]
      simp only [Nat.add_sub_cancel, tri_succ_eq, pow_add, pow_succ]
      ring
    have hm0 := eulerMajorant_nonneg hQ0 hQ1 hB i
    have hQi : Q ^ i ≤ Q ^ K₀ := pow_le_pow_of_le_one hQ0.le hQ1.le hi
    have hhalf : Q ^ i * c ≤ 1 / 2 := by
      have h2 : Q ^ K₀ * (2 * (c + 1)) < 1 := by
        rwa [lt_div_iff₀ (by positivity)] at hK₀
      nlinarith [pow_nonneg hQ0.le i, pow_nonneg hQ0.le K₀]
    rw [hstep]
    nlinarith
  refine ⟨fun w => ?_, fun b z => ?_⟩
  · obtain ⟨K₀, hK⟩ := halving |w| (abs_nonneg w)
    refine convergesTo_tsum_of_halving_majorant (K₀ := K₀) (g := eulerMajorant Q |w|)
      (fun i => ?_) hK
    rw [← Real.norm_eq_abs]
    exact ((Real.norm_eq_abs _).trans_le (norm_qExpEulerTerm_le hQ0 hQ1 (isUnit_iff_ne_zero.mpr (sub_pos.mpr hQ1).ne') (abs_nonneg w) le_rfl i))
  · set M := ∑' i : ℕ, eulerMajorant Q |b| i
    have hM : 0 ≤ M := tsum_nonneg (eulerMajorant_nonneg hQ0 hQ1 (abs_nonneg b))
    obtain ⟨K₀, hK⟩ := halving |z| (abs_nonneg z)
    refine convergesTo_tsum_of_halving_majorant (K₀ := K₀)
      (g := fun j => M * eulerMajorant Q |z| j) (fun j => ?_) (fun j hj => ?_)
    · have hbj : |b * Q ^ j| ≤ |b| := by
        rw [abs_mul, abs_of_pos (pow_pos hQ0 j)]
        exact mul_le_of_le_one_right (abs_nonneg b) (pow_le_one₀ hQ0.le hQ1.le)
      have hEj := norm_qExpEuler_le_majorant hQ0 hQ1 (abs_nonneg b) hbj
      have hfac : (-1 : ℝ) ^ j * Q ^ (j * (j - 1) / 2) * qExpEuler Q (b * Q ^ j) * z ^ j /
          qPoch Q Q j = qExpEuler Q (b * Q ^ j) * qExpEulerTerm Q z j := by
        unfold qExpEulerTerm; simp only [Ring.inverse_eq_inv']; ring
      rw [hfac, ← Real.norm_eq_abs, norm_mul]
      exact mul_le_mul hEj (((Real.norm_eq_abs _).trans_le (norm_qExpEulerTerm_le hQ0 hQ1 (isUnit_iff_ne_zero.mpr (sub_pos.mpr hQ1).ne') (abs_nonneg z) le_rfl j)))
        (norm_nonneg _) hM
    · have := hK j hj
      try simp only
      rw [mul_div_assoc]
      exact mul_le_mul_of_nonneg_left this hM

end QOU.Transcendental.QExpEulerLocatedCut
