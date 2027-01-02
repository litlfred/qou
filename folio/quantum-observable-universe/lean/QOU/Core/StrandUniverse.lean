import HeckeTemperleyLieb.TLRectStrandCategory
import QOU.Core.FibreRankChirality
import Mathlib.CategoryTheory.Monoidal.Linear

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A quantum observable universe with a prescribed loop value

Let `R` be a commutative ring. From a quantum observable universe `Q` over `R` and a strand category `S` (`StrandCategory`) this
file constructs a quantum observable universe `extendQ S Q`, whose category is the tensor product of the two categories. The
Hopf–Haar object and the adjoint object come from `Q`, and the fundamental object and the volume form come from `S`. Its loop
value is that of `S` (`loopScalar_extendQ`).

For a unit `a` of `R`, the Temperley–Lieb category with loop value `-(a² + a⁻²)` is a strand category. So a quantum observable
universe over `R` gives one with the loop value `-(a² + a⁻²)`, for every unit `a` (`loopScalar_strandTL`).
-/

set_option autoImplicit false

namespace QOU

open CategoryTheory MonoidalCategory
open _root_.MathlibExt _root_.MathlibExt.LinTensor _root_.MathlibExt.StrandCategory
open MathlibExt.FibreLoopScalar

universe u v u' v' w

namespace StrandUniverse

attribute [local instance] cat mon pre lin monPre monLin braided balanced rigid fibreMon fibreAdd fibreLin
attribute [local instance] QuantumUniverse.catInst QuantumUniverse.monInst
  QuantumUniverse.preInst QuantumUniverse.linInst QuantumUniverse.braidedInst
  QuantumUniverse.balancedInst QuantumUniverse.fibreMonoidal QuantumUniverse.fibreFaithful
  QuantumUniverse.fibreAdditive QuantumUniverse.fibreLinear QuantumObservableUniverse.rigidInst

variable {R : Type w} [CommRing R]

section Frob

variable {C : Type u'} [Category.{v'} C] [Preadditive C] [Linear R C] [MonoidalCategory C] [MonoidalPreadditive C]
  [MonoidalLinear R C] [BraidedCategory C] {D : Type u} [Category.{v} D] [Preadditive D] [Linear R D] [MonoidalCategory D]
  [MonoidalPreadditive D] [MonoidalLinear R D] [BraidedCategory D]

omit [Preadditive C] [MonoidalPreadditive C] [BraidedCategory C] in
theorem unit_one_mul : 𝟙 (𝟙_ C) ▷ 𝟙_ C ≫ (λ_ (𝟙_ C)).hom = (λ_ (𝟙_ C)).hom := by simp

omit [Preadditive C] [MonoidalPreadditive C] [BraidedCategory C] in
theorem unit_counit_comul : (λ_ (𝟙_ C)).inv ≫ 𝟙 (𝟙_ C) ▷ 𝟙_ C = (λ_ (𝟙_ C)).inv := by simp

omit [Preadditive C] [MonoidalPreadditive C] [BraidedCategory C] in
theorem unit_leftTrace : (λ_ (𝟙_ C)).inv ≫ 𝟙 (𝟙_ C) ▷ 𝟙_ C ≫ (λ_ (𝟙_ C)).hom ≫ 𝟙 (𝟙_ C) = 𝟙 (𝟙_ C) := by simp

omit [Preadditive C] [MonoidalPreadditive C] [BraidedCategory C] in
theorem unit_rightTrace : (λ_ (𝟙_ C)).inv ≫ 𝟙_ C ◁ 𝟙 (𝟙_ C) ≫ (λ_ (𝟙_ C)).hom ≫ 𝟙 (𝟙_ C) = 𝟙 (𝟙_ C) := by simp

omit [Preadditive C] [MonoidalPreadditive C] [BraidedCategory C] in
theorem unit_mul_one : 𝟙_ C ◁ 𝟙 (𝟙_ C) ≫ (λ_ (𝟙_ C)).hom = (ρ_ (𝟙_ C)).hom := by simp [unitors_equal]

omit [Preadditive C] [MonoidalPreadditive C] [BraidedCategory C] in
theorem unit_comul_counit : (λ_ (𝟙_ C)).inv ≫ 𝟙_ C ◁ 𝟙 (𝟙_ C) = (ρ_ (𝟙_ C)).inv := by simp [unitors_inv_equal]

