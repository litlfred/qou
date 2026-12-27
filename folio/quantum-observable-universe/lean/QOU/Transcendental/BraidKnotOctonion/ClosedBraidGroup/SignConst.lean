/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.ClosedBraidGroup.Charts

set_option autoImplicit false

/-!
# The sign of a continuous function is locally constant off its zeros

Archimedean step: T3 `sign_const`
-/

namespace BraidKnotOctonion.ClosedBraidPlane

open Set Topology MathlibExt

namespace Shape

variable {B : Shape} {K : Type*} [Group K] {S : ℕ → ℕ → K}

/-- The sign of a continuous function is locally constant where it is not zero. -/
theorem sign_const {φ : ℝ × ℝ → ℝ} (hφ : Continuous φ) {q : ℝ × ℝ} (h : φ q ≠ 0) : ∀ᶠ q' in 𝓝 q, (0 < φ q' ↔ 0 < φ q) := by
  rcases lt_or_gt_of_ne h with h | h
  · filter_upwards [hφ.continuousAt.eventually_lt continuousAt_const h] with q' h'
    exact iff_of_false h'.le.not_gt h.le.not_gt
  · filter_upwards [continuousAt_const.eventually_lt hφ.continuousAt h] with q' h'
    exact iff_of_true h' h

end Shape
end BraidKnotOctonion.ClosedBraidPlane
