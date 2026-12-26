import HeckeTemperleyLieb.TLRectBalanced
import HeckeTemperleyLieb.TLRectFibreIndependent
import MathlibExt.LinearTensorUnit
import MathlibExt.VacuumSnake
import QOU.Core.FibreRankChirality
import Mathlib.Algebra.Category.ModuleCat.EpiMono
import Mathlib.CategoryTheory.Monoidal.Linear

/-!
# A quantum observable universe with a prescribed loop value

Let `R` be a commutative ring. A strand category over `R` (`StrandCategory`) is a balanced rigid linear monoidal category with a
monoidal functor to the modules, an object `V` whose module has rank one or two, and a cup and a cap for `V`. From a quantum
observable universe `Q` and a strand category `S` this file constructs a quantum observable universe `S.extendQ Q`, whose
category is the tensor product of the two categories. The Hopf–Haar object and the adjoint object come from `Q`, and the
fundamental object and the volume form come from `S` (`StrandCategory.extendQ`). Its loop value is that of `S`
(`StrandCategory.loopScalar_extendQ`).

For a unit `a` of `R`, the Temperley–Lieb category with loop value `-(a² + a⁻²)` is a strand category (`strandTL`). So a quantum
observable universe over `R` gives one with the loop value `-(a² + a⁻²)`, for every unit `a` (`universe_loopScalar`).
-/

set_option autoImplicit false

namespace QOU

open CategoryTheory MonoidalCategory
open _root_.MathlibExt _root_.MathlibExt.LinTensor
open MathlibExt.FibreLoopScalar

universe u v u' v' w