omit [Preadditive C] [MonoidalPreadditive C] in
theorem unit_anti_mul : (λ_ (𝟙_ C)).hom ≫ 𝟙 (𝟙_ C) = (𝟙 (𝟙_ C) ⊗ₘ 𝟙 (𝟙_ C)) ≫ (β_ (𝟙_ C) (𝟙_ C)).hom ≫ (λ_ (𝟙_ C)).hom := by
  rw [unit_braiding, Category.comp_id, id_tensorHom_id, Category.id_comp, Category.id_comp]

omit [Preadditive C] [MonoidalPreadditive C] in
theorem unit_anti_comul : 𝟙 (𝟙_ C) ≫ (λ_ (𝟙_ C)).inv = (λ_ (𝟙_ C)).inv ≫ (β_ (𝟙_ C) (𝟙_ C)).hom ≫ (𝟙 (𝟙_ C) ⊗ₘ 𝟙 (𝟙_ C)) := by
  rw [unit_braiding, id_tensorHom_id, Category.comp_id, Category.id_comp, Category.comp_id]

/-- The Hopf–Haar object, with the unit object of `C` as first member. -/
noncomputable def frob (F : FrobeniusHopfData D) : FrobeniusHopfData (LinTensor R C D) where
  obj := inr R C F.obj
  mul := pure (X := inr R C F.obj ⊗ inr R C F.obj) (Y := inr R C F.obj) (λ_ (𝟙_ C)).hom F.mul
  unit := pure (X := 𝟙_ (LinTensor R C D)) (Y := inr R C F.obj) (𝟙 _) F.unit
  comul := pure (X := inr R C F.obj) (Y := inr R C F.obj ⊗ inr R C F.obj) (λ_ (𝟙_ C)).inv F.comul
  counit := pure (X := inr R C F.obj) (Y := 𝟙_ (LinTensor R C D)) (𝟙 _) F.counit
  antipode := pure (X := inr R C F.obj) (Y := inr R C F.obj) (𝟙 _) F.antipode
  frobeniusForm := pure (X := inr R C F.obj) (Y := 𝟙_ (LinTensor R C D)) (𝟙 _) F.frobeniusForm
  coevaluation := pure (X := 𝟙_ (LinTensor R C D)) (Y := inr R C F.obj ⊗ inr R C F.obj) (λ_ (𝟙_ C)).inv F.coevaluation
  pairing_snake_left := by
    simp only [pure_comp, whiskerLeft_pure, pure_whiskerRight, rightUnitor_inv_eq, associator_inv_eq, leftUnitor_hom_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C F.obj) (Y := inr R C F.obj) x y) (by simp; monoidal) F.pairing_snake_left
  pairing_snake_right := by
    simp only [pure_comp, whiskerLeft_pure, pure_whiskerRight, leftUnitor_inv_eq, associator_hom_eq, rightUnitor_hom_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C F.obj) (Y := inr R C F.obj) x y) (by simp; monoidal) F.pairing_snake_right
  frobenius_relation := by
    simp only [pure_comp, whiskerLeft_pure, pure_whiskerRight, associator_hom_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C F.obj ⊗ inr R C F.obj) (Y := inr R C F.obj ⊗ inr R C F.obj) x y)
      (by monoidal) F.frobenius_relation
  one_mul := by
    simp only [pure_comp, pure_whiskerRight, leftUnitor_hom_eq]
    exact congrArg₂ (fun x y => pure (X := 𝟙_ _ ⊗ inr R C F.obj) (Y := inr R C F.obj) x y) unit_one_mul F.one_mul
  mul_one := by
    simp only [pure_comp, whiskerLeft_pure, rightUnitor_hom_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C F.obj ⊗ 𝟙_ _) (Y := inr R C F.obj) x y) unit_mul_one F.mul_one
  mul_assoc := by
    simp only [pure_comp, whiskerLeft_pure, pure_whiskerRight, associator_hom_eq]
    exact congrArg₂ (fun x y => pure (X := (inr R C F.obj ⊗ inr R C F.obj) ⊗ inr R C F.obj) (Y := inr R C F.obj) x y)
      (by monoidal) F.mul_assoc
  counit_comul := by
    simp only [pure_comp, pure_whiskerRight, leftUnitor_inv_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C F.obj) (Y := 𝟙_ _ ⊗ inr R C F.obj) x y) unit_counit_comul F.counit_comul
  comul_counit := by
    simp only [pure_comp, whiskerLeft_pure, rightUnitor_inv_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C F.obj) (Y := inr R C F.obj ⊗ 𝟙_ _) x y) unit_comul_counit F.comul_counit
  comul_assoc := by
    simp only [pure_comp, whiskerLeft_pure, pure_whiskerRight, associator_hom_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C F.obj) (Y := inr R C F.obj ⊗ (inr R C F.obj ⊗ inr R C F.obj)) x y)
      (by monoidal) F.comul_assoc
  antipode_anti_mul := by
    simp only [pure_comp, pure_tensorHom, braiding_hom_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C F.obj ⊗ inr R C F.obj) (Y := inr R C F.obj) x y)
      unit_anti_mul F.antipode_anti_mul
  antipode_anti_comul := by
    simp only [pure_comp, pure_tensorHom, braiding_hom_eq]
    exact congrArg₂ (fun x y => pure (X := inr R C F.obj) (Y := inr R C F.obj ⊗ inr R C F.obj) x y)
      unit_anti_comul F.antipode_anti_comul
  antipode_unit := by
    simp only [pure_comp]
    exact congrArg₂ (fun x y => pure (X := 𝟙_ _) (Y := inr R C F.obj) x y) (by simp) F.antipode_unit
  antipode_counit := by
    simp only [pure_comp]
    exact congrArg₂ (fun x y => pure (X := inr R C F.obj) (Y := 𝟙_ _) x y) (by simp) F.antipode_counit
  antipode_frobeniusForm := by
    simp only [pure_comp]
    exact congrArg₂ (fun x y => pure (X := inr R C F.obj) (Y := 𝟙_ _) x y) (by simp) F.antipode_frobeniusForm

