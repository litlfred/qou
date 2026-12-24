import QOU.Observations.KnotConvolutionOperator
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Tactic

/-!
# `KnotConvolutionVolume`, step 1 of 2: `growth_comp`

Split from `QOU.Transcendental.MassTheory.KnotConvolutionVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KnotConvolutionVolume.lean`.

Archimedean step: T2 growth_comp
-/

namespace QOU.Transcendental.MassTheory.KnotConvolutionVolume

open Filter Topology Real

/-- The growth rate sequence `(2π/N) log aₙ`. -/
noncomputable def growth (a : ℕ → ℝ) (N : ℕ) : ℝ := 2 * π / N * Real.log (a N)

/-- **Volume is additive under composition.** -/
theorem growth_comp (a b : ℕ → ℝ) (ha : ∀ N, 0 < a N) (hb : ∀ N, 0 < b N) (V W : ℝ)
    (hV : Tendsto (growth a) atTop (𝓝 V)) (hW : Tendsto (growth b) atTop (𝓝 W)) :
    Tendsto (growth fun N => a N * b N) atTop (𝓝 (V + W)) := by
  have : (growth fun N => a N * b N) = fun N => growth a N + growth b N := by
    funext N
    simp only [growth]
    rw [Real.log_mul (ha N).ne' (hb N).ne']
    ring
  rw [this]
  exact hV.add hW

end QOU.Transcendental.MassTheory.KnotConvolutionVolume
