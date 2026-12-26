import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.FlatSumsMulLeft
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.FlatSumsMulRight
import QOU.Transcendental.MassTheory.LiWangRegulatorPeriods.FlatSumsSteinberg

/-!
# `LiWangRegulatorPeriods`, step 27 of 51: `exists_flat_section`

One archimedean step per module; the overview is in `LiWangRegulatorPeriods.lean`.

Archimedean step: T2 exists_flat_section
-/

set_option autoImplicit false

namespace QOU.MassTheory.LiWangRegulatorPeriods

open Filter Topology Complex
open scoped TensorProduct

variable {X : Type*} [TopologicalSpace X] [ChartedSpace ℂ X]

/-- The class of a tensor modulo the formal sums with a flat section. -/
noncomputable def symbClass (X : Type*) [TopologicalSpace X] [ChartedSpace ℂ X] :
    Additive (HoloUnits X) ⊗[ℤ] Additive (HoloUnits X) →ₗ[ℤ] (FreeAbelianGroup (HoloUnits X × HoloUnits X)
        ⧸ flatSums X) :=
  TensorProduct.lift (AddMonoidHom.toIntLinearMap (AddMonoidHom.mk'
    (fun f => AddMonoidHom.toIntLinearMap (AddMonoidHom.mk'
      (fun g => (QuotientAddGroup.mk (symb f.toMul g.toMul) : _ ⧸ flatSums X)) fun g g' => by
        rw [← QuotientAddGroup.mk_add, QuotientAddGroup.eq_iff_sub_mem, ← sub_sub]
        exact flatSums_mul_right _ _ _)) fun f f' => by
        ext g
        change (QuotientAddGroup.mk _ : _ ⧸ flatSums X) = QuotientAddGroup.mk _ + QuotientAddGroup.mk _
        rw [← QuotientAddGroup.mk_add, QuotientAddGroup.eq_iff_sub_mem, ← sub_sub]
        exact flatSums_mul_left _ _ _))

/-- A multiple of a symbol that lies in the Steinberg subgroup has a flat section. -/
theorem exists_flat_section {f g : HoloUnits X} {N : ℕ}
    (h : N • (Additive.ofMul f ⊗ₜ[ℤ] Additive.ofMul g) ∈ steinberg X) : ∃ Φ, IsSection (N • symb f g) Φ := by
  have hk : steinberg X ≤ (symbClass X).toAddMonoidHom.ker := by
    refine (AddSubgroup.closure_le _).2 ?_
    rintro _ ⟨f, g, hfg, rfl⟩
    exact (QuotientAddGroup.eq_zero_iff _).2 (flatSums_steinberg f g hfg)
  have h1 : symbClass X (N • (Additive.ofMul f ⊗ₜ[ℤ] Additive.ofMul g)) = 0 := hk h
  rw [map_nsmul] at h1
  exact (QuotientAddGroup.eq_zero_iff (N • symb f g)).1 h1

end QOU.MassTheory.LiWangRegulatorPeriods
