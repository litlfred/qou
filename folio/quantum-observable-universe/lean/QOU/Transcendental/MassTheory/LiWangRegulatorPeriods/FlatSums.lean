import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.InChartChartPoint

/-!
# `LiWangRegulatorPeriods`, step 19 of 51: `flatSums`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The formal sums with a flat section form a subgroup. -/
def flatSums (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X] :
    AddSubgroup (FreeAbelianGroup (HoloUnits X × HoloUnits X)) where
  carrier := {s | ∃ Φ, IsSection s Φ}
  zero_mem' := ⟨fun _ _ => 1, fun y l l' _ _ => by simp, fun y L _ _ => by
    convert hasDerivAt_const (chartPoint y) (1 : ℂ) using 1 <;> (try rfl) <;> simp [inChart]⟩
  add_mem' := by
    rintro s t ⟨Φ, h⟩ ⟨Ψ, k⟩
    refine ⟨fun y l => Φ y l * Ψ y l, fun y l l' h1 h2 => ?_, fun y L h1 h2 => ?_⟩
    · rw [h.shift y l l' h1 h2, k.shift y l l' h1 h2, map_add, toMul_add, mul_mul_mul_comm]
    · refine ((h.flat y L h1 h2).mul (k.flat y L h1 h2)).congr_deriv ?_
      rw [inChart_chartPoint, inChart_chartPoint, map_add]; push_cast; ring
  neg_mem' := by
    rintro s ⟨Φ, h⟩
    refine ⟨fun y l => (Φ y l)⁻¹, fun y l l' h1 h2 => ?_, fun y L h1 h2 => ?_⟩
    · rw [h.shift y l l' h1 h2, map_neg, toMul_neg, mul_inv]
    · have e : (inChart y fun x => (((Φ x (L x))⁻¹ : ℂˣ) : ℂ)) = (inChart y fun x => (Φ x (L x) : ℂ))⁻¹ := by
        funext w; simp [inChart]
      rw [e]
      refine ((h.flat y L h1 h2).inv (by rw [inChart_chartPoint]; exact (Φ y (L y)).ne_zero)).congr_deriv ?_
      rw [inChart_chartPoint, map_neg]
      have := (Φ y (L y)).ne_zero
      push_cast; field_simp

end QOU.MassTheory.LiWangRegulatorPeriods
