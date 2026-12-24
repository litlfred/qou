import QOU.MassTheory.MTower.SymmetricRunTail
import Mathlib.Analysis.SpecificLimits.Basic
import Mathlib.Analysis.SpecificLimits.Normed
import Mathlib.Topology.Algebra.InfiniteSum.Real

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.MTower.SymmetricRunTailReal`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.MTower.SymmetricRunTailReal`
unchanged, in the same namespace, so every downstream name still resolves.
-/

set_option autoImplicit false

namespace QOU.MTower.SymmetricRunTail

open Finset QOU.MTower.ColourTailBound QOU.Core.QStepIdentities

variable {q : ℝ}

/-- Over `ℝ` with `q > 1`, the unit hypotheses of the ring core hold. -/
theorem real_units (hq : 1 < q) :
    IsUnit q ∧ IsUnit (q ^ 2 - 1) ∧ IsUnit (q ^ 2 + 1) ∧
      ∀ j : ℕ, IsUnit (bal (q + Ring.inverse q) (j + 1)) := by
  have hu : IsUnit q := isUnit_iff_ne_zero.mpr (by linarith)
  have hm : IsUnit (q ^ 2 - 1) := isUnit_iff_ne_zero.mpr (by nlinarith)
  have hp : IsUnit (q ^ 2 + 1) := isUnit_iff_ne_zero.mpr (by positivity)
  exact ⟨hu, hm, hp, fun j => isUnit_iff_ne_zero.mpr (bal_pos hq hu hm hp (by omega)).ne'⟩

end QOU.MTower.SymmetricRunTail

