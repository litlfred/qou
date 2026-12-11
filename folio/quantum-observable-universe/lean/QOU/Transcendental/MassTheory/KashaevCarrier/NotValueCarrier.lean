/-
# No-go for the value reading

Archimedean step: T3 `KashaevAsymptotic.not_valueCarrier`.
Part of the 4₁ Kashaev carrier thread (2026-12-06); see
`docs/audits/2026-12-06-kashaev-4_1-explained-and-proved.md`. No measured value enters.
-/
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import QOU.Transcendental.MassTheory.KashaevCarrier.Defs
import QOU.Transcendental.MassTheory.KashaevCarrier.LogDiv
import QOU.Transcendental.MassTheory.KashaevValueCarrier

namespace QOU.Transcendental.MassTheory.KashaevCarrier

open Filter Topology Finset

variable {K : ℕ → ℝ} {b : ℝ}

/-- **No-go for the value reading.** Under the leading asymptotic with `b > 0`, `K` grows
exponentially, so the value is not bounded by `C·N²` and cannot carry `Vol/ħ²`. -/
theorem KashaevAsymptotic.not_valueCarrier (h : KashaevAsymptotic K b) (hb : 0 < b) :
    ¬ KashaevValueCarrier K := by
  have hev : ∀ᶠ N : ℕ in atTop, b / 2 < Real.log (K N) / N :=
    h.tendsto_log_div.eventually (lt_mem_nhds (by linarith))
  obtain ⟨N₀, hN₀⟩ := eventually_atTop.mp (hev.and (eventually_ge_atTop 1))
  refine not_kashaevValueCarrier_of_expGrowth K (b / 2) (by linarith) N₀ fun N hN => ?_
  obtain ⟨h1, h2⟩ := hN₀ N hN
  have hNpos : (0 : ℝ) < N := by exact_mod_cast h2
  have hKpos := h.pos N h2
  have : b / 2 * N < Real.log (K N) := by
    have := (lt_div_iff₀ hNpos).mp h1
    linarith
  exact (Real.lt_log_iff_exp_lt hKpos).mp this |>.le

end QOU.Transcendental.MassTheory.KashaevCarrier
