import QOU.MassTheory.SaddleOffsetZeroCut
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Analysis.SpecialFunctions.Pow.Real

/-!
# The 5₂ saddle-offset zero: from the polynomial cut to the series (bean qou-sdx1)

The algebraic half (`QOU.Mass.SaddleOffsetZeroCut`) proves the order-18 offset
polynomial changes sign on the rational bracket `[cutLo, cutHi]`. Here: if the offset
`o : ℝ → ℝ` is continuous on the bracket and within `10⁻⁷` of the polynomial there
(the named tail hypothesis `OffsetTailWithin`), its zero lies in the cut. The tail
hypothesis is what the observed growth `|oₖ| ≤ 50·(3/2)ᵏ` (`k ≤ 55`) gives with room
to spare (`< 10⁻¹⁴`).

For the offset built from the GGM towers themselves the hypothesis is not needed:
`QOU.Transcendental.FiveTwoOffset.offset_zero_in_cut` (`FiveTwoOffset/Zero.lean`) proves
continuity, both signs and a zero strictly inside the cut from explicit tail bounds.
-/

namespace QOU.Transcendental.SaddleOffsetZeroCut

open QOU.Mass.SaddleOffsetZeroCut

/-- **Named hypothesis**: the offset series is continuous on the cut and its tail
past order 18 is below `10⁻⁷` there. -/
structure OffsetTailWithin (o : ℝ → ℝ) : Prop where
  cont : ContinuousOn o (Set.Icc (cutLo : ℝ) cutHi)
  tail : ∀ q : ℚ, cutLo ≤ q → q ≤ cutHi →
    |o q - ((offsetPoly18 q : ℚ) : ℝ)| ≤ 1 / 10 ^ 7

/-- **The zero is in the cut** `(cutLo, cutHi)`, given the tail hypothesis. -/
theorem exists_zero_in_cut {o : ℝ → ℝ} (h : OffsetTailWithin o) :
    ∃ q ∈ Set.Icc (cutLo : ℝ) cutHi, o q = 0 := by
  have hle : (cutLo : ℝ) ≤ cutHi := by
    have : cutLo ≤ cutHi := by unfold cutLo cutHi; norm_num
    exact_mod_cast this
  have hlo := h.tail cutLo le_rfl (by unfold cutLo cutHi; norm_num)
  have hhi := h.tail cutHi (by unfold cutLo cutHi; norm_num) le_rfl
  have plo : (2 / 10 ^ 7 : ℝ) < ((offsetPoly18 cutLo : ℚ) : ℝ) := by
    have h := offsetPoly18_cutLo
    have : ((2 / 10 ^ 7 : ℚ) : ℝ) < ((offsetPoly18 cutLo : ℚ) : ℝ) := Rat.cast_lt.mpr h
    simpa using this
  have phi : ((offsetPoly18 cutHi : ℚ) : ℝ) < -(1 / 10 ^ 6) := by
    have h := offsetPoly18_cutHi
    have : ((offsetPoly18 cutHi : ℚ) : ℝ) < ((-(1 / 10 ^ 6) : ℚ) : ℝ) := Rat.cast_lt.mpr h
    simpa using this
  have olo : 0 ≤ o cutLo := by
    have := (abs_le.mp hlo).1; linarith
  have ohi : o cutHi ≤ 0 := by
    have := (abs_le.mp hhi).2; linarith
  have := intermediate_value_Icc' hle h.cont
  exact this ⟨ohi, olo⟩

end QOU.Transcendental.SaddleOffsetZeroCut
