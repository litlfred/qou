import QOU.Transcendental.MathlibExt.MurakamiYokota.NoLimit.IsOpenLarge
import Mathlib.Data.Rat.Floor

/-!
# A parameter for which the limit does not exist: `exists_close`

A step of `NoLimit`.

Archimedean step: T3 exists_close
-/

set_option autoImplicit false

open Filter Topology
open QOU.BraidKnot.HabiroNewtonLadder (coloredJones41)

namespace MathlibExt.MurakamiYokota

theorem exists_close {x y : ℝ} (hx : 0 ≤ x) (hxy : x < y) (hy : y ≤ 1 / 2) (n : ℕ) :
    ∃ t ∈ Set.Ioo x y, ∃ N ≥ n, Close t N := by
  obtain ⟨r, h1, h2⟩ := exists_rat_btwn hxy
  refine ⟨r, ⟨h1, h2⟩, ?_⟩
  have hr0 : (0 : ℚ) < r := by exact_mod_cast hx.trans_lt h1
  have hr1 : r < 1 := by exact_mod_cast h2.trans_le (hy.trans (by norm_num : (1 : ℝ) / 2 ≤ 1))
  obtain ⟨p, hp⟩ : ∃ p : ℕ, r.num = p := ⟨r.num.toNat, (Int.toNat_of_nonneg
    (Rat.num_pos.2 hr0).le).symm⟩
  have hp0 : 0 < p := by have := Rat.num_pos.2 hr0; omega
  have hps : p < r.den := by
    have := Rat.num_lt_succ_floor_mul_den r
    rw [Int.floor_eq_zero_iff.2 ⟨hr0.le, hr1⟩, zero_add, one_mul] at this
    omega
  obtain ⟨k, hk⟩ := Nat.exists_eq_add_of_lt hps
  have hr : (r : ℝ) = p / (p + k + 1) := by
    rw [Rat.cast_def, hp, hk]; push_cast; ring
  refine ⟨(k + 1) * ((n + 1) * (p + 1)), ?_, p * ((n + 1) * (p + 1)), by positivity, ?_, ?_⟩
  · nlinarith [Nat.zero_le k, Nat.zero_le n, Nat.zero_le p, Nat.zero_le (k * (n * p)),
      Nat.zero_le (n * p), Nat.zero_le (k * n), Nat.zero_le (k * p)]
  · have h3 : (p : ℝ) / (p + k + 1) < 1 / 2 := by rw [← hr]; exact h2.trans_le hy
    rw [div_lt_iff₀ (by positivity)] at h3
    have h4 : p < k + 1 := by
      have : (p : ℝ) < k + 1 := by linarith
      exact_mod_cast this
    exact Nat.mul_lt_mul_of_pos_right h4 (by positivity)
  · have h0 : 2 * Real.pi * (r : ℝ) - 2 * Real.pi * (1 - r) * ((p * ((n + 1) * (p + 1)) : ℕ) : ℝ) /
        (((k + 1) * ((n + 1) * (p + 1)) : ℕ) : ℝ) = 0 := by
      rw [hr]; push_cast; field_simp; ring
    rw [h0, abs_zero]; positivity

end MathlibExt.MurakamiYokota
