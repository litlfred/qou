import QOU.Transcendental.MathlibExt.KhesinClosed.Phase.PhaseFar

/-!
# The circle map of a closed curve in `ℝ³`

Off a closed curve `η` the number `exp (i · cpot N a η x / 2)` does not depend on the direction `N`.
It is the circle map `phase a η x` of `η`: half the solid angle of `η` seen from `x`. It is
continuous off `η`, also when `η` moves along a straight deformation (`continuousOn_phase`), and it
tends to `1` at infinity, uniformly along the deformation (`phase_far`).

Archimedean step: T2 phase_const angle of a closed curve
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set Real
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

local infixl:74 " ⨯₃ " => crossProduct

/-- The circle map of a constant curve is `1`. -/
lemma phase_const (a : ℝ) (ha : 0 ≤ a) {c x : E3} (hx : x ≠ c) : phase a (fun _ => c) x = 1 := by
  have h : ClosedCurve a (fun _ => c) :=
    ⟨ha, continuousOn_const, rfl, ∅, countable_empty, 0, fun t _ => by simp⟩
  obtain ⟨N, hN, hV⟩ := h.exists_dir' (x := x) fun _ _ => hx
  rw [phase_eq h hN hV, cpot]
  simp

end MathlibExt.KhesinClosed
