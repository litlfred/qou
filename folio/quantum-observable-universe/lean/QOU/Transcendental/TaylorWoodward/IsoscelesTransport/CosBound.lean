/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesTransport.RhoBound

set_option autoImplicit false

/-!
# The recurrence for isosceles tetrahedra, from a short edge on: `cos_bound`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

namespace IsoSpace

variable {K : Set IsoSpace} {y : IsoSpace}

/-- the cosine stays away from `±1` near a compact set -/
theorem cos_bound (hK : IsCompact K) (hKU : K ⊆ isoDom) : ∃ κ < 1, ∀ᶠ y in 𝓝ˢ K, |ic y| ≤ κ := by
  obtain ⟨M, hM, h⟩ := bounded_near hK hKU (f := fun y => (1 - ic y ^ 2)⁻¹) fun y hy =>
    (continuousAt_const.sub ((contDiffAt_ic (n := 0) hy).continuousAt.pow 2)).inv₀ (sub_pos.2 (ic_sq_lt hy)).ne'
  refine ⟨√(1 - (M + 1)⁻¹), ?_, ?_⟩
  · rw [Real.sqrt_lt' one_pos]
    have : 0 < (M + 1)⁻¹ := by positivity
    linarith
  · filter_upwards [h, isOpen_isoDom.mem_nhdsSet.2 hKU] with y hy hd
    have p : 0 < 1 - ic y ^ 2 := sub_pos.2 (ic_sq_lt hd)
    rw [abs_of_pos (inv_pos.2 p)] at hy
    rw [← Real.sqrt_sq_eq_abs]
    refine Real.sqrt_le_sqrt ?_
    have : (M + 1)⁻¹ ≤ 1 - ic y ^ 2 := by
      rw [inv_le_comm₀ (by positivity) p]; linarith
    linarith

end IsoSpace

end

end QOU.TaylorWoodward