/-- A balanced rigid linear monoidal category with a monoidal functor to the modules and an object with a cup and a cap. -/
structure StrandCategory (R : Type w) [CommRing R] where
  C : Type u'
  [cat : Category.{v'} C]
  [mon : MonoidalCategory C]
  [pre : Preadditive C]
  [lin : Linear R C]
  [monPre : MonoidalPreadditive C]
  [monLin : MonoidalLinear R C]
  [braided : BraidedCategory C]
  [balanced : BalancedCategory C]
  [rigid : RigidCategory C]
  /-- The functor to the modules. -/
  fibre : C ⥤ ModuleCat.{w} R
  [fibreMon : fibre.Monoidal]
  [fibreAdd : fibre.Additive]
  [fibreLin : fibre.Linear R]
  /-- The morphisms have finite bases, and the images of a basis are independent for coefficients in every module. -/
  independent : Independent fibre
  /-- The endomorphisms of the unit object are the scalars. -/
  scalarUnit : ScalarUnit R C
  V : C
  cup : 𝟙_ C ⟶ V ⊗ V
  cap : V ⊗ V ⟶ 𝟙_ C
  snake_left : (λ_ V).inv ≫ cup ▷ V ≫ (α_ V V V).hom ≫ V ◁ cap ≫ (ρ_ V).hom = 𝟙 V
  snake_right : (ρ_ V).inv ≫ V ◁ cup ≫ (α_ V V V).inv ≫ cap ▷ V ≫ (λ_ V).hom = 𝟙 V
  /-- The balancing twist on `V`. -/
  s : R
  sInv : R
  s_mul : s * sInv = 1
  twist_V : BalancedCategory.twist V = s • 𝟙 V
  braiding_cap : (β_ V V).hom ≫ cap = (-sInv) • cap
  rank : ℕ
  basis : Module.Basis (Fin rank) R (fibre.obj V)
  rank_pos : 0 < rank
  rank_le : rank ≤ 2

namespace StrandCategory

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

omit [Preadditive C] [MonoidalPreadditive C] in
theorem unit_braiding : (β_ (𝟙_ C) (𝟙_ C)).hom = 𝟙 _ := by
  rw [braiding_tensorUnit_left, unitors_equal, Iso.hom_inv_id]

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

instance linQ (Q : QuantumUniverse.{u, v, w} R) : MonoidalLinear R Q.C := monoidalLinearOfFaithful (R := R) Q.fibreFunctor

variable (S : StrandCategory.{u', v', w} R)

theorem freeHoms : FreeHoms R S.C := fun X Y => by
  obtain ⟨ι, h, B, _⟩ := S.independent X Y
  exact ⟨ι, h, ⟨B⟩⟩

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

section Strand

variable (D : Type u) [Category.{v} D] [Preadditive D] [Linear R D] [MonoidalCategory D] [MonoidalPreadditive D]
  [MonoidalLinear R D]

/-- The fundamental object, with the unit object as second member. -/
abbrev strand : LinTensor R S.C D := ⟨S.V, 𝟙_ D⟩

noncomputable def cup' : 𝟙_ (LinTensor R S.C D) ⟶ S.strand D ⊗ S.strand D :=
  pure (X := 𝟙_ _) (Y := S.strand D ⊗ S.strand D) S.cup (λ_ (𝟙_ D)).inv

noncomputable def cap' : S.strand D ⊗ S.strand D ⟶ 𝟙_ (LinTensor R S.C D) :=
  pure (X := S.strand D ⊗ S.strand D) (Y := 𝟙_ _) S.cap (λ_ (𝟙_ D)).hom

theorem cup_cap' {d : R} (h : S.cup ≫ S.cap = d • 𝟙 (𝟙_ S.C)) : S.cup' D ≫ S.cap' D = d • 𝟙 (𝟙_ (LinTensor R S.C D)) := by
  rw [cup', cap', pure_comp, h, pure_smul_left, Iso.inv_hom_id]
  rfl

theorem snake_left' : (λ_ (S.strand D)).inv ≫ S.cup' D ▷ S.strand D ≫ (α_ _ _ _).hom ≫ S.strand D ◁ S.cap' D ≫
    (ρ_ (S.strand D)).hom = 𝟙 (S.strand D) := by
  simp only [cup', cap', pure_comp, whiskerLeft_pure, pure_whiskerRight, leftUnitor_inv_eq, associator_hom_eq, rightUnitor_hom_eq]
  exact congrArg₂ (fun x y => pure (X := S.strand D) (Y := S.strand D) x y) S.snake_left (by monoidal)

theorem snake_right' : (ρ_ (S.strand D)).inv ≫ S.strand D ◁ S.cup' D ≫ (α_ _ _ _).inv ≫ S.cap' D ▷ S.strand D ≫
    (λ_ (S.strand D)).hom = 𝟙 (S.strand D) := by
  simp only [cup', cap', pure_comp, whiskerLeft_pure, pure_whiskerRight, rightUnitor_inv_eq, associator_inv_eq, leftUnitor_hom_eq]
  exact congrArg₂ (fun x y => pure (X := S.strand D) (Y := S.strand D) x y) S.snake_right (by monoidal)

theorem braiding_cap' [BraidedCategory D] :
    (β_ (S.strand D) (S.strand D)).hom ≫ S.cap' D = (-S.sInv) • S.cap' D := by
  rw [cap', braiding_hom_eq, pure_comp, S.braiding_cap, pure_smul_left, unit_braiding]
  exact congrArg (fun y => (-S.sInv) • pure (X := S.strand D ⊗ S.strand D) (Y := 𝟙_ _) S.cap y) (Category.id_comp _)

theorem twist_strand [BraidedCategory D] [BalancedCategory D] :
    BalancedCategory.twist (S.strand D) = S.s • 𝟙 (S.strand D) := by
  rw [twist_eq, S.twist_V, pure_smul_left, BalancedCategory.twist_unit]
  rfl

/-- The module of the fundamental object has the rank of the module of `V`. -/
noncomputable def strandBasis (G : D ⥤ ModuleCat.{w} R) [G.Monoidal] [G.Additive] [G.Linear R] :
    Module.Basis (Fin S.rank) R ((LinTensor.fibre S.fibre G).obj (S.strand D)) :=
  S.basis.map ((ρ_ (S.fibre.obj S.V)).symm ≪≫ whiskerLeftIso _ (Functor.Monoidal.εIso G)).toLinearEquiv

end Strand

/-- **The quantum observable universe** on the tensor product of the two categories. -/
noncomputable def extendQ (Q : QuantumObservableUniverse.{u, v, w} R) : QuantumObservableUniverse.{max u' u, max v' v, w} R :=
  haveI := Q.adjoint_mono
  { toQuantumUniverse := S.extend Q.toQuantumUniverse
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
    exteriorSquare_epi := by
      haveI := fibre_faithful S.fibre Q.fibreFunctor S.independent
      refine (LinTensor.fibre S.fibre Q.fibreFunctor).epi_of_epi_map ?_
      have h := MathlibExt.VacuumAlgebra.surjective_of_snake (S.strandBasis Q.C Q.fibreFunctor) _ _
        (snake_transport (LinTensor.fibre S.fibre Q.fibreFunctor) _ _ (S.snake_left' Q.C)) S.rank_pos
      haveI := (ModuleCat.epi_iff_surjective _).2 h
      haveI := epi_of_epi (Functor.LaxMonoidal.μ (LinTensor.fibre S.fibre Q.fibreFunctor) (S.strand Q.C) (S.strand Q.C))
        ((LinTensor.fibre S.fibre Q.fibreFunctor).map (S.cap' Q.C) ≫ Functor.OplaxMonoidal.η _)
      have h1 := epi_comp ((LinTensor.fibre S.fibre Q.fibreFunctor).map (S.cap' Q.C) ≫ Functor.OplaxMonoidal.η _)
        (Functor.LaxMonoidal.ε (LinTensor.fibre S.fibre Q.fibreFunctor))
      rwa [Category.assoc, Functor.Monoidal.η_ε, Category.comp_id] at h1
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
    (h : S.cup ≫ S.cap = d • 𝟙 (𝟙_ S.C)) : (S.extendQ Q).loopScalar = d := by
  change loopScalarOf (LinTensor.fibre S.fibre Q.fibreFunctor) (S.cup' Q.C) (S.cap' Q.C ≫ 𝟙 _) = d
  rw [Category.comp_id, loopScalarOf, S.cup_cap' Q.C h, Functor.map_smul, CategoryTheory.Functor.map_id, Linear.smul_comp, Category.id_comp,
    Linear.comp_smul, Functor.Monoidal.ε_η]
  exact mul_one d

section Chirality

/-- Tensoring with an object that is isomorphic to the unit object is faithful. -/
theorem whiskerRight_cancel {E : Type u} [Category.{v} E] [MonoidalCategory E] {X Y Z : E} (e : Z ≅ 𝟙_ E) {f g : X ⟶ Y}
    (h : f ▷ Z = g ▷ Z) : f = g := by
  have h1 : f ▷ 𝟙_ E = g ▷ 𝟙_ E := by
    rw [← cancel_epi (X ◁ e.hom), whisker_exchange, whisker_exchange, h]
  rwa [whiskerRight_id, whiskerRight_id, cancel_epi, cancel_mono] at h1

/-- **The two crossings of the fundamental object differ**, if they differ in the strand category. -/
theorem twoStrandChiral_extendQ [S.fibre.Faithful] (Q : QuantumObservableUniverse.{u, v, w} R)
    (h : (β_ S.V S.V).hom ≠ (β_ S.V S.V).inv) : (S.extendQ Q).TwoStrandChiral := fun he => h (by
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

theorem braiding_eq_inv_strand (D : Type u) [Category.{v} D] [Preadditive D] [Linear R D] [MonoidalCategory D]
    [MonoidalPreadditive D] [MonoidalLinear R D] [BraidedCategory D] (h : (β_ S.V S.V).hom = (β_ S.V S.V).inv) :
    (β_ (S.strand D) (S.strand D)).hom = (β_ (S.strand D) (S.strand D)).inv := by
  have h2 : (β_ (𝟙_ D) (𝟙_ D)).hom = (β_ (𝟙_ D) (𝟙_ D)).inv := by
    rw [← cancel_epi (β_ (𝟙_ D) (𝟙_ D)).hom, Iso.hom_inv_id, unit_braiding, Category.comp_id]
  exact congrArg₂ (fun x y => pure (R := R) (X := S.strand D ⊗ S.strand D) (Y := S.strand D ⊗ S.strand D) x y) h h2

/-- The crossing of the fundamental object, if the crossing of `V` is a combination of the identity and of the cap and cup. -/
theorem braiding_strand (D : Type u) [Category.{v} D] [Preadditive D] [Linear R D] [MonoidalCategory D]
    [MonoidalPreadditive D] [MonoidalLinear R D] [BraidedCategory D] {x y : R}
    (h : (β_ S.V S.V).hom = x • 𝟙 _ + y • (S.cap ≫ S.cup)) :
    (β_ (S.strand D) (S.strand D)).hom = x • 𝟙 _ + y • (S.cap' D ≫ S.cup' D) := by
  rw [cap', cup', pure_comp, Iso.hom_inv_id, ← pure_smul_left, LinTensor.id_eq, ← pure_smul_left]
  refine Eq.trans ?_ (pure_add_left (X := S.strand D ⊗ S.strand D) (Y := S.strand D ⊗ S.strand D) (x • 𝟙 (S.V ⊗ S.V))
    (y • (S.cap ≫ S.cup)) (𝟙 (𝟙_ D ⊗ 𝟙_ D)))
  exact congrArg₂ (fun x y => pure (R := R) (X := S.strand D ⊗ S.strand D) (Y := S.strand D ⊗ S.strand D) x y) h unit_braiding

/-- The strand passes freely through the objects of the second category: the double crossing is the identity. -/
theorem double_braiding_strand (D : Type u) [Category.{v} D] [Preadditive D] [Linear R D] [MonoidalCategory D]
    [MonoidalPreadditive D] [MonoidalLinear R D] [BraidedCategory D] (X : D) :
    (β_ (S.strand D) (inr R S.C X)).hom ≫ (β_ (inr R S.C X) (S.strand D)).hom = 𝟙 _ := by
  rw [braiding_hom_eq, braiding_hom_eq, pure_comp]
  exact congrArg₂ (fun x y => pure (R := R) (X := S.strand D ⊗ inr R S.C X) (Y := S.strand D ⊗ inr R S.C X) x y)
    (fullTwist_unit S.V) (unit_fullTwist X)

end Chirality

end StrandCategory

section TemperleyLieb

open HeckeTemperleyLieb.TLRect HeckeTemperleyLieb.TLRectFibre RTL

variable {R : Type w} [CommRing R]

theorem scalarUnit_TL (δ : R) : ScalarUnit R (TLCat R δ) := by
  have hd : ∀ d : TLDiagram 0 0, d = TLDiagram.id 0 := fun d =>
    TLDiagram.ext' ((List.length_eq_zero_iff.1 d.len).trans (List.length_eq_zero_iff.1 (TLDiagram.id 0).len).symm)
  have h1 : ∀ r : R, (r • 𝟙 (𝟙_ (TLCat R δ)) : TLDiagram 0 0 → R) (TLDiagram.id 0) = r := fun r =>
    (congrArg (r * ·) (if_pos rfl : (if TLDiagram.id 0 = TLDiagram.id 0 then (1 : R) else 0) = 1)).trans (mul_one r)
  refine ⟨fun r r' h => (h1 r).symm.trans ((congrFun h _).trans (h1 r')), fun f => ⟨(f : TLDiagram 0 0 → R) (TLDiagram.id 0), ?_⟩⟩
  funext d
  rw [hd d]
  exact h1 _

/-- **The Temperley–Lieb category is a strand category**, for the loop value `-(a² + a⁻²)` of a unit `a`. -/
noncomputable def strandTL (a : Rˣ) : StrandCategory.{0, w, w} R :=
  let δ : R := -((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2)
  letI := kaufBraided a (δ := δ) rfl
  letI := kaufBalanced a (δ := δ) rfl
  { C := TLCat R δ
    fibre := strandFibre a rfl
    independent := strandFibre_independent a rfl
    scalarUnit := scalarUnit_TL δ
    V := obj δ 1
    cup := cupH 0
    cap := capH 0
    snake_left := by
      have h := ExactPairing.evaluation_coevaluation (obj δ 1) (obj δ 1)
      rw [Iso.inv_comp_eq, Category.comp_id, ← Category.assoc, ← Category.assoc, ← Iso.eq_comp_inv, Category.assoc]
      exact h
    snake_right := by
      have h := ExactPairing.coevaluation_evaluation (obj δ 1) (obj δ 1)
      rw [Iso.inv_comp_eq, Category.comp_id, ← Category.assoc, ← Category.assoc, ← Iso.eq_comp_inv, Category.assoc]
      exact h
    s := (a : R) ^ 3
    sInv := ((a⁻¹ : Rˣ) : R) ^ 3
    s_mul := by rw [← mul_pow, a.mul_inv, one_pow]
    twist_V := tw_one a rfl
    braiding_cap := HeckeTemperleyLieb.TLRect.braiding_cap a rfl
    rank := 2
    basis := strandBasis a rfl
    rank_pos := two_pos
    rank_le := le_rfl }

/-- **Every unit gives a loop value.** -/
theorem loopScalar_strandTL [Nontrivial R] (a : Rˣ) (Q : QuantumObservableUniverse.{u, v, w} R) :
    ((strandTL a).extendQ Q).loopScalar = -((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2) :=
  (strandTL a).loopScalar_extendQ Q (cupH_capH 0)

theorem braiding_ne_inv (a : Rˣ) {δ : R} (hδ : δ = -((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2)) (ha : (a : R) ^ 2 ≠ 1) :
    letI := kaufBraided a hδ
    (β_ (obj δ 1) (obj δ 1)).hom ≠ (β_ (obj δ 1) (obj δ 1)).inv := by
  letI := kaufBraided a hδ
  intro h
  have h1 : kauf δ a ≫ kauf δ a = 𝟙 _ := by
    have h2 := (β_ (obj δ 1) (obj δ 1)).hom_inv_id
    rw [← h] at h2
    erw [kaufBraided_one_one] at h2
    exact h2
  have h3 : kauf δ a = kauf δ a⁻¹ := by
    have h4 := congrArg (· ≫ kauf δ a⁻¹) h1
    simp only [Category.assoc, kauf_comp_kauf_inv a hδ, Category.comp_id, Category.id_comp] at h4
    exact h4
  have hc : ∀ b : Rˣ, (kauf δ b : TLDiagram 2 2 → R) (TLDiagram.id 2) = b := fun b => by
    have hU : (Uh (δ := δ) 2 0 (by omega) : TLDiagram 2 2 → R) (TLDiagram.id 2) = 0 := by
      have hd : TLDiagram.id 2 ≠ U 2 0 (by decide) := by decide
      exact if_neg hd
    have hI : (𝟙 (obj δ 2) : TLDiagram 2 2 → R) (TLDiagram.id 2) = 1 := by rw [id_eq_dg, dg_apply, if_pos rfl]
    change (b : R) * (𝟙 (obj δ 2) : TLDiagram 2 2 → R) (TLDiagram.id 2) +
      ((b⁻¹ : Rˣ) : R) * (Uh (δ := δ) 2 0 (by omega) : TLDiagram 2 2 → R) (TLDiagram.id 2) = b
    rw [hU, hI, mul_one, mul_zero, add_zero]
  have h5 : (a : R) = ((a⁻¹ : Rˣ) : R) := (hc a).symm.trans ((congrFun h3 _).trans (hc a⁻¹))
  exact ha (by rw [sq]; nth_rw 2 [h5]; exact a.mul_inv)

/-- **The two crossings differ** if `a² ≠ 1`. -/
theorem chiral_strandTL (a : Rˣ) (ha : (a : R) ^ 2 ≠ 1) (Q : QuantumObservableUniverse.{u, v, w} R) :
    ((strandTL a).extendQ Q).TwoStrandChiral := by
  letI := (strandTL a).cat
  haveI : (strandTL a).fibre.Faithful := inferInstanceAs (strandFibre a rfl).Faithful
  exact (strandTL a).twoStrandChiral_extendQ Q (braiding_ne_inv a rfl ha)

theorem braiding_eq_inv (a : Rˣ) {δ : R} (hδ : δ = -((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2)) (ha : (a : R) ^ 2 = 1) :
    letI := kaufBraided a hδ
    (β_ (obj δ 1) (obj δ 1)).hom = (β_ (obj δ 1) (obj δ 1)).inv := by
  letI := kaufBraided a hδ
  have ha' : a⁻¹ = a := inv_eq_of_mul_eq_one_left (Units.ext (by rw [Units.val_mul, Units.val_one, ← sq, ha]))
  have h := kauf_comp_kauf_inv a hδ
  rw [ha'] at h
  have h2 : (β_ (obj δ 1) (obj δ 1)).hom ≫ (β_ (obj δ 1) (obj δ 1)).hom = 𝟙 _ := by
    erw [kaufBraided_one_one]
    exact h
  rw [← cancel_epi (β_ (obj δ 1) (obj δ 1)).hom, Iso.hom_inv_id, h2]

/-- **The two crossings differ exactly if `a² ≠ 1`.** -/
theorem chiral_strandTL_iff (a : Rˣ) (Q : QuantumObservableUniverse.{u, v, w} R) :
    ((strandTL a).extendQ Q).TwoStrandChiral ↔ (a : R) ^ 2 ≠ 1 := by
  refine ⟨fun hχ ha => hχ ?_, fun ha => chiral_strandTL a ha Q⟩
  letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst; letI := Q.fibreMonoidal
  letI := Q.fibreAdditive; letI := Q.fibreLinear; letI := Q.braidedInst
  haveI := Q.fibreFaithful
  haveI := monoidalPreadditive_of_faithful Q.fibreFunctor
  haveI := monoidalLinearOfFaithful (R := R) Q.fibreFunctor
  exact congrArg _ ((strandTL a).braiding_eq_inv_strand Q.C (braiding_eq_inv a rfl ha))

/-- The square of the loop value minus four is a unit times the square of `a⁴ - 1`. -/
theorem loop_sq_sub_four (a : Rˣ) :
    (-((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2)) ^ 2 - 4 = ((a⁻¹ : Rˣ) : R) ^ 4 * ((a : R) ^ 4 - 1) ^ 2 := by
  have h := a.mul_inv
  have h1 : ((a⁻¹ : Rˣ) : R) ^ 4 * ((a : R) ^ 4 - 1) ^ 2 =
      ((a : R) ^ 2 * ((a : R) * ((a⁻¹ : Rˣ) : R)) ^ 2 - ((a⁻¹ : Rˣ) : R) ^ 2) ^ 2 := by ring
  have h2 : (-((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2)) ^ 2 - 4 =
      ((a : R) ^ 2 - ((a⁻¹ : Rˣ) : R) ^ 2) ^ 2 + 4 * (((a : R) * ((a⁻¹ : Rˣ) : R)) ^ 2 - 1) := by ring
  rw [h1, h2, h]
  ring

theorem loop_nonZeroDivisor_iff (a : Rˣ) : (-((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2)) ^ 2 - 4 ∈ nonZeroDivisors R ↔
    (a : R) ^ 4 - 1 ∈ nonZeroDivisors R := by
  rw [loop_sq_sub_four, mul_mem_nonZeroDivisors, sq, mul_mem_nonZeroDivisors, and_self]
  exact and_iff_right ((a⁻¹).isUnit.pow 4).mem_nonZeroDivisors

/-- **A universe for every unit.** Over `R` with a quantum observable universe, a unit `a` such that `a⁴ - 1` is not a zero divisor
and `R` is not zero gives a quantum observable universe with two different crossings, a fundamental module that is free of rank
two, and a loop value `d` such that `d² - 4` is not a zero divisor. -/
theorem exists_universe_loopScalar [Nontrivial R] (a : Rˣ) (ha : (a : R) ^ 4 - 1 ∈ nonZeroDivisors R)
    (Q : QuantumObservableUniverse.{u, v, w} R) :
    ∃ P : QuantumObservableUniverse.{u, max w v, w} R, P.TwoStrandChiral ∧
      P.loopScalar = -((a : R) ^ 2 + ((a⁻¹ : Rˣ) : R) ^ 2) ∧ P.loopScalar ^ 2 - 4 ∈ nonZeroDivisors R ∧
      letI := P.catInst; Nonempty (Module.Basis (Fin 2) R (P.fibreFunctor.obj P.fundamentalObj)) := by
  have hl := loopScalar_strandTL a Q
  refine ⟨(strandTL a).extendQ Q, chiral_strandTL a (fun h => ?_) Q, hl, ?_, ?_⟩
  · have h1 : (a : R) ^ 4 - 1 = 0 := by linear_combination ((a : R) ^ 2 + 1) * h
    exact zero_ne_one ((mem_nonZeroDivisors_iff_right.1 ha 1 (by rw [h1, mul_zero])).symm)
  · rw [hl, loop_sq_sub_four]
    exact mul_mem ((a⁻¹).isUnit.pow 4).mem_nonZeroDivisors (pow_mem ha 2)
  · letI := Q.catInst; letI := Q.monInst; letI := Q.preInst; letI := Q.linInst; letI := Q.fibreMonoidal
    letI := Q.fibreAdditive; letI := Q.fibreLinear
    haveI := Q.fibreFaithful
    haveI := monoidalPreadditive_of_faithful Q.fibreFunctor
    haveI := monoidalLinearOfFaithful (R := R) Q.fibreFunctor
    exact ⟨(strandTL a).strandBasis Q.C Q.fibreFunctor⟩

end TemperleyLieb

end QOU
