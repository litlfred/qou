import QOU.BraidsAndKnots.AssociatorLaws.InfinitesimalBraiding

/-!
# The infinitesimal braid relations on four strands

Bean `qou-tnz5`. An infinitesimal braiding gives five residues on `((W ⊗ X) ⊗ Y) ⊗ Z` (`res`).
They satisfy the relations required by the pentagon law of an associator (`res_rel`), and the sums
that occur in the pentagon are the infinitesimal braidings of the grouped factors
(`res_12_13`, `res_24_34`, `res_13_23`, `res_12`, `res_23_24`, `res_t23`, `res_t34`).

Base ring (§7c): none; `C` is an additive category. Sorry-free.

-- Ref: [kassel1995] Quantum Groups, Ch. XX
-/

universe v u

namespace QOU.KZ.AssociatorLaws

open CategoryTheory MonoidalCategory QOU.KZ.FuchsianFormal QOU.KZ.KZ4

variable {C : Type u} [Category.{v} C] [Preadditive C] [MonoidalCategory C]
  [MonoidalPreadditive C]

/-- `f ↦ f ▷ Z` as a ring map. -/
def whiskerRightHom (X Z : C) : End X →+* End (X ⊗ Z) where
  toFun f := End.of (f.asHom ▷ Z)
  map_one' := End.ext (id_whiskerRight X Z)
  map_mul' f g := End.ext (comp_whiskerRight g.asHom f.asHom Z)
  map_zero' := End.ext MonoidalPreadditive.zero_whiskerRight
  map_add' f g := End.ext (MonoidalPreadditive.add_whiskerRight f.asHom g.asHom)

/-- `f ↦ W ◁ f` as a ring map. -/
def whiskerLeftHom (W X : C) : End X →+* End (W ⊗ X) where
  toFun f := End.of (W ◁ f.asHom)
  map_one' := End.ext (whiskerLeft_id W X)
  map_mul' f g := End.ext (MonoidalCategory.whiskerLeft_comp W g.asHom f.asHom)
  map_zero' := End.ext MonoidalPreadditive.whiskerLeft_zero
  map_add' f g := End.ext (MonoidalPreadditive.whiskerLeft_add f.asHom g.asHom)

theorem conj_whiskerRight {X Y : C} (i : X ≅ Y) (f : End Y) (Z : C) :
    whiskerRightHom X Z (conj i f) = conj (whiskerRightIso i Z) (whiskerRightHom Y Z f) := by
  simp [whiskerRightHom, conj]

theorem conj_whiskerLeft (W : C) {X Y : C} (i : X ≅ Y) (f : End Y) :
    whiskerLeftHom W X (conj i f) = conj (whiskerLeftIso W i) (whiskerLeftHom W Y f) := by
  simp [whiskerLeftHom, conj]

variable [SymmetricCategory C]

namespace InfBraiding

variable (I : InfBraiding C) (W X Y Z : C)

/-- `((W ⊗ X) ⊗ Y) ⊗ Z ≅ W ⊗ ((X ⊗ Y) ⊗ Z)`. -/
def shift4 : ((W ⊗ X) ⊗ Y) ⊗ Z ≅ W ⊗ ((X ⊗ Y) ⊗ Z) :=
  whiskerRightIso (α_ W X Y) Z ≪≫ α_ W (X ⊗ Y) Z

/-- The five residues on `((W ⊗ X) ⊗ Y) ⊗ Z`. -/
def res : Res (End (((W ⊗ X) ⊗ Y) ⊗ Z)) where
  t12 := whiskerRightHom _ Z (I.t12 W X Y)
  t13 := whiskerRightHom _ Z (I.t13 W X Y)
  t23 := whiskerRightHom _ Z (I.t23 W X Y)
  t24 := conj (shift4 W X Y Z) (whiskerLeftHom W _ (I.t13 X Y Z))
  t34 := conj (shift4 W X Y Z) (whiskerLeftHom W _ (I.t23 X Y Z))

/-- `t₂₃` seen from the last three factors. -/
theorem res_t23 : (I.res W X Y Z).t23 =
    conj (shift4 W X Y Z) (whiskerLeftHom W _ (I.t12 X Y Z)) := by
  simp [res, shift4, t23, t12, conj, whiskerRightHom, whiskerLeftHom]

/-- `t₃₄` with `W ⊗ X` as one factor. -/
theorem res_t34 : (I.res W X Y Z).t34 = I.t23 (W ⊗ X) Y Z := by
  simp only [res, t23, conj_whiskerLeft, conj_conj]
  have h : whiskerLeftHom W _ (whiskerLeftHom X _ (I.t Y Z)) =
      conj (α_ W X (Y ⊗ Z)).symm (End.of ((W ⊗ X) ◁ (I.t Y Z).asHom)) := by
    simp [conj, whiskerLeftHom]
  change conj _ (whiskerLeftHom W _ (whiskerLeftHom X _ (I.t Y Z))) = _
  rw [h, conj_conj]
  congr 1
  ext
  simp [shift4]

