import MathlibExt.LinearTensorFibre
import MathlibExt.LinearTensorUnit
import MathlibExt.VacuumSnake
import Mathlib.Algebra.Category.ModuleCat.EpiMono

/-!
# An object with a cup and a cap in the tensor product of two linear categories

A strand category over a commutative ring `R` (`StrandCategory`) is a balanced rigid linear monoidal category with a monoidal
functor to the `R`-modules, an object `V` whose module has rank one or two, and a cup and a cap for `V`. For a linear monoidal
category `D` the pair of `V` and the unit object of `D` is the object `strand` of the tensor product of the two categories. This
file carries the cup, the cap, the snake identities, the twist and the crossing of `V` over to it.
-/

set_option autoImplicit false

namespace MathlibExt

open CategoryTheory MonoidalCategory LinTensor FibreLoopScalar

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

theorem unit_braiding {C : Type u'} [Category.{v'} C] [MonoidalCategory C] [BraidedCategory C] : (β_ (𝟙_ C) (𝟙_ C)).hom = 𝟙 _ := by
  rw [braiding_tensorUnit_left, unitors_equal, Iso.hom_inv_id]

/-- Tensoring with an object that is isomorphic to the unit object is faithful. -/
theorem whiskerRight_cancel {E : Type u} [Category.{v} E] [MonoidalCategory E] {X Y Z : E} (e : Z ≅ 𝟙_ E) {f g : X ⟶ Y}
    (h : f ▷ Z = g ▷ Z) : f = g := by
  have h1 : f ▷ 𝟙_ E = g ▷ 𝟙_ E := by
    rw [← cancel_epi (X ◁ e.hom), whisker_exchange, whisker_exchange, h]
  rwa [whiskerRight_id, whiskerRight_id, cancel_epi, cancel_mono] at h1

namespace StrandCategory

attribute [local instance] cat mon pre lin monPre monLin braided balanced rigid fibreMon fibreAdd fibreLin

variable {R : Type w} [CommRing R] (S : StrandCategory.{u', v', w} R)

theorem freeHoms : FreeHoms R S.C := fun X Y => by
  obtain ⟨ι, h, B, _⟩ := S.independent X Y
  exact ⟨ι, h, ⟨B⟩⟩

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

/-- The form is an epimorphism. -/
theorem epi_cap' (D : Type u) [Category.{v} D] [Preadditive D] [Linear R D] [MonoidalCategory D] [MonoidalPreadditive D]
    [MonoidalLinear R D] (G : D ⥤ ModuleCat.{w} R) [G.Monoidal] [G.Additive] [G.Linear R] [G.Faithful] : Epi (S.cap' D) := by
  haveI := fibre_faithful S.fibre G S.independent
  refine (LinTensor.fibre S.fibre G).epi_of_epi_map ?_
  have h := VacuumAlgebra.surjective_of_snake (S.strandBasis D G) _ _
    (snake_transport (LinTensor.fibre S.fibre G) _ _ (S.snake_left' D)) S.rank_pos
  haveI := (ModuleCat.epi_iff_surjective _).2 h
  haveI := epi_of_epi (Functor.LaxMonoidal.μ (LinTensor.fibre S.fibre G) (S.strand D) (S.strand D))
    ((LinTensor.fibre S.fibre G).map (S.cap' D) ≫ Functor.OplaxMonoidal.η _)
  have h1 := epi_comp ((LinTensor.fibre S.fibre G).map (S.cap' D) ≫ Functor.OplaxMonoidal.η _)
    (Functor.LaxMonoidal.ε (LinTensor.fibre S.fibre G))
  rwa [Category.assoc, Functor.Monoidal.η_ε, Category.comp_id] at h1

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
    (by simp [braiding_tensorUnit_right, braiding_tensorUnit_left]) (by simp [braiding_tensorUnit_right, braiding_tensorUnit_left])

end StrandCategory

end MathlibExt
