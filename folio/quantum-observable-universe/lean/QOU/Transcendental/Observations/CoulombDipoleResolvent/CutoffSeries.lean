import QOU.Transcendental.Observations.CoulombDipoleResolvent.BetheIntegrand
import QOU.Transcendental.Observations.CoulombDipoleResolvent.LevelSumContinuous
import QOU.Transcendental.Observations.BetheLogSeries.HasSumTail

/-!
# The Coulomb dipole resolvent: `integral_HH`

One archimedean statement of `QOU.Transcendental.Observations.CoulombDipoleResolvent`.

Archimedean step: T2 integral_HH
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.CoulombDipoleResolvent

open Real MeasureTheory intervalIntegral Set Filter Topology QOU.Observations.BetheLogSeries

/-- The integrand of the low-energy shift in the variable `y = p/κ`. -/
noncomputable def HH (p y : ℝ) : ℝ :=
  2 * p ^ 3 / y ^ 3 * (1 / (4 * p ^ 3) - ((p / y) ^ 2 - p ^ 2) * matS p (p / y))

/-- The integral over `[ε, 1]` is the sum of the integrals of the levels. -/
theorem integral_HH {p ε : ℝ} (hp : 0 < p) (hε : 0 < ε) (hε1 : ε < 1) :
    ∫ y in ε..1, HH p y = ∑' n : ℕ, ∫ y in ε..1, gq (n + 1) y := by
  rw [(hasSum_tail hε hε1.le).tsum_eq]
  have hne : ∀ᵐ x : ℝ, x ≠ 1 := by rw [MeasureTheory.ae_iff]; simp
  have g1 : ∀ y ∈ Ioo ε 1, gq 1 y = 16 / (1 + y) ^ 5 := by
    intro y hy
    have a : 0 < 1 + y := by linarith [hy.1]
    have b : 0 < 1 - y := by linarith [hy.2]
    have d : 1 - y ^ 2 ≠ 0 := by nlinarith
    unfold gq qq; push_cast; field_simp; ring
  have g2 : ∀ (n : ℕ), ∀ y ∈ Ioo ε 1, gq (n + 1 + 1) y = f1S n y := by
    intro n y hy
    have a : 0 < 1 + y := by linarith [hy.1]
    have b : 0 < 1 - y := by linarith [hy.2]
    have c : (n : ℝ) + 2 - y ≠ 0 := by
      have := (Nat.cast_nonneg n : (0:ℝ) ≤ n); linarith
    have c' : (n : ℝ) + 1 + 1 - y ≠ 0 := by convert c using 1; ring
    have d : 1 - y ^ 2 ≠ 0 := by nlinarith
    unfold gq f1S qq
    simp only [div_pow, ← pow_mul]
    push_cast; field_simp; ring
  have hI1 : IntervalIntegrable (gq 1) volume ε 1 := by
    have : IntervalIntegrable (fun y : ℝ => 16 / (1 + y) ^ 5) volume ε 1 := by
      refine ContinuousOn.intervalIntegrable fun y hy => ?_
      rw [uIcc_of_le hε1.le] at hy
      have : 0 < 1 + y := by linarith [hy.1]
      apply ContinuousAt.continuousWithinAt
      fun_prop (disch := exact (pow_pos this 5).ne')
    refine this.congr_ae ?_
    rw [EventuallyEq, ae_restrict_iff' measurableSet_uIoc]
    filter_upwards [hne] with x hx hxI
    rw [uIoc_of_le hε1.le] at hxI
    exact (g1 x ⟨hxI.1, lt_of_le_of_ne hxI.2 hx⟩).symm
  have hI2 : IntervalIntegrable (fun y => ∑' n, f1S n y) volume ε 1 := by
    refine ContinuousOn.intervalIntegrable ?_
    rw [uIcc_of_le hε1.le]; exact f1S_tsum_continuousOn hε
  rw [← intervalIntegral.integral_add hI1 hI2]
  refine intervalIntegral.integral_congr_ae ?_
  filter_upwards [hne] with x hx hxI
  rw [uIoc_of_le hε1.le] at hxI
  have hxo : x ∈ Ioo ε 1 := ⟨hxI.1, lt_of_le_of_ne hxI.2 hx⟩
  have h := integrand_eq hp (hε.trans hxo.1) hxo.2
  rw [HH, ← h.tsum_eq, h.summable.tsum_eq_zero_add]
  congr 1
  exact tsum_congr fun n => g2 n x hxo

end QOU.Observations.CoulombDipoleResolvent
