import QOU.MassTheory.FiveTwoShapeBlochClass

/-!
# A ring isomorphism acts on the pre-Bloch group

For a ring isomorphism `σ : F ≃+* K` between commutative rings, `[z] ↦ [σ z]` respects
Suslin's five-term relations, so it induces an additive map `P(F) → P(K)`
(`preBlochMap`), with `preBlochMap σ [z] = [σ z]` (`preBlochMap_cls`). It carries the `5₂` shape class `3[y]` to
`3[σ y]` (`preBlochMap_fiveTwoClass`).

The only facts used are that `σ` sends units to units, and non-units to non-units, and
commutes with `Ring.inverse`. No field, order or limit enters.
-/

namespace QOU.Archimedean.PreBlochRingEquivMap

set_option linter.unusedSectionVars false

open QOU.Archimedean.SubstantiveFillers QOU.Archimedean.PreArchimedeanBloch
  QOU.Archimedean.TriangulationBlochClass QOU.Archimedean.FiveTwoShapeBloch

noncomputable section

variable {F K : Type*} [CommRing F] [Nontrivial F] [DecidableEq F]
  [CommRing K] [Nontrivial K] [DecidableEq K] (σ : F ≃+* K)

theorem isUnit_map_iff {z : F} : IsUnit (σ z) ↔ IsUnit z :=
  MulEquiv.isUnit_map σ.toMulEquiv

theorem map_ringInverse (z : F) : σ (Ring.inverse z) = Ring.inverse (σ z) := by
  by_cases h : IsUnit z
  · obtain ⟨u, rfl⟩ := h
    have : σ (u : F) = ((Units.map σ.toMonoidHom u : Kˣ) : K) := rfl
    rw [Ring.inverse_unit, this, Ring.inverse_unit]
    rfl
  · rw [Ring.inverse_non_unit _ h, map_zero,
      Ring.inverse_non_unit _ (fun h' => h ((isUnit_map_iff σ).1 h'))]

/-- `[z] ↦ [σ z]` on the free abelian group of pre-Bloch symbols. -/
def genMap : PreBlochGroup F →+ PreBlochGroup K :=
  FreeAbelianGroup.lift fun e => gen (σ e.val)

theorem genMap_gen (z : F) : genMap σ (gen z) = gen (σ z) := by
  by_cases h : IsUnit z ∧ IsUnit (1 - z)
  · simp [gen, h, genMap, FreeAbelianGroup.lift_apply_of]
  · have h' : ¬ (IsUnit (σ z) ∧ IsUnit (1 - σ z)) := by
      rintro ⟨a, b⟩
      refine h ⟨(isUnit_map_iff σ).1 a, (isUnit_map_iff σ).1 ?_⟩
      rwa [map_sub, map_one]
    simp only [gen, h, h', dite_false, map_zero]

theorem admissible_map {x y : F} (h : Admissible x y) : Admissible (σ x) (σ y) := by
  obtain ⟨a, b, c, d, e⟩ := h
  refine ⟨(isUnit_map_iff σ).2 a, ?_, (isUnit_map_iff σ).2 c, ?_, ?_⟩
  · rw [← map_one σ, ← map_sub]; exact (isUnit_map_iff σ).2 b
  · rw [← map_one σ, ← map_sub]; exact (isUnit_map_iff σ).2 d
  · rw [← map_sub]; exact (isUnit_map_iff σ).2 e

theorem genMap_fiveRel (x y : F) : genMap σ (fiveRel x y) = fiveRel (σ x) (σ y) := by
  simp only [fiveRel, map_add, map_sub, genMap_gen, map_mul, map_one, map_ringInverse]

theorem pentagonSubgroup_le_comap :
    pentagonSubgroup F ≤ (pentagonSubgroup K).comap (genMap σ) := by
  refine (AddSubgroup.closure_le _).2 ?_
  rintro r ⟨x, y, h, rfl⟩
  exact AddSubgroup.subset_closure ⟨σ x, σ y, admissible_map σ h, (genMap_fiveRel σ x y)⟩

/-- **The induced map** `P(F) → P(K)`. -/
def preBlochMap : PreBloch F →+ PreBloch K :=
  QuotientAddGroup.map _ _ (genMap σ) (pentagonSubgroup_le_comap σ)

theorem preBlochMap_cls (z : F) : preBlochMap σ (cls z) = cls (σ z) := by
  simp only [cls, preBlochMap, QuotientAddGroup.map_mk, genMap_gen]

/-- **The `5₂` shape class is carried to the `5₂` shape class**: `3[y] ↦ 3[σ y]`. -/
theorem preBlochMap_fiveTwoClass (y : F) :
    preBlochMap σ (fiveTwoClass y) = fiveTwoClass (σ y) := by
  simp [fiveTwoClass, shapeClass, Fin.sum_univ_three, preBlochMap_cls]

end

end QOU.Archimedean.PreBlochRingEquivMap
