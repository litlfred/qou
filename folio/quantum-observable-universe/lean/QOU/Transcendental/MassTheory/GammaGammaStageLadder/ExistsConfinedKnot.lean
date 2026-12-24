import QOU.Transcendental.MassTheory.GammaGammaStageLadder.KnotConfinedOfMem

/-!
# `GammaGammaStageLadder`, step 7 of 9: `exists_confined_knot`

Split from `QOU.Transcendental.MassTheory.GammaGammaStageLadder` so that each module carries one archimedean step
(issue #12834). The file's overview is in `GammaGammaStageLadder.lean`.

Archimedean step: T3 exists_confined_knot
-/

namespace QOU.Mass.GammaGammaStageLadder

open QOU.Mass.GammaGammaWordSelection
open QOU.Mass.GammaGammaSelectorH3
open QOU.Mass.GammaGammaVertexOrder
open QOU.Mass.GammaGammaFrobeniusSelection
open QOU.Mass.GammaGammaNucleonThreshold

theorem exists_confined_knot {δ : ℝ} (hδ : 0 < δ) (hδ' : δ ≤ Real.pi / 3) :
    ∃ m : ℕ, 0 ≤ Real.cos (((3 * m + 2 : ℕ) : ℝ) * (2 * Real.pi / 3 + δ)) := by
  by_cases hsmall : Real.pi / 6 ≤ 2 * δ
  · refine ⟨0, knot_confined_of_mem ?_ ?_⟩ <;> push_cast <;> nlinarith [Real.pi_pos]
  · push_neg at hsmall
    set x : ℝ := (Real.pi / 6 - 2 * δ) / (3 * δ)
    have hx : 0 < x := div_pos (by linarith) (by linarith)
    set m := ⌈x⌉₊
    have hm1 : x ≤ m := Nat.le_ceil x
    have hm2 : (m : ℝ) < x + 1 := Nat.ceil_lt_add_one hx.le
    have hxd : x * (3 * δ) = Real.pi / 6 - 2 * δ := div_mul_cancel₀ _ (by linarith)
    refine ⟨m, knot_confined_of_mem ?_ ?_⟩ <;> push_cast <;> nlinarith [Real.pi_pos]

/-! ### 4. Closed-form onsets -/

end QOU.Mass.GammaGammaStageLadder
