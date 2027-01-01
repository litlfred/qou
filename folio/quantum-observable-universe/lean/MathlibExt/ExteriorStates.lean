import MathlibExt.ForceSector

/-!
# The exterior states of a strand

`Y` is a strand with dual `D`, and `Λᵏ Y` its exterior powers for the antisymmetry scalar `c`.

* `raise`: the raising map `Y ⊗ Λᵏ Y ⟶ Λᵏ⁺¹ Y`, induced by adding one copy of `Y`.
* `raise_spec`, `raise_unique`: it is the only map compatible with the quotients.
* `raise_raise`: two raisings after a crossing are `c` times two raisings. At `c = -1` and
  symmetric crossing they anticommute.
* `raise_top`: above the degree there is nothing to raise to.
* `state_phase`: a phase that acts on `Y` by `r` acts on `Λᵏ Y` by `rᵏ`.
-/

set_option autoImplicit false

namespace MathlibExt.ForceOfAStrand

open CategoryTheory MonoidalCategory BraidedCategory MugerCentre

universe v u w

variable {C : Type u} [Category.{v} C] [MonoidalCategory C] [BraidedCategory C]
variable [Preadditive C] [MonoidalPreadditive C]
variable {R : Type w} [CommRing R] [Linear R C] [MonoidalLinear R C]

/-- Adding a copy of `Y` on the left keeps the quotient map jointly epi. -/
theorem whisker_quotient_cancel {Y D : C} [ExactPairing Y D] {c : R} {k : ℕ}
    (E : ExteriorPower c Y k) {Z : C} {f g : Y ⊗ E.obj ⟶ Z} (h : Y ◁ E.π ≫ f = Y ◁ E.π ≫ g) :
    f = g := by
  let _ : ExactPairing D Y := exactPairing_swap Y D
  apply (tensorLeftHomEquiv E.obj D Y Z).injective
  apply E.uniq
  have t := congrArg (tensorLeftHomEquiv (copies Y k) D Y Z) h
  simpa only [tensorLeftHomEquiv, Equiv.coe_fn_mk, MonoidalCategory.whiskerLeft_comp,
    leftUnitor_inv_naturality_assoc, whisker_exchange_assoc, tensor_whiskerLeft_assoc,
    Category.assoc, Iso.inv_hom_id_assoc] using t

/-- The same with two copies of `Y` on the left. -/
theorem whisker_whisker_cancel {Y D : C} [ExactPairing Y D] {c : R} {k : ℕ}
    (E : ExteriorPower c Y k) {Z : C} {f g : Y ⊗ (Y ⊗ E.obj) ⟶ Z}
    (h : Y ◁ (Y ◁ E.π) ≫ f = Y ◁ (Y ◁ E.π) ≫ g) : f = g := by
  let _ : ExactPairing D Y := exactPairing_swap Y D
  apply (tensorLeftHomEquiv (Y ⊗ E.obj) D Y Z).injective
  apply whisker_quotient_cancel (D := D) E
  have t := congrArg (tensorLeftHomEquiv (Y ⊗ copies Y k) D Y Z) h
  simpa only [tensorLeftHomEquiv, Equiv.coe_fn_mk, MonoidalCategory.whiskerLeft_comp,
    leftUnitor_inv_naturality_assoc, whisker_exchange_assoc, tensor_whiskerLeft_assoc,
    Category.assoc, Iso.inv_hom_id_assoc] using t

/-- A map on `k + 1` copies that is antisymmetric in the last `k` factors through `Y ⊗ Λᵏ Y`. -/
theorem exists_factor {Y D : C} [ExactPairing Y D] {c : R} {k : ℕ} (E : ExteriorPower c Y k)
    {Z : C} (f : copies Y (k + 1) ⟶ Z)
    (hf : ∀ g, Crossing Y k g → Y ◁ g ≫ f = c • f) :
    ∃ m : Y ⊗ E.obj ⟶ Z, Y ◁ E.π ≫ m = f := by
  let _ : ExactPairing D Y := exactPairing_swap Y D
  have a : Antisymm c (tensorLeftHomEquiv (copies Y k) D Y Z f) := fun g hg => by
    have e := hf g hg
    simp only [tensorLeftHomEquiv, Equiv.coe_fn_mk]
    rw [leftUnitor_inv_naturality_assoc, whisker_exchange_assoc, tensor_whiskerLeft_assoc,
      Iso.inv_hom_id_assoc, ← MonoidalCategory.whiskerLeft_comp, e]
    simp [MonoidalLinear.whiskerLeft_smul]
  refine ⟨(tensorLeftHomEquiv E.obj D Y Z).symm (E.desc _ a), ?_⟩
  rw [← tensorLeftHomEquiv_symm_naturality, E.fac, Equiv.symm_apply_apply]