theorem frob_leftTrace (F : FrobeniusHopfData D) (g : F.obj ⟶ F.obj) :
    (frob (R := R) (C := C) F).leftTrace (second (𝟙_ C) g) = second (𝟙_ C) (F.leftTrace g) := by
  change pure _ _ ≫ (second (𝟙_ C) g ▷ inr R C F.obj) ≫ pure _ _ ≫ pure _ _ = _
  rw [second, pure_whiskerRight]
  simp only [pure_comp]
  exact congrArg₂ (fun x y => pure (X := 𝟙_ (LinTensor R C D)) (Y := 𝟙_ (LinTensor R C D)) x y) unit_leftTrace rfl

theorem frob_rightTrace (F : FrobeniusHopfData D) (g : F.obj ⟶ F.obj) :
    (frob (R := R) (C := C) F).rightTrace (second (𝟙_ C) g) = second (𝟙_ C) (F.rightTrace g) := by
  change pure _ _ ≫ (inr R C F.obj ◁ second (𝟙_ C) g) ≫ pure _ _ ≫ pure _ _ = _
  rw [second, whiskerLeft_pure]
  simp only [pure_comp]
  exact congrArg₂ (fun x y => pure (X := 𝟙_ (LinTensor R C D)) (Y := 𝟙_ (LinTensor R C D)) x y) unit_rightTrace rfl

end Frob

/-- Tensoring is additive in a quantum universe, because it is after the faithful functor. -/
instance preQ (Q : QuantumUniverse.{u, v, w} R) : MonoidalPreadditive Q.C := monoidalPreadditive_of_faithful Q.fibreFunctor

instance linQ (Q : QuantumUniverse.{u, v, w} R) : MonoidalLinear R Q.C := MonoidalLinear.ofFaithful (R := R) Q.fibreFunctor

variable (S : StrandCategory.{u', v', w} R)