/-- `t₁₂` and `t₃₄` act on disjoint factors. -/
theorem rel1 : Commute (I.res W X Y Z).t12 (I.res W X Y Z).t34 := by
  rw [res_t34]
  have h : (I.res W X Y Z).t12 = conj (α_ (W ⊗ X) Y Z) (End.of ((I.t W X).asHom ▷ (Y ⊗ Z))) := by
    simp [res, t12, conj, whiskerRightHom]
  rw [h, t23]
  apply conj_comm
  exact End.ext (whisker_exchange (I.t W X).asHom (I.t Y Z).asHom)

/-- `t₁₃` and `t₂₄` act on disjoint factors, after exchanging `X` and `Y`. -/
theorem rel2 : Commute (I.res W X Y Z).t13 (I.res W X Y Z).t24 := by
  let k : (W ⊗ X) ⊗ Y ≅ (W ⊗ Y) ⊗ X :=
    α_ W X Y ≪≫ whiskerLeftIso W (β_ X Y) ≪≫ (α_ W Y X).symm
  have h1 : (I.res W X Y Z).t13 = conj (whiskerRightIso k Z) (I.res W Y X Z).t12 := by
    simp only [res, k]
    rw [t13_eq, conj_whiskerRight]
  have h2 : (I.res W X Y Z).t24 = conj (whiskerRightIso k Z) (I.res W Y X Z).t34 := by
    simp only [res, t13, t23, conj_whiskerLeft, conj_conj]
    congr 1
    ext
    simp [k, shift4]
  rw [h1, h2]
  exact conj_comm _ (I.rel1 W Y X Z)

/-- **The infinitesimal braid relations on four strands.** -/
theorem res_rel : (I.res W X Y Z).Rel where
  r1 := I.rel1 W X Y Z
  r2 := I.rel2 W X Y Z
  r3 := by
    simp only [res, ← map_add]
    exact (I.comm12 W X Y).map (whiskerRightHom _ Z)
  r4 := by
    simp only [res, ← map_add]
    exact (I.comm23 W X Y).map (whiskerRightHom _ Z)
  r5 := by
    rw [res_t23]
    simp only [res, ← map_add, ← conj_add]
    exact conj_comm _ ((I.comm12 X Y Z).map (whiskerLeftHom W _))
  r6 := by
    rw [res_t23]
    simp only [res, ← map_add, ← conj_add]
    exact conj_comm _ ((I.comm13 X Y Z).map (whiskerLeftHom W _))

/-- `t₁₂ + t₁₃` is the infinitesimal braiding of `W` with `X ⊗ Y`. -/
theorem res_12_13 : (I.res W X Y Z).t12 + (I.res W X Y Z).t13 =
    conj (whiskerRightIso (α_ W X Y) Z) (I.t12 W (X ⊗ Y) Z) := by
  simp only [res, ← map_add]
  rw [← t_right, conj_whiskerRight]
  rfl

/-- `t₂₄ + t₃₄` is the infinitesimal braiding of `X ⊗ Y` with `Z`. -/
theorem res_24_34 : (I.res W X Y Z).t24 + (I.res W X Y Z).t34 =
    conj (whiskerRightIso (α_ W X Y) Z) (I.t23 W (X ⊗ Y) Z) := by
  simp only [res, ← map_add, ← conj_add]
  rw [← t_left, t23, conj_conj]
  rfl

/-- `t₁₃ + t₂₃` is the infinitesimal braiding of `W ⊗ X` with `Y`. -/
theorem res_13_23 : (I.res W X Y Z).t13 + (I.res W X Y Z).t23 = I.t12 (W ⊗ X) Y Z := by
  simp only [res, ← map_add]
  rw [← t_left]
  rfl

/-- `t₁₂` with `Y ⊗ Z` as one factor. -/
theorem res_12 : (I.res W X Y Z).t12 = conj (α_ (W ⊗ X) Y Z) (I.t12 W X (Y ⊗ Z)) := by
  simp [res, t12, conj, whiskerRightHom]

/-- `t₂₃ + t₂₄` is the infinitesimal braiding of `X` with `Y ⊗ Z`. -/
theorem res_23_24 : (I.res W X Y Z).t23 + (I.res W X Y Z).t24 =
    conj (α_ (W ⊗ X) Y Z) (I.t23 W X (Y ⊗ Z)) := by
  rw [res_t23]
  simp only [res, ← map_add, ← conj_add]
  rw [← t_right, conj_whiskerLeft, conj_conj, t23, conj_conj]
  change conj _ (End.of (W ◁ (I.t X (Y ⊗ Z)).asHom)) = _
  congr 1
  ext
  simp [shift4]

end InfBraiding

end QOU.KZ.AssociatorLaws
