import QOU.Transcendental.BraidKnotOctonion.KashaevConstant
import QOU.Transcendental.Observations.HbarSlope.ChordLimit
import QOU.Transcendental.Observations.HbarSlope.FirstValues
import QOU.Transcendental.Observations.HbarSlope.NoExactSlope

/-!
# The slope in `ħ` of Kashaev's sequence

The limit law for any sequence with the log asymptotic, its instance at the figure-eight knot, where
the limit is the volume, and the failure of the exact law there.

Archimedean step: T2 hbar_slope_statement

LaTeX label: `prop:hbar-slope-limit`
-/

set_option autoImplicit false

open Filter Topology Real

namespace QOU.Observations.HbarSlope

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
  ⟨fun _ _ _ h => tendsto_neg_sq_mul_chordSlope (by positivity) h,
    tendsto_neg_sq_mul_chordSlope (by positivity)
      (QOU.Knot.FigureEightVolume.tendsto_log_kashaev_constant.congr fun N => by ring),
    kashaev_first_values, fun V _ h1 h2 h3 => by
      obtain ⟨k1, k2, k3⟩ := kashaev_first_values
      simp only [k1, k2, k3] at h1 h2 h3
      exact no_exact_slope V (by exact_mod_cast h1) (by exact_mod_cast h2) (by exact_mod_cast h3)⟩

end QOU.Observations.HbarSlope
