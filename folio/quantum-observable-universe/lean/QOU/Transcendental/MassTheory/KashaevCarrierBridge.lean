/-
# The corpus's proved 4₁ asymptotic discharges `KashaevAsymptotic`: the value no-go is unconditional

`KashaevCarrierFacts.lean` proves every consequence of the leading asymptotic
`log K N = b N + (3/2) log N + c + o(1)` for an abstract family, and states the asymptotic as
the class `KashaevAsymptotic` (no instance there). The corpus already proves that asymptotic
for `⟨4₁⟩_N` itself: `QOU.Knot.FigureEightVolume.tendsto_log_kashaev_constant`
(`KashaevConstant.lean`, sorry-free), with `b = Vol(4₁)/2π` and `c = -(1/4) log 3`.

This file supplies the instance, so that

* `kashaev` (the corpus's `⟨4₁⟩_N`) has log reading of order `N`, difference reading `→ Vol/2π`,
  `ħ`-derivative reading carrying `Vol/ħ²`;
* `¬ KashaevValueCarrier kashaev`: **unconditionally**, the value reading cannot carry `Vol/ħ²`;
* `kashaevSum = kashaev`, so the exact values `5, 13` and the last-term identity `N²` of
  `KashaevCarrierFacts.lean` are facts about the same object.

No measured value enters. Nothing is wired.
-/
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant
import QOU.Transcendental.BraidKnotOctonion.Clausen
import QOU.Transcendental.MassTheory.KashaevCarrierFacts

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology QOU.Knot.FigureEightVolume

/-- The finite sum of `KashaevCarrierFacts` is the corpus's Kashaev invariant of `4₁`. -/
theorem kashaevSum_eq_kashaev (N : ℕ) : kashaevSum N = kashaev N := by
  rw [kashaev_eq_sum]
  rfl

theorem vol_4_1_div_pos : 0 < VOL_4_1 / (2 * Real.pi) := by
  have h := QOU.Knot.Cl_2_pi_div_three_pos
  unfold VOL_4_1
  have := Real.pi_pos
  positivity

/-- **Instance.** `⟨4₁⟩_N` satisfies the leading asymptotic with `b = Vol(4₁)/2π`
(from `tendsto_log_kashaev_constant`). -/
theorem kashaevAsymptotic_kashaev : KashaevAsymptotic kashaev (VOL_4_1 / (2 * Real.pi)) := by
  refine ⟨fun N hN => kashaev_pos N hN, -(Real.log 3 / 4),
    fun N => Real.log (kashaev N) - (N : ℝ) * VOL_4_1 / (2 * Real.pi)
      - 3 / 2 * Real.log N - (-(Real.log 3 / 4)), ?_, fun N _ => ?_⟩
  · simpa using tendsto_log_kashaev_constant.sub_const (-(Real.log 3 / 4))
  · ring

/-- **Unconditional no-go:** the value of `⟨4₁⟩_N` is not of order `N² = (2π/ħ)²`. -/
theorem not_kashaevValueCarrier_kashaev : ¬ KashaevValueCarrier kashaev :=
  (kashaevAsymptotic_kashaev).not_valueCarrier vol_4_1_div_pos

/-- **The ħ-derivative reading of the actual `⟨4₁⟩_N` carries `Vol/ħ²`**: after dividing by
`N² = (2π/ħ)²`, the difference quotient `-Δ_ħ log ⟨4₁⟩_N` tends to `Vol(4₁)/(2π)²`. -/
theorem tendsto_hbar_derivative_kashaev :
    Tendsto (fun N : ℕ =>
      (Real.log (kashaev (N + 1)) - Real.log (kashaev N)) * ((N : ℝ) * (N + 1) / (2 * Real.pi))
        / (N : ℝ) ^ 2) atTop (𝓝 (VOL_4_1 / (2 * Real.pi) / (2 * Real.pi))) :=
  (kashaevAsymptotic_kashaev).tendsto_hbar_derivative

end QOU.Transcendental.MassTheory.KashaevCarrier
