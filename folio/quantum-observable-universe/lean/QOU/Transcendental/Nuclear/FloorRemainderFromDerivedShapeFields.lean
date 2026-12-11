import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic
import QOU.Nuclear.AdjointIndexSetM3
import QOU.Core.FloorRemainderFromDerivedShapeFields

/-!
# QOU.QBeta.FloorRemainderFromDerivedShapeFields — H_floor's remainder for `4₁` and `5₂`, from the corpus's own shape fields: the archimedean step

The algebraic part of this module lives in `QOU.Core.FloorRemainderFromDerivedShapeFields` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters once, as continuity of the shape cubic, which locates its real root by bisection (a tower with rate $2^{-n}$). The cubic, its sign changes and the floor bookkeeping are algebraic and live in Core.

Archimedean step: T2 fiveTwoShapeCubic_continuous
-/

namespace QOU.QBeta.FloorRemainderFromDerivedShapeFields

open QOU.QBeta.AdjointIndexSetM3

theorem fiveTwoShapeCubic_continuous : Continuous fiveTwoShapeCubic := by
  unfold fiveTwoShapeCubic; fun_prop

/-- **Existence**: a real root in `(−2, −1)`, by the intermediate value theorem. -/
theorem fiveTwoShapeCubic_exists_root :
    ∃ θ : ℝ, θ ∈ Set.Ioo (-2 : ℝ) (-1) ∧ fiveTwoShapeCubic θ = 0 := by
  have hmem : (0 : ℝ) ∈ Set.Ioo (fiveTwoShapeCubic (-2)) (fiveTwoShapeCubic (-1)) := by
    rw [fiveTwoShapeCubic_neg_two, fiveTwoShapeCubic_neg_one]; constructor <;> norm_num
  obtain ⟨θ, hθ, hz⟩ :=
    intermediate_value_Ioo (by norm_num : (-2 : ℝ) ≤ -1)
      fiveTwoShapeCubic_continuous.continuousOn hmem
  exact ⟨θ, hθ, hz⟩

/-- **Exactly one real root.** -/
theorem fiveTwoShapeCubic_existsUnique_root : ∃! θ : ℝ, fiveTwoShapeCubic θ = 0 := by
  obtain ⟨θ, -, hz⟩ := fiveTwoShapeCubic_exists_root
  exact ⟨θ, hz, fun b hb => fiveTwoShapeCubic_root_unique hb hz⟩

theorem fiveTwo_realEmbeddings_derived :
    realEmbeddings PKnot.fiveTwo = 1 ∧ ∃! θ : ℝ, fiveTwoShapeCubic θ = 0 :=
  ⟨by decide, fiveTwoShapeCubic_existsUnique_root⟩

end QOU.QBeta.FloorRemainderFromDerivedShapeFields
