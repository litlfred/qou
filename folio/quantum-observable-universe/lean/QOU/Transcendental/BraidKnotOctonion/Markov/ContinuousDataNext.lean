/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Markov.ContinuousDataOf

set_option autoImplicit false

/-!
# The data on the next half-plane depend continuously on the coordinates

The data at the end of a sector of an angular closed braid are a continuous function of the
coordinates of the data.

Archimedean step: T3 continuous_angDataNext_dataOf

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

/-- The data at the end of a sector depend continuously on the coordinates. -/
theorem continuous_angDataNext_dataOf {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} (p : Fin (m + 1))
    (k : ℕ) : Continuous fun x : Coord m M → ℝ => angDataNext M σ (dataOf x) p k := by
  unfold angDataNext
  split_ifs
  · exact AngData.continuous_dataOf p _
  · exact AngData.continuous_dataOf _ _

end QOU.MathlibExt.PL
