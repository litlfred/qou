import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Tilt
import Mathlib.MeasureTheory.Measure.Haar.NormedSpace
import Mathlib.MeasureTheory.Measure.Lebesgue.EqHaar
import QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol.SymbPos

/-! Part of `QOU.Transcendental.MathlibExt.LatticeGreen.Decay.Symbol`: `exists_pos_le`. -/

set_option autoImplicit false

open MeasureTheory Real Filter Topology

namespace LatticeWalk.Decay

variable {ι : Type*} [Fintype ι]

namespace Walk

variable (W : Walk ℝ ι)

omit [Fintype ι] in
/-- A continuous function that is positive on a compact set is bounded below by a constant. -/
theorem exists_pos_le {K : Set (ι → ℝ)} (hK : IsCompact K) {f : (ι → ℝ) → ℝ} (hf : Continuous f)
    (h : ∀ θ ∈ K, 0 < f θ) : ∃ c > 0, ∀ θ ∈ K, c ≤ f θ := by
  rcases K.eq_empty_or_nonempty with rfl | hn
  · exact ⟨1, one_pos, by simp⟩
  · obtain ⟨a, ha, hm⟩ := hK.exists_isMinOn hn hf.continuousOn
    exact ⟨f a, h a ha, fun θ hθ => hm hθ⟩

end Walk

end LatticeWalk.Decay
