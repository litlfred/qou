import QOU.Transcendental.MassTheory.McSpiritRolenModularResurgence.NoMaass.MaassWaveformHalfBounded

/-!
# There is no Maass waveform with `s = ½` on `SL₂(ℤ)`: `MaassWaveformHalf.improve`

A step of `NoMaass`.

Archimedean step: T2 MaassWaveformHalf.improve
-/

set_option autoImplicit false

namespace QOU.MassTheory.McSpiritRolenModularResurgence

open Complex Filter Topology Set MeasureTheory
open scoped Real

variable (U : MaassWaveformHalf)

/-- One step: a bound `M` improves to `2M/3`. -/
theorem MaassWaveformHalf.improve {M : ℝ} (hM : ∀ z ∈ upperHalf, ‖U.u z‖ ≤ M) :
    ∀ z ∈ upperHalf, ‖U.u z‖ ≤ 5 / 3 * M - M := by
  have hM0 : 0 ≤ M := (norm_nonneg _).trans (hM I (by simp [upperHalf]))
  have hg : HasSum (fun n : ℕ => (1 / 4 : ℝ) ^ n) (4 / 3) := by
    have := hasSum_geometric_of_lt_one (r := (1 / 4 : ℝ)) (by norm_num) (by norm_num)
    norm_num at this ⊢; exact this
  have hs : HasSum (fun n : ℤ => (1 / 4 : ℝ) ^ n.natAbs) (4 / 3 + 1 / 3) := by
    refine HasSum.of_nat_of_neg_add_one (f := fun n : ℤ => (1 / 4 : ℝ) ^ n.natAbs)
      (by simpa using hg) ?_
    have h1 : ∀ n : ℕ, (1 / 4 : ℝ) ^ (-((n : ℤ) + 1)).natAbs = 1 / 4 * (1 / 4) ^ n := fun n => by
      rw [Int.natAbs_neg, show ((n : ℤ) + 1).natAbs = n + 1 by omega, pow_succ']
    simp_rw [h1]
    have h2 := hg.mul_left (1 / 4)
    rwa [show (1 / 4 * (4 / 3) : ℝ) = 1 / 3 by norm_num] at h2
  have hs2 : HasSum (fun n : ℤ => if n = 0 then (0 : ℝ) else (1 / 4 : ℝ) ^ n.natAbs * M)
      (5 / 3 * M - M) := by
    have h1 := (hs.mul_right M).sub (hasSum_ite_eq (0 : ℤ) M)
    rw [show (4 / 3 + 1 / 3 : ℝ) = 5 / 3 by norm_num] at h1
    refine h1.congr_fun fun n => ?_
    by_cases hn : n = 0 <;> simp [hn]
  refine U.bound_of_high fun x y hy => ?_
  rw [← hs2.tsum_eq]
  refine U.norm_le_tsum hs2.summable (by linarith) (fun n hn => ?_) (by simp)
  rw [if_neg hn]
  have hn1 : (1 : ℝ) ≤ |(n : ℝ)| := by exact_mod_cast Int.one_le_abs hn
  have hn0 : 0 < |(n : ℝ)| := by linarith
  have hy0 : 1 / (4 * |(n : ℝ)|) ≤ y := by
    rw [div_le_iff₀ (by positivity)]; nlinarith
  refine (mul_le_mul_of_nonneg_left (whit_le hn (by positivity) hy0) (norm_nonneg _)).trans ?_
  rw [mul_left_comm]
  refine mul_le_mul ?_ (U.coeff_le hM hn (by positivity)) (mul_nonneg (norm_nonneg _)
    (mul_nonneg (Real.sqrt_nonneg _) (besselK0_pos (by positivity)).le)) (by positivity)
  have e1 : (y / (1 / (4 * |(n : ℝ)|)) - 1) / 2 - 2 * π * |(n : ℝ)| * (y - 1 / (4 * |(n : ℝ)|)) =
      -((π - 1) * (2 * (|(n : ℝ)| * y) - 1 / 2)) := by field_simp; ring
  have e2 : |(n : ℝ)| = (n.natAbs : ℝ) := by rw [Nat.cast_natAbs]; push_cast; rfl
  rw [e1]
  have h2 : (2 : ℝ) * |(n : ℝ)| ≤ (π - 1) * (2 * (|(n : ℝ)| * y) - 1 / 2) := by
    have h3 := Real.pi_gt_three
    have h4 : 3 / 4 * |(n : ℝ)| ≤ |(n : ℝ)| * y := by nlinarith
    nlinarith
  calc _ ≤ Real.exp (-(2 * |(n : ℝ)|)) := Real.exp_le_exp.2 (by linarith)
    _ = Real.exp (-2) ^ n.natAbs := by rw [← Real.exp_nat_mul, e2]; ring_nf
    _ ≤ _ := by
      refine pow_le_pow_left₀ (Real.exp_pos _).le ?_ _
      rw [Real.exp_neg, one_div]
      refine inv_anti₀ (by norm_num) ?_
      have := Real.add_one_le_exp 1
      calc (4 : ℝ) = 2 * 2 := by norm_num
        _ ≤ Real.exp 1 * Real.exp 1 := by nlinarith
        _ = _ := by rw [← Real.exp_add]; norm_num

end QOU.MassTheory.McSpiritRolenModularResurgence
