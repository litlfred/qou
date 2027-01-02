/-
Copyright (c) 2027 QOU contributors. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.MassTheory.LeptonBundleNahm
import QOU.MassTheory.PreArchimedeanBloch

/-!
# A local ring homomorphism acts on the pre-Bloch group

A ring homomorphism `φ : F → K` that reflects units sends units to units and non-units to non-units, so `[z] ↦ [φ z]` respects the five-term
relations and induces an additive map `P(F) → P(K)`. Every homomorphism out of a field is of this kind. The case of an isomorphism is
`PreBlochRingEquivMap`.

* `homMap_mk_gen`: `[z] ↦ [φ z]`.
* `homMap_fig8Class`, `homMap_muClass`: the class of the figure-eight knot and the class of the muon word go to the classes at the image of
  their root.
-/

namespace QOU.Archimedean.PreBlochHomMap

set_option linter.unusedSectionVars false

open QOU.Archimedean.SubstantiveFillers QOU.Archimedean.PreArchimedeanBloch QOU.Archimedean.NahmBlochBridge QOU.Archimedean.LeptonBundleNahm

noncomputable section

variable {F K : Type*} [CommRing F] [Nontrivial F] [DecidableEq F] [CommRing K] [Nontrivial K] [DecidableEq K]
  (φ : F →+* K) [IsLocalHom φ]

theorem map_ringInverse (z : F) : φ (Ring.inverse z) = Ring.inverse (φ z) := by
  by_cases h : IsUnit z
  · obtain ⟨u, rfl⟩ := h
    have : φ (u : F) = ((Units.map φ.toMonoidHom u : Kˣ) : K) := rfl
    rw [Ring.inverse_unit, this, Ring.inverse_unit]
    rfl
  · rw [Ring.inverse_non_unit _ h, map_zero, Ring.inverse_non_unit _ (fun h' => h ((isUnit_map_iff φ z).1 h'))]

/-- `[z] ↦ [φ z]` on symbols. -/
def symbolMap : PreBlochGroup F →+ PreBlochGroup K := FreeAbelianGroup.lift fun e => gen (φ e.val)

theorem symbolMap_gen (z : F) : symbolMap φ (gen z) = gen (φ z) := by
  by_cases h : IsUnit z ∧ IsUnit (1 - z)
  · simp [gen, h, symbolMap, FreeAbelianGroup.lift_apply_of]
  · have h' : ¬ (IsUnit (φ z) ∧ IsUnit (1 - φ z)) := by
      rintro ⟨a, b⟩
      refine h ⟨(isUnit_map_iff φ _).1 a, (isUnit_map_iff φ _).1 ?_⟩
      rwa [map_sub, map_one]
    simp only [gen, h, h', dite_false, map_zero]

theorem admissible_map {x y : F} (h : Admissible x y) : Admissible (φ x) (φ y) := by
  obtain ⟨a, b, c, d, e⟩ := h
  refine ⟨a.map φ, ?_, c.map φ, ?_, ?_⟩
  · rw [← map_one φ, ← map_sub]; exact b.map φ
  · rw [← map_one φ, ← map_sub]; exact d.map φ
  · rw [← map_sub]; exact e.map φ

theorem symbolMap_fiveRel (x y : F) : symbolMap φ (fiveRel x y) = fiveRel (φ x) (φ y) := by
  simp only [fiveRel, map_add, map_sub, symbolMap_gen, map_mul, map_one, map_ringInverse]

theorem pentagonSubgroup_le_comap : pentagonSubgroup F ≤ (pentagonSubgroup K).comap (symbolMap φ) := by
  refine (AddSubgroup.closure_le _).2 ?_
  rintro r ⟨x, y, h, rfl⟩
  exact AddSubgroup.subset_closure ⟨φ x, φ y, admissible_map φ h, (symbolMap_fiveRel φ x y)⟩

/-- **The induced map** `P(F) → P(K)`. -/
def homMap : PreBloch F →+ PreBloch K := QuotientAddGroup.map _ _ (symbolMap φ) (pentagonSubgroup_le_comap φ)

theorem homMap_mk_gen (z : F) : homMap φ (QuotientAddGroup.mk (gen z)) = QuotientAddGroup.mk (gen (φ z)) := by
  rw [homMap, QuotientAddGroup.map_mk, symbolMap_gen]

theorem homMap_fig8Class (ω : F) : homMap φ (fig8Class ω) = fig8Class (φ ω) := by
  rw [fig8Class, fig8Class, map_nsmul, homMap_mk_gen]

/-- The equation of the muon shapes at the image of a root. -/
theorem map_root {s : F} (hs : s ^ 3 - 6 * s ^ 2 + 8 * s - 4 = 0) : φ s ^ 3 - 6 * φ s ^ 2 + 8 * φ s - 4 = 0 := by
  simpa only [map_sub, map_add, map_mul, map_pow, map_ofNat, map_zero] using congrArg φ hs

theorem homMap_muClass [Invertible (2 : F)] [Invertible (2 : K)] {s : F} (hs : s ^ 3 - 6 * s ^ 2 + 8 * s - 4 = 0) :
    homMap φ (nahmClass (muSolution hs)) = nahmClass (muSolution (map_root φ hs)) := by
  have h : φ (⅟(2 : F)) = ⅟(2 : K) :=
    (invOf_eq_right_inv (by rw [← map_ofNat φ 2, ← map_mul, mul_invOf_self, map_one])).symm
  have hA : φ (muA s) = muA (φ s) := by simp only [muA, map_sub, map_add, map_mul, map_pow, h]
  have hB : φ (muB s) = muB (φ s) := by simp only [muB, map_sub, map_mul, map_pow, map_ofNat]
  simp [nahmClass, nahmSum, Fin.sum_univ_five, muSolution, mkU_val, homMap_mk_gen, hA, hB]

end

end QOU.Archimedean.PreBlochHomMap
