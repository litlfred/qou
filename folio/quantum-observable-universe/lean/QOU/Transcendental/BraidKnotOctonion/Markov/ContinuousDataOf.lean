/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Markov.Coord
import Mathlib.Topology.Instances.Real.Lemmas

set_option autoImplicit false

/-!
# The data depend continuously on their coordinates

Each datum of an angular closed braid is a continuous function of the coordinates of the data.

Archimedean step: T3 AngData.continuous_dataOf

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set

/-- The data depend continuously on their coordinates. -/
theorem AngData.continuous_dataOf {m M : ℕ} (p : Fin (m + 1)) (k : ℕ) :
    Continuous fun x : Coord m M → ℝ => dataOf x p k := by
  by_cases hk : k < M
  · simp only [dataOf, hk, dif_pos]; fun_prop
  · simp only [dataOf, hk, dif_neg, not_false_eq_true]; exact continuous_const

end QOU.MathlibExt.PL
