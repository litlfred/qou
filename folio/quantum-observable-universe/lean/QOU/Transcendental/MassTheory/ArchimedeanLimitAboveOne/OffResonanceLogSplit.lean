import QOU.Core.QPochhammerResonanceSplit
import QOU.Transcendental.MassTheory.ArchimedeanLimitAboveOne

/-!
# The log partial product split at the resonance (beans `qou-rgmv`, `qou-lpl9`)

For `x > 1` and `0 < q < 1` the factors `1 - x qᵏ` are negative up to an index `K` and
positive after it. This file writes `log Φ_n(x; q)` exactly as a sum of terms whose
arguments lie below `1`. The algebra is in `QOU.Core.QPochhammerResonanceSplit`; here the
logarithm is taken, which only needs every factor to be non-zero.

-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
-/

namespace QOU.Archimedean
open _root_.QPochhammer
open QOU.QPochhammer.ResonanceSplit
open Finset

/-- **The exact split.** Let `x qᴷ > 1 > x q^(K+1) = z` and `w = (x qᴷ)⁻¹`. Then, for every
    `N`, `log Φ_{K+m+2}(x; q)` is
    `log Φ_m(z q) + log Φ_{K+N}(w q) - log Φ_{N+1}(1/x)` minus the logarithms of
    `1 - 1/x`, of the two factors next to the crossing and of the monomial `∏_{k≤K} x qᵏ`. -/
-- Ref: [leitner2026] conj:dilogarithm-archimedean-limit
theorem log_partialProductLocal_split {x q z w : ℝ} {K : ℕ} (hx : 1 < x) (hq0 : 0 < q)
    (hq1 : q < 1) (hz : z = x * q ^ (K + 1)) (hw : w = (x * q ^ K)⁻¹) (hK : 1 < x * q ^ K)
    (hz1 : z < 1) (m N : ℕ) :
    Real.log (partialProductLocal q x (K + 1 + (m + 1)))
      = Real.log (partialProductLocal q (z * q) m)
        + (Real.log (partialProductLocal q (w * q) (K + N))
            - (Real.log (partialProductLocal q x⁻¹ (N + 1)) + Real.log (1 - x⁻¹)))
        - Real.log (1 - z) - Real.log (1 - w)
        - ∑ k ∈ range (K + 1), (Real.log x - k * -Real.log q) := by
  have hx0 : 0 < x := by linarith
  have hP0 : 0 < x * q ^ K := by linarith
  have hw0 : 0 < w := hw ▸ inv_pos.2 hP0
  have hw1 : w < 1 := hw ▸ inv_lt_one_of_one_lt₀ hK
  have hz0 : 0 < z := hz ▸ mul_pos hx0 (pow_pos hq0 _)
  have hPw : x * q ^ K * w = 1 := by rw [hw]; exact mul_inv_cancel₀ hP0.ne'
  have hwx : w * q ^ (K + 1) = q * x⁻¹ := by
    have := (pow_pos hq0 K).ne'
    rw [hw, mul_inv, pow_succ]
    field_simp
  have pos : ∀ {y : ℝ}, 0 < y → y < 1 → ∀ n : ℕ, ∏ j ∈ range n, (1 - y * q ^ j) ≠ 0 := by
    intro y hy0 hy1 n
    refine prod_ne_zero_iff.2 fun j _ => ?_
    have := mul_le_mul_of_nonneg_left (pow_le_one₀ (n := j) hq0.le hq1.le) hy0.le
    exact (by linarith : 0 < 1 - y * q ^ j).ne'
  have pz := pos (mul_pos hz0 hq0) (mul_lt_one_of_nonneg_of_lt_one_left hz0.le hz1 hq1.le)
  have pw := pos (mul_pos hw0 hq0) (mul_lt_one_of_nonneg_of_lt_one_left hw0.le hw1 hq1.le)
  have px := pos (mul_pos hq0 (inv_pos.2 hx0))
    (mul_lt_one_of_nonneg_of_lt_one_left hq0.le hq1 (inv_lt_one_of_one_lt₀ hx).le)
  have hM : ∀ k ∈ range (K + 1), x * q ^ k ≠ 0 :=
    fun k _ => (mul_pos hx0 (pow_pos hq0 k)).ne'
  have hM' := prod_ne_zero_iff.2 hM
  have hs : ((-1 : ℝ)) ^ (K + 1) ≠ 0 := pow_ne_zero _ (by norm_num)
  have hs' : Real.log ((-1 : ℝ) ^ (K + 1)) = 0 := by
    rw [Real.log_pow, Real.log_neg_eq_log, Real.log_one, mul_zero]
  have hc := congrArg Real.log (lower_complete q w K N)
  rw [hwx, Real.log_mul (pos hw0 hw1 _) (px _), Real.log_mul (by linarith) (pw _)] at hc
  have hxi : (1 : ℝ) - x⁻¹ ≠ 0 := (sub_pos.2 (inv_lt_one_of_one_lt₀ hx)).ne'
  have hf := congrArg Real.log (first_factor x⁻¹ q N)
  rw [Real.log_mul hxi (px _)] at hf
  have hlin : Real.log (∏ k ∈ range (K + 1), x * q ^ k)
      = ∑ k ∈ range (K + 1), (Real.log x - k * -Real.log q) := by
    rw [Real.log_prod _ _ hM]
    refine sum_congr rfl fun k _ => ?_
    rw [Real.log_mul hx0.ne' (pow_pos hq0 k).ne', Real.log_pow]; ring
  simp only [partialProductLocal, Real.log_inv, denomPolyLocal_eq_prod]
  rw [upper_split, lower_split hPw, ← hz,
    Real.log_mul (mul_ne_zero (mul_ne_zero hs hM') (pos hw0 hw1 _))
      (mul_ne_zero (by linarith) (pz _)),
    Real.log_mul (mul_ne_zero hs hM') (pos hw0 hw1 _), Real.log_mul hs hM',
    Real.log_mul (by linarith) (pz _), hs', hlin]
  linarith

end QOU.Archimedean
