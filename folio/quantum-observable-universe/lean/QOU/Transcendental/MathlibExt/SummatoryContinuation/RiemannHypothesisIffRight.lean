import QOU.Transcendental.MathlibExt.SummatoryContinuation.RiemannHypothesisOfRight

/-!
# The Riemann hypothesis on the right half-plane

Step of `QOU.Transcendental.MathlibExt.SummatoryContinuation`; bean qou-pddf.

Archimedean step: T2 riemannHypothesis_iff_right
-/

set_option autoImplicit false

namespace SummatoryContinuation

open Complex

/-- The Riemann hypothesis holds if and only if `ζ` has no zero with `Re s > 1/2`. -/
theorem riemannHypothesis_iff_right :
    RiemannHypothesis ↔ ∀ s : ℂ, 1 / 2 < s.re → s ≠ 1 → riemannZeta s ≠ 0 := by
  refine ⟨fun h s hs h1 h0 => ?_, riemannHypothesis_of_right⟩
  have := h s h0 (by
    rintro ⟨n, rfl⟩
    have := n.cast_nonneg (α := ℝ)
    simp at hs; linarith) h1
  linarith

end SummatoryContinuation
