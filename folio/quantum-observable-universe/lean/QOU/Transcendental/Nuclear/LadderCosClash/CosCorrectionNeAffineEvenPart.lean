import QOU.Transcendental.Nuclear.LadderCosClash
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
import Mathlib.Tactic.Ring
import Mathlib.Tactic.FieldSimp
import QOU.Nuclear.CrossingWeightAffine
import QOU.Core.LadderCosClash

/-!
# `LadderCosClash`, step 2 of 2: `cos_correction_ne_affine_even_part`

Split from `QOU.Transcendental.Nuclear.LadderCosClash` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 cos_correction_ne_affine_even_part
-/

set_option autoImplicit false


namespace QOU.QBeta.LadderCosClash

open QOU.QBeta.CrossingWeightAffine


/-- **G2 form-clash.** At any gap `α ∈ (0, 2π)` the axiomatised cosine correction
    (even part `cos α < 1`) differs from the even part of the proved affine
    transport (the constant `1`). Hence the cosine's `O(α²)` content is unsourced
    by the KC19 transport and is carried by the axiom alone. -/
theorem cos_correction_ne_affine_even_part {α : ℝ} (h0 : 0 < α)
    (h2 : α < 2 * Real.pi) (k : ℝ) :
    Real.cos α ≠ (transportFactor k α + transportFactor k (-α)) / 2 := by
  have he : (transportFactor k α + transportFactor k (-α)) / 2 = 1 := by
    rw [transport_even_sum]; norm_num
  rw [he]
  exact ne_of_lt (cos_lt_one_pos h0 h2)

end QOU.QBeta.LadderCosClash

#print axioms QOU.QBeta.LadderCosClash.cos_correction_ne_affine_even_part
#print axioms QOU.QBeta.LadderCosClash.evalMap_ratio_eq_transportFactor
#print axioms QOU.QBeta.LadderCosClash.transport_even_sum


