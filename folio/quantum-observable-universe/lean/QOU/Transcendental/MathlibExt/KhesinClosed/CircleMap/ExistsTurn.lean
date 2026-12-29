import QOU.Transcendental.MathlibExt.KhesinClosed.Phase
import Mathlib.Topology.OpenPartialHomeomorph.Basic
import Mathlib.Topology.OpenPartialHomeomorph.Composition
import Mathlib.Topology.OpenPartialHomeomorph.Constructions
import Mathlib.Topology.OpenPartialHomeomorph.Continuity
import Mathlib.Topology.OpenPartialHomeomorph.IsImage

/-!
# The circle map of a small loop in a space with a chart onto `ℝ³`: `exists_turn`

One step towards `windingNo_const`; see `CircleMap.lean`.

Archimedean step: T2 exists_turn
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

lemma exists_turn (f : ℝ → Circle) (s t : ℝ) :
    ∃ w, s ≤ t → ContinuousOn f (Icc s t) → IsVar f s t w := by
  by_cases h : s ≤ t ∧ ContinuousOn f (Icc s t)
  · obtain ⟨w, hw⟩ := exists_isVar h.1 h.2
    exact ⟨w, fun _ _ => hw⟩
  · exact ⟨0, fun h1 h2 => absurd ⟨h1, h2⟩ h⟩

end MathlibExt.KhesinClosed
