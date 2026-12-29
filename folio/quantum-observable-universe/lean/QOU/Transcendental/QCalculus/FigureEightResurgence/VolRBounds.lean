import QOU.Transcendental.QCalculus.FigureEightResurgence.IntegralTwoThirds
import Mathlib.NumberTheory.ZetaValues

/-!
# Bounds of the volume

One step of the chain in `FigureEightResurgence.lean`.

The integrand is positive, and the Clausen series is at most `Σ 1/n² = π²/6`.

Archimedean step: T3 volR_bounds
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- `0 < V/(2π)` and `2V/π ≤ 3`. -/
theorem volR_bounds : 0 < volR ∧ 4 * volR ≤ 3 := by
  constructor
  · obtain ⟨i, v⟩ := integral_two_thirds
    have ps : ∀ s ∈ Ioi (0 : ℝ), 0 < (2 / 3 - Real.sinh (2 / 3 * s) / Real.sinh s) / s ^ 2 := by
      intro s hs
      have hs0 : 0 < s := hs
      refine div_pos (sub_pos.2 ?_) (by positivity)
      obtain ⟨r, hr⟩ : ∃ r, r = s / 3 := ⟨_, rfl⟩
      have r0 : 0 < r := by rw [hr]; positivity
      have S := Real.sinh_pos_iff.2 r0
      have c1 : 1 < Real.cosh r := Real.one_lt_cosh.2 r0.ne'
      rw [div_lt_iff₀ (Real.sinh_pos_iff.2 hs0), show 2 / 3 * s = 2 * r by rw [hr]; ring,
        show s = 3 * r by rw [hr]; ring, Real.sinh_two_mul, Real.sinh_three_mul]
      have cs := Real.cosh_sq r
      have : 3 * Real.cosh r < 4 * Real.sinh r ^ 2 + 3 := by nlinarith
      nlinarith
    rw [← v]
    refine (setIntegral_pos_iff_support_of_nonneg_ae ?_ i).2 ?_
    · exact (ae_restrict_iff' measurableSet_Ioi).2 (Eventually.of_forall fun s hs => (ps s hs).le)
    · have : Ioi (0 : ℝ) ⊆ Function.support fun s : ℝ => (2 / 3 - Real.sinh (2 / 3 * s) / Real.sinh s) / s ^ 2 :=
        fun s hs => (ps s hs).ne'
      rw [inter_eq_right.2 this, Real.volume_Ioi]; exact ENNReal.zero_lt_top
  · have h : Polylog.Clausen.clausenTwo (Real.pi / 3) ≤ Real.pi ^ 2 / 6 := by
      rw [Polylog.Clausen.clausenTwo]
      refine hasSum_le (fun n => ?_) (Polylog.Clausen.summable_clausenTwo _).hasSum hasSum_zeta_two
      gcongr
      exact Real.sin_le_one _
    have : volR ≤ Real.pi / 6 := by
      rw [volR, div_le_iff₀ Real.pi_pos]; linarith [h, show Real.pi / 6 * Real.pi = Real.pi ^ 2 / 6 by ring]
    linarith [Real.pi_lt_four]

end QOU.QCalculus.FigureEightResurgence