/-- **The raising map** `Y ⊗ Λᵏ Y ⟶ Λᵏ⁺¹ Y`. -/
noncomputable def raise {Y : C} (D : C) [ExactPairing Y D] {c : R} {k : ℕ}
    (E : ExteriorPower c Y k) (E' : ExteriorPower c Y (k + 1)) : Y ⊗ E.obj ⟶ E'.obj :=
  (exists_factor (D := D) E E'.π fun _ hg => E'.anti _ (Crossing.later hg)).choose

theorem raise_spec {Y D : C} [ExactPairing Y D] {c : R} {k : ℕ}
    (E : ExteriorPower c Y k) (E' : ExteriorPower c Y (k + 1)) :
    Y ◁ E.π ≫ raise D E E' = E'.π :=
  (exists_factor (D := D) E E'.π fun _ hg => E'.anti _ (Crossing.later hg)).choose_spec

theorem raise_unique {Y D : C} [ExactPairing Y D] {c : R} {k : ℕ}
    (E : ExteriorPower c Y k) (E' : ExteriorPower c Y (k + 1)) {m : Y ⊗ E.obj ⟶ E'.obj}
    (h : Y ◁ E.π ≫ m = E'.π) : m = raise D E E' :=
  whisker_quotient_cancel (D := D) E (h.trans (raise_spec E E').symm)

/-- **Two raisings pick up the crossing scalar.** -/
theorem raise_raise {Y D : C} [ExactPairing Y D] {c : R} {k : ℕ} (E : ExteriorPower c Y k)
    (E' : ExteriorPower c Y (k + 1)) (E'' : ExteriorPower c Y (k + 2)) :
    (α_ Y Y E.obj).inv ≫ (β_ Y Y).hom ▷ E.obj ≫ (α_ Y Y E.obj).hom ≫ Y ◁ raise D E E'
        ≫ raise D E' E''
      = c • (Y ◁ raise D E E' ≫ raise D E' E'') := by
  have two : Y ◁ (Y ◁ E.π) ≫ Y ◁ raise D E E' ≫ raise D E' E'' = E''.π := by
    rw [← MonoidalCategory.whiskerLeft_comp_assoc, raise_spec, raise_spec]
  apply whisker_whisker_cancel (D := D) E
  have n : Y ◁ (Y ◁ E.π) ≫ (α_ Y Y E.obj).inv ≫ (β_ Y Y).hom ▷ E.obj ≫ (α_ Y Y E.obj).hom
      = ((α_ Y Y (copies Y k)).inv ≫ (β_ Y Y).hom ▷ copies Y k ≫ (α_ Y Y (copies Y k)).hom)
        ≫ Y ◁ (Y ◁ E.π) := by
    simp only [Category.assoc]
    rw [associator_inv_naturality_right_assoc, whisker_exchange_assoc]
    simp
  have n' := n =≫ (Y ◁ raise D E E' ≫ raise D E' E'')
  simp only [Category.assoc] at n'
  rw [n', two, Linear.comp_smul, two]
  simpa only [Category.assoc] using E''.anti _ (Crossing.first k)

/-- **A phase acts on `Λᵏ Y` by the `k`-th power of its scalar on `Y`.** -/
theorem state_phase (φ : CategoryPhase C) {c r : R} {Y : C} {k : ℕ} (h : φ.app Y = r • 𝟙 Y)
    (E : ExteriorPower c Y k) : φ.app E.obj = r ^ k • 𝟙 _ :=
  E.uniq _ _ (by rw [φ.natural, copies_phase φ h]; simp)

/-- Above the degree the raising map is zero. -/
theorem raise_top {Y D : C} [ExactPairing Y D] {c : R} {k : ℕ} (h : HasDegree c Y k)
    (E : ExteriorPower c Y k) (E' : ExteriorPower c Y (k + 1)) : raise D E E' = 0 :=
  (raise_unique E E' (by rw [Limits.comp_zero, h.above E'.π E'.anti])).symm

/-- **The ladder of a strand**, the statements of this file together. -/
theorem ladder {Y D : C} [ExactPairing Y D] {c : R} {k : ℕ} (E : ExteriorPower c Y k)
    (E' : ExteriorPower c Y (k + 1)) :
    (∃! m : Y ⊗ E.obj ⟶ E'.obj, Y ◁ E.π ≫ m = E'.π) ∧
    (∀ E'' : ExteriorPower c Y (k + 2),
      (α_ Y Y E.obj).inv ≫ (β_ Y Y).hom ▷ E.obj ≫ (α_ Y Y E.obj).hom ≫ Y ◁ raise D E E'
        ≫ raise D E' E'' = c • (Y ◁ raise D E E' ≫ raise D E' E'')) ∧
    (HasDegree c Y k → raise D E E' = 0) ∧
    (∀ (φ : CategoryPhase C) {r : R}, φ.app Y = r • 𝟙 Y → φ.app E.obj = r ^ k • 𝟙 _) :=
  ⟨⟨raise D E E', raise_spec E E', fun _ h => raise_unique E E' h⟩, raise_raise E E',
    fun h => raise_top h E E', fun φ _ h => state_phase φ h E⟩

end MathlibExt.ForceOfAStrand
