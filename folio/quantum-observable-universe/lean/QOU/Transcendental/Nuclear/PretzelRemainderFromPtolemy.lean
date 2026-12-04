import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic
import QOU.Nuclear.AdjointIndexSetM3
import QOU.Transcendental.Nuclear.FloorRemainderFromDerivedShapeFields
import QOU.Core.PretzelRemainderFromPtolemy

/-!
# QOU.QBeta.PretzelRemainderFromPtolemy — the third knot's `H_floor` inputs, from the solved Ptolemy varieties: the archimedean step

The algebraic part of this module lives in `QOU.Core.PretzelRemainderFromPtolemy` (same namespace, same
declaration names). This file keeps what needs the real place.

The real place enters through `realCubic_continuous` (kept with it, because their statements or proofs are analytic or use it: `geoCubic_existsUnique_root`, `realCubic_three_real_roots`, `pretzel_realEmbeddings_derived`). Every declaration whose statement and proof are algebraic lives in Core.

Archimedean step: T2 realCubic_continuous
-/

namespace QOU.QBeta.PretzelRemainderFromPtolemy

open QOU.QBeta.AdjointIndexSetM3
open QOU.QBeta.FloorRemainderFromDerivedShapeFields

/-- **Exactly one real root**, inherited from `fiveTwoShapeCubic_existsUnique_root`. -/
theorem geoCubic_existsUnique_root : ∃! c : ℝ, geoCubic c = 0 := by
  obtain ⟨θ, hθ, huniq⟩ := fiveTwoShapeCubic_existsUnique_root
  refine ⟨-θ, ?_, ?_⟩
  · show geoCubic (-θ) = 0
    rw [geoCubic_eq_neg_fiveTwo, neg_neg, hθ, neg_zero]
  · intro c hc
    have hc' : geoCubic c = 0 := hc
    rw [geoCubic_eq_neg_fiveTwo, neg_eq_zero] at hc'
    have := huniq (-c) hc'
    linarith

theorem realCubic_continuous : Continuous realCubic := by
  unfold realCubic; fun_prop

/-- **Three real roots**, one in each of `(−3,−2)`, `(−2,−1)`, `(−1,1)` — the
intermediate value theorem three times; the intervals are disjoint, so the roots
are distinct. A cubic has no more, so this is the full signature `(3, 0)`. -/
theorem realCubic_three_real_roots :
    (∃ c ∈ Set.Ioo (-3 : ℝ) (-2), realCubic c = 0) ∧
    (∃ c ∈ Set.Ioo (-2 : ℝ) (-1), realCubic c = 0) ∧
    (∃ c ∈ Set.Ioo (-1 : ℝ) 1, realCubic c = 0) := by
  refine ⟨?_, ?_, ?_⟩
  · have hmem : (0 : ℝ) ∈ Set.Ioo (realCubic (-3)) (realCubic (-2)) := by
      rw [realCubic_neg_three, realCubic_neg_two]; constructor <;> norm_num
    obtain ⟨c, hc, hz⟩ := intermediate_value_Ioo (by norm_num : (-3 : ℝ) ≤ -2)
      realCubic_continuous.continuousOn hmem
    exact ⟨c, hc, hz⟩
  · have hmem : (0 : ℝ) ∈ Set.Ioo (realCubic (-1)) (realCubic (-2)) := by
      rw [realCubic_neg_one, realCubic_neg_two]; constructor <;> norm_num
    obtain ⟨c, hc, hz⟩ := intermediate_value_Ioo' (by norm_num : (-2 : ℝ) ≤ -1)
      realCubic_continuous.continuousOn hmem
    exact ⟨c, hc, hz⟩
  · have hmem : (0 : ℝ) ∈ Set.Ioo (realCubic (-1)) (realCubic 1) := by
      rw [realCubic_neg_one, realCubic_one]; constructor <;> norm_num
    obtain ⟨c, hc, hz⟩ := intermediate_value_Ioo (by norm_num : (-1 : ℝ) ≤ 1)
      realCubic_continuous.continuousOn hmem
    exact ⟨c, hc, hz⟩

/-- **The transcribed pretzel row is the derived count**: `4 = 3 + 1` real
embeddings — three real roots of the class-0 cubic, one of the class-1 cubic. -/
theorem pretzel_realEmbeddings_derived :
    realEmbeddings PKnot.pretzel237 = 4 ∧
    ((∃ c ∈ Set.Ioo (-3 : ℝ) (-2), realCubic c = 0) ∧
     (∃ c ∈ Set.Ioo (-2 : ℝ) (-1), realCubic c = 0) ∧
     (∃ c ∈ Set.Ioo (-1 : ℝ) 1, realCubic c = 0)) ∧
    (∃! c : ℝ, geoCubic c = 0) :=
  ⟨by decide, realCubic_three_real_roots, geoCubic_existsUnique_root⟩

end QOU.QBeta.PretzelRemainderFromPtolemy