/-- The quantum universe on the tensor product of the two categories. -/
noncomputable def extend (Q : QuantumUniverse.{u, v, w} R) : QuantumUniverse.{max u' u, max v' v, w} R where
  C := LinTensor R S.C Q.C
  frobHopf := frob Q.frobHopf
  fibreFunctor := LinTensor.fibre S.fibre Q.fibreFunctor
  fibreFaithful := fibre_faithful _ _ S.independent
  frobenius_symmetric f := by
    obtain ⟨g, rfl⟩ := exists_pure S.scalarUnit (A := Q.frobHopf.obj) (B := Q.frobHopf.obj) f
    rw [frob_leftTrace, frob_rightTrace, Q.frobenius_symmetric]
  unitEndEquiv := Q.unitEndEquiv.trans (endUnit S.scalarUnit)
  differentialForms := forkPure (X := inr R S.C Q.frobHopf.obj ⊗ inr R S.C Q.frobHopf.obj) (Y := inr R S.C Q.frobHopf.obj)
    (λ_ (𝟙_ S.C)) Q.frobHopf.mul Q.differentialForms
  differentialForms_isLimit := forkPureIsLimit S.freeHoms (X := inr R S.C Q.frobHopf.obj ⊗ inr R S.C Q.frobHopf.obj)
    (Y := inr R S.C Q.frobHopf.obj) (λ_ (𝟙_ S.C)) Q.frobHopf.mul Q.differentialForms Q.differentialForms_isLimit

