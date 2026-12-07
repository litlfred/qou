import QOU.MassTheory.MobiusEnergy
import MathlibExt.CrossingModelPairLocality
import Mathlib.MeasureTheory.Integral.IntervalIntegral.Basic
import QOU.Core.MobiusMutualChannelAlgebra
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# Algebraic half of `QOU.Transcendental.MassTheory.FHWExponentWindow`

Per-theorem strangler (shard S2): the declarations below are algebraic (no limit, no
analytic function, no completion) and were moved out of `QOU.Transcendental.MassTheory.FHWExponentWindow`
unchanged, in the same namespace, so every downstream name still resolves.
-/

namespace QOU.FHWExponentWindow

open QOU.MobiusMutualChannel

/-- **The BFHW admissible window**, as *cited* from Bull. AMS 28 (1993) 99–103.

    `e > −3` is their finiteness condition on smooth simple loops; `e ≤ −2` is
    their infinite-energy-barrier condition. This predicate **records** the two
    claims so the intersection below can be stated; it does not derive them. -/
def BFHWWindow (e : ℝ) : Prop := -3 < e ∧ e ≤ -2

/-- `−2` lies in the BFHW window — the window is inhabited at the endpoint, so
    the uniqueness statement below is not vacuously true. -/
theorem neg_two_mem_bfhwWindow : BFHWWindow (-2) := by
  constructor <;> norm_num

/-- The window is a genuine interval, not a point: `−5/2` is admissible to BFHW
    and is **not** `−2`.

    This is the load-bearing non-degeneracy check. Without it, "Möbius
    invariance picks out the endpoint" would be empty — the endpoint might be
    the only thing there. -/
theorem bfhwWindow_not_singleton :
    ∃ e : ℝ, BFHWWindow e ∧ e ≠ -2 := by
  refine ⟨-5/2, ⟨by norm_num, by norm_num⟩, by norm_num⟩

/-- **The Newtonian exponent is excluded by BFHW**, as their remark says — a
    sanity check that the window encodes what the paper claims. -/
theorem neg_one_not_mem_bfhwWindow : ¬ BFHWWindow (-1) := by
  rintro ⟨-, h⟩; norm_num at h

end QOU.FHWExponentWindow

