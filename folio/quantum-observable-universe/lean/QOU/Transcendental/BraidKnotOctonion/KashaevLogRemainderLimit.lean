/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevLogRemainderSecond

/-!
# `r_N ~ 11√3π²/(54N²)` for the 4₁ Kashaev invariant

With `r_N = (2π/N)·log⟨4₁⟩_N − Vol(4₁) − 3π·log N/N + π·log 3/(2N)`,

  `N²·r_N → 11√3π²/54`.

It follows from `abs_log_kashaev_remainder_second_le`, since `(log N)^{5/2}/√N ≤ 512/N^{1/8}`.

Archimedean step: T1 tendsto_kashaev_log_remainder
-/

namespace QOU.Knot.FigureEightVolume

open Real Filter Topology

theorem tendsto_kashaev_log_remainder :
    Tendsto (fun N : ℕ => (N : ℝ) ^ 2 * (2 * π / N * Real.log (kashaev N) - VOL_4_1
        - 3 * π * Real.log N / N + π * Real.log 3 / (2 * N)))
      atTop (𝓝 (11 * Real.sqrt 3 * π ^ 2 / 54)) := by
  have hr : Tendsto Real.sqrt atTop atTop := tendsto_atTop_atTop.2 fun b =>
    ⟨(max b 0) ^ 2, fun x hx => (le_max_left b 0).trans (Real.le_sqrt_of_sq_le hx)⟩
  have hsq : Tendsto (fun N : ℕ => Real.sqrt (Real.sqrt (Real.sqrt (N : ℝ)))) atTop atTop :=
    hr.comp (hr.comp (hr.comp tendsto_natCast_atTop_atTop))
  have h0 : Tendsto (fun N : ℕ => 2 * π * (4 * 10 ^ 6 * 512)
      * (Real.sqrt (Real.sqrt (Real.sqrt (N : ℝ))))⁻¹) atTop (𝓝 0) := by
    simpa using (tendsto_inv_atTop_zero.comp hsq).const_mul (2 * π * (4 * 10 ^ 6 * 512))
  rw [tendsto_iff_norm_sub_tendsto_zero]
  refine squeeze_zero' (Eventually.of_forall fun _ => norm_nonneg _) ?_ h0
  filter_upwards [eventually_ge_atTop (10 ^ 14)] with N hN
  have h := abs_log_kashaev_remainder_second_le hN
  obtain ⟨-, -, -, -, -, hL1, hL8, hs8, hs56⟩ := fourOneLogWindow_exists hN
  have hp0 := Real.pi_pos
  set s := Real.sqrt (Real.sqrt (Real.sqrt (N : ℝ))) with hs
  set L := Real.log (N : ℝ) with hL
  have hs0 : 0 < s := by linarith
  have hrn : Real.sqrt (N : ℝ) = s ^ 4 := by
    rw [← hs8, show s ^ 8 = (s ^ 4) ^ 2 by ring]; exact Real.sqrt_sq (by positivity)
  have hn0 : (0 : ℝ) < N := by rw [← hs8]; positivity
  have hsLL : Real.sqrt L ≤ L := by
    have := Real.sq_sqrt (show 0 ≤ L by linarith)
    have h1 : 1 ≤ Real.sqrt L := by rw [Real.one_le_sqrt]; exact hL1
    nlinarith
  have hM3 : L ^ 2 * Real.sqrt L ≤ 512 * s ^ 3 := by
    calc L ^ 2 * Real.sqrt L ≤ L ^ 2 * L := mul_le_mul_of_nonneg_left hsLL (by positivity)
      _ = L ^ 3 := by ring
      _ ≤ (8 * s) ^ 3 := pow_le_pow_left₀ (by linarith) hL8 3
      _ = 512 * s ^ 3 := by ring
  have hid : (N : ℝ) ^ 2 * (2 * π / N * Real.log (kashaev N) - VOL_4_1
        - 3 * π * L / N + π * Real.log 3 / (2 * N)) - 11 * Real.sqrt 3 * π ^ 2 / 54
      = (N : ℝ) ^ 2 * (2 * π / N * Real.log (kashaev N) - VOL_4_1
        - (3 * π * L / N - π * Real.log 3 / (2 * N)
            + 11 * Real.sqrt 3 * π ^ 2 / (54 * (N : ℝ) ^ 2))) := by
    field_simp; ring
  rw [hid, Real.norm_eq_abs, abs_mul, abs_of_pos (by positivity : 0 < (N : ℝ) ^ 2)]
  calc _ ≤ (N : ℝ) ^ 2 * (2 * π / N * (4 * 10 ^ 6 * (L ^ 2 * Real.sqrt L) / ((N : ℝ) * Real.sqrt N))) :=
        mul_le_mul_of_nonneg_left h (by positivity)
    _ ≤ (N : ℝ) ^ 2 * (2 * π / N * (4 * 10 ^ 6 * (512 * s ^ 3) / ((N : ℝ) * Real.sqrt N))) := by gcongr
    _ = 2 * π * (4 * 10 ^ 6 * 512) * s⁻¹ := by rw [hrn]; field_simp

end QOU.Knot.FigureEightVolume