/-- **The quantum observable universe** on the tensor product of the two categories. -/
noncomputable def extendQ (Q : QuantumObservableUniverse.{u, v, w} R) : QuantumObservableUniverse.{max u' u, max v' v, w} R :=
  haveI := Q.adjoint_mono
  { toQuantumUniverse := extend S Q.toQuantumUniverse
    rigidInst := inferInstanceAs (RigidCategory (LinTensor R S.C Q.C))
    adjointObj := inr R S.C Q.adjointObj
    adjointIncl := second (𝟙_ S.C) Q.adjointIncl
    adjoint_mono := mono_second S.freeHoms (𝟙_ S.C) Q.adjointIncl
    adjoint_augmented := by
      change second (𝟙_ S.C) Q.adjointIncl ≫ pure (X := inr R S.C Q.frobHopf.obj) (Y := 𝟙_ (LinTensor R S.C Q.C)) _ _ = 0
      rw [second, pure_comp, Q.adjoint_augmented, pure_zero_right]
    adjoint_nontrivial := fun h => Q.adjoint_nontrivial (pure_injective S.scalarUnit (h.trans (pure_zero_right _).symm))
    adjoint_vanishing := ⟨fun f g => by
      obtain ⟨f', rfl⟩ := exists_pure S.scalarUnit (A := 𝟙_ Q.C) (B := Q.adjointObj) f
      obtain ⟨g', rfl⟩ := exists_pure S.scalarUnit (A := 𝟙_ Q.C) (B := Q.adjointObj) g
      exact congrArg _ (Q.adjoint_vanishing.elim f' g')⟩
    fundamentalObj := S.strand Q.C
    exteriorSquare := 𝟙_ (LinTensor R S.C Q.C)
    exteriorSquareProj := S.cap' Q.C
    exteriorSquare_epi := S.epi_cap' Q.C Q.fibreFunctor
    volumeIso := Iso.refl _
    twistScalar := S.s
    twistScalarInv := S.sInv
    twistScalar_mul_inv := S.s_mul
    twist_fundamental := S.twist_strand Q.C
    exteriorSquare_antisym := S.braiding_cap' Q.C
    coform := S.cup' Q.C
    coform_snake_left := by
      rw [Iso.refl_hom, Category.comp_id]; exact S.snake_left' Q.C
    coform_snake_right := by
      rw [Iso.refl_hom, Category.comp_id]; exact S.snake_right' Q.C
    vacuumNoetherian := by
      haveI := MathlibExt.VacuumAlgebra.isNoetherianRing_of_vac _ Q.vacuumNoetherian
      exact MathlibExt.VacuumAlgebra.isNoetherianAlg_of_le_two S.rank_le (S.strandBasis Q.C Q.fibreFunctor)
        (MathlibExt.VacuumAlgebra.nondegenerate_of_snake _ _ _
          (snake_transport (LinTensor.fibre S.fibre Q.fibreFunctor) _ _ (S.snake_left' Q.C))) }

/-- **The loop value** of the universe is that of the strand category. -/
theorem loopScalar_extendQ [Nontrivial R] (Q : QuantumObservableUniverse.{u, v, w} R) {d : R}
    (h : S.cup ≫ S.cap = d • 𝟙 (𝟙_ S.C)) : (extendQ S Q).loopScalar = d := by
  change loopScalarOf (LinTensor.fibre S.fibre Q.fibreFunctor) (S.cup' Q.C) (S.cap' Q.C ≫ 𝟙 _) = d
  rw [Category.comp_id, loopScalarOf, S.cup_cap' Q.C h, Functor.map_smul, CategoryTheory.Functor.map_id, Linear.smul_comp, Category.id_comp,
    Linear.comp_smul, Functor.Monoidal.ε_η]
  exact mul_one d

section Chirality

/-- **The two crossings of the fundamental object differ**, if they differ in the strand category. -/
theorem twoStrandChiral_extendQ [S.fibre.Faithful] (Q : QuantumObservableUniverse.{u, v, w} R)
    (h : (β_ S.V S.V).hom ≠ (β_ S.V S.V).inv) : (extendQ S Q).TwoStrandChiral := fun he => h (by
  haveI := fibre_faithful S.fibre Q.fibreFunctor S.independent
  have h1 : (β_ (S.strand Q.C) (S.strand Q.C)).hom = (β_ (S.strand Q.C) (S.strand Q.C)).inv :=
    (LinTensor.fibre S.fibre Q.fibreFunctor).map_injective he
  rw [braiding_hom_eq, braiding_inv_eq] at h1
  have h2 : (β_ (𝟙_ Q.C) (𝟙_ Q.C)).inv = 𝟙 _ := by
    rw [← cancel_epi (β_ (𝟙_ Q.C) (𝟙_ Q.C)).hom, Iso.hom_inv_id, unit_braiding, Category.comp_id]
  change pure (R := R) (X := S.strand Q.C ⊗ S.strand Q.C) (Y := S.strand Q.C ⊗ S.strand Q.C) (β_ S.V S.V).hom
    (β_ (𝟙_ Q.C) (𝟙_ Q.C)).hom = pure (β_ S.V S.V).inv (β_ (𝟙_ Q.C) (𝟙_ Q.C)).inv at h1
  rw [h2, unit_braiding] at h1
  have h3 := congrArg (LinTensor.fibre S.fibre Q.fibreFunctor).map h1
  change S.fibre.map _ ⊗ₘ Q.fibreFunctor.map (𝟙 _) = S.fibre.map _ ⊗ₘ Q.fibreFunctor.map (𝟙 _) at h3
  rw [CategoryTheory.Functor.map_id, tensorHom_id, tensorHom_id] at h3
  exact S.fibre.map_injective
    (whiskerRight_cancel (Q.fibreFunctor.mapIso (λ_ (𝟙_ Q.C)) ≪≫ (Functor.Monoidal.εIso Q.fibreFunctor).symm) h3))

end Chirality

end StrandUniverse

section TemperleyLieb

open HeckeTemperleyLieb.TLRect HeckeTemperleyLieb.TLRectFibre StrandUniverse

variable {R : Type w} [CommRing R]

/-- **Every unit gives a loop value.** -/
theorem loopScalar_strandTL [Nontrivial R] (a : Rˣ) (Q : QuantumObservableUniverse.{u, v, w} R) :
    (extendQ (strandTL a) Q).loopScalar = -((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2) :=
  loopScalar_extendQ (strandTL a) Q (cupH_capH 0)

/-- **The two crossings differ** if `a² ≠ 1`. -/
theorem chiral_strandTL (a : Rˣ) (ha : (a : R) ^ 2 ≠ 1) (Q : QuantumObservableUniverse.{u, v, w} R) :
    (extendQ (strandTL a) Q).TwoStrandChiral := by
  letI := (strandTL a).cat
  haveI : (strandTL a).fibre.Faithful := inferInstanceAs (strandFibre a rfl).Faithful
  exact twoStrandChiral_extendQ (strandTL a) Q (braiding_ne_inv a rfl ha)

/-- **The two crossings differ exactly if `a² ≠ 1`.** -/
theorem chiral_strandTL_iff (a : Rˣ) (Q : QuantumObservableUniverse.{u, v, w} R) :
    (extendQ (strandTL a) Q).TwoStrandChiral ↔ (a : R) ^ 2 ≠ 1 := by
  refine ⟨fun hχ ha => hχ ?_, fun ha => chiral_strandTL a ha Q⟩
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst; letI := Q.fibreMonoidal
  letI := Q.fibreAdditive; letI := Q.fibreLinear; letI := Q.braidedInst
  haveI := Q.fibreFaithful
  haveI := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI := MonoidalLinear.ofFaithful (R := R) Q.fibreFunctor
  exact congrArg _ ((strandTL a).braiding_eq_inv_strand Q.C (braiding_eq_inv a rfl ha))

end TemperleyLieb

end QOU
