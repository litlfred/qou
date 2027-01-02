import QOU.Transcendental.BraidKnotOctonion.KashaevConstant
import QOU.Transcendental.Observations.HbarSlope

/-!
# The slope in `ħ` for the figure-eight knot tends to its volume

Archimedean step: T2 tendsto_figureEight_slope

LaTeX label: `prop:hbar-slope-limit`
-/

set_option autoImplicit false

open Filter Topology Real

namespace QOU.Observations.HbarSlope

/-- **The figure-eight knot.** With the factor `N^(3/2)` stripped, the chord slope in `ħ = 2π/N` of the
logarithm of Kashaev's invariant, times `-ħ²`, tends to the volume. -/
theorem tendsto_figureEight_slope :
    Tendsto (fun N : ℕ => -(2 * π / N) ^ 2 * chordSlope (2 * π)
      (fun N => Real.log (QOU.Knot.FigureEightVolume.kashaev N) - 3 / 2 * Real.log N) N)
      atTop (𝓝 QOU.Knot.FigureEightVolume.VOL_4_1) :=
  tendsto_neg_sq_mul_chordSlope (by positivity)
    (QOU.Knot.FigureEightVolume.tendsto_log_kashaev_constant.congr fun N => by ring)

/-- **The first three values** of Kashaev's invariant of the figure-eight knot are `1, 5, 13`. -/
theorem kashaev_first_values : QOU.Knot.FigureEightVolume.kashaev 1 = 1 ∧
    QOU.Knot.FigureEightVolume.kashaev 2 = 5 ∧ QOU.Knot.FigureEightVolume.kashaev 3 = 13 := by
  have c1 : Real.cos (2 * π / 3) = -(1 / 2) := by
    rw [show 2 * π / 3 = π - π / 3 by ring, Real.cos_pi_sub, Real.cos_pi_div_three]
  have c2 : Real.cos (2 * π * 2 / 3) = -(1 / 2) := by
    rw [show 2 * π * 2 / 3 = π / 3 + π by ring, Real.cos_add_pi, Real.cos_pi_div_three]
  refine ⟨?_, ?_, ?_⟩ <;>
    simp [QOU.Knot.FigureEightVolume.kashaev_eq_sum, QOU.Knot.FigureEightVolume.kashaevProd,
      Finset.sum_range_succ, Finset.prod_Icc_succ_top, c1, c2] <;> norm_num

/-- **The slope in `ħ`.** The statement of `prop:hbar-slope-limit`: the limit for any sequence with
the log asymptotic, its instance at the figure-eight knot, and the failure of the exact law. -/
theorem hbar_slope_statement :
    let stripped : ℕ → ℝ := fun N =>
      Real.log (QOU.Knot.FigureEightVolume.kashaev N) - 3 / 2 * Real.log N
    (∀ (L : ℕ → ℝ) (V c : ℝ), Tendsto (fun N : ℕ => L N - N * V / (2 * π)) atTop (𝓝 c) →
      Tendsto (fun N : ℕ => -(2 * π / N) ^ 2 * chordSlope (2 * π) L N) atTop (𝓝 V)) ∧
    Tendsto (fun N : ℕ => -(2 * π / N) ^ 2 * chordSlope (2 * π) stripped N) atTop
      (𝓝 QOU.Knot.FigureEightVolume.VOL_4_1) ∧
    (QOU.Knot.FigureEightVolume.kashaev 1 = 1 ∧ QOU.Knot.FigureEightVolume.kashaev 2 = 5 ∧
      QOU.Knot.FigureEightVolume.kashaev 3 = 13) ∧
    ∀ (V : ℝ) (L : ℝ → ℝ), L (2 * π / 1) = stripped 1 →
      L (2 * π / 2) = stripped 2 →
      L (2 * π / 3) = stripped 3 →
      ¬ ∀ x ∈ Set.Icc (2 * π / 3) (2 * π), HasDerivAt L (-(V / x ^ 2)) x :=
  ⟨fun _ _ _ h => tendsto_neg_sq_mul_chordSlope (by positivity) h, tendsto_figureEight_slope,
    kashaev_first_values, fun V _ h1 h2 h3 => by
      obtain ⟨k1, k2, k3⟩ := kashaev_first_values
      simp only [k1, k2, k3] at h1 h2 h3
      exact no_exact_slope V (by exact_mod_cast h1) (by exact_mod_cast h2) (by exact_mod_cast h3)⟩

end QOU.Observations.HbarSlope
