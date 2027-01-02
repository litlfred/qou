import QOU.MassTheory.QProductZerosNotCusps
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

/-!
# For `q > 1` the partial products `Φ_n(x; q) = 1/(x; q)_n` tend to `0`

So their limit is not the volume of an ideal tetrahedron, nor any other nonzero number. The
algebraic part, on the zeros of `(x; q)_n`, is in `QOU.MassTheory.QProductZerosNotCusps`.
-/

namespace QOU.Transcendental.MassTheory.QProductZerosNotCusps

open QOU.Core.QPochhammerPoleCount QOU.MassTheory.QProductZerosNotCusps Filter Topology

/-- For `q > 1` and `x ≠ 0`, `1/(x; q)_n` tends to `0`, and to no other number `V`, such as the
volume of an ideal tetrahedron. -/
theorem tendsto_zero_and_not_volume {q x : ℝ} (hq : 1 < q) (hx : x ≠ 0) :
    Tendsto (fun n => (qDenom q x n)⁻¹) atTop (𝓝 0) ∧
      ∀ V : ℝ, V ≠ 0 → ¬ Tendsto (fun n => (qDenom q x n)⁻¹) atTop (𝓝 V) := by
  suffices h0 : Tendsto (fun n => (qDenom q x n)⁻¹) atTop (𝓝 0) from
    ⟨h0, fun V hV h => hV (tendsto_nhds_unique h h0)⟩
  have hpow : Tendsto (fun n : ℕ => |x| * q ^ n) atTop atTop :=
    (tendsto_pow_atTop_atTop_of_one_lt hq).const_mul_atTop (abs_pos.2 hx)
  obtain ⟨N, hN⟩ := eventually_atTop.1 (hpow.eventually_ge_atTop 3)
  have hfac : ∀ n, N ≤ n → |(1 - x * q ^ n)⁻¹| ≤ 1 / 2 := by
    intro n hn
    have h3 := hN n hn
    have ha : |x * q ^ n| = |x| * q ^ n := by
      rw [abs_mul, abs_of_pos (pow_pos (zero_lt_one.trans hq) n)]
    have h2 : 2 ≤ |1 - x * q ^ n| := by
      have := abs_sub_abs_le_abs_sub (x * q ^ n) 1
      rw [abs_sub_comm, abs_one] at this
      linarith [ha]
    rw [abs_inv, one_div]
    exact inv_anti₀ (by norm_num) h2
  have hb : ∀ m, |(qDenom q x (m + N))⁻¹| ≤ |(qDenom q x N)⁻¹| * (1 / 2) ^ m := by
    intro m
    induction m with
    | zero => simp
    | succ m ih =>
      rw [show m + 1 + N = m + N + 1 by ring, qDenom_succ, mul_inv, abs_mul, pow_succ, ← mul_assoc]
      exact mul_le_mul ih (hfac _ (by omega)) (abs_nonneg _) (by positivity)
  rw [← tendsto_add_atTop_iff_nat N]
  refine squeeze_zero_norm hb ?_
  simpa using (tendsto_pow_atTop_nhds_zero_of_lt_one (r := (1 / 2 : ℝ))
    (by norm_num) (by norm_num)).const_mul |(qDenom q x N)⁻¹|

end QOU.Transcendental.MassTheory.QProductZerosNotCusps
