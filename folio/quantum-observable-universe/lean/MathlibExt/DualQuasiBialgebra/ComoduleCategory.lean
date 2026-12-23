import MathlibExt.DualQuasiBialgebra.ComeasuringCoaction
import MathlibExt.DualQuasiBialgebra.ComoduleTensor
import Mathlib.CategoryTheory.Monoidal.Braided.Basic

/-!
# The monoidal category of comodules over a dual quasi-bialgebra

The right comodules over a dual quasi-bialgebra `Q` form a monoidal category whose associator is given
by the 3-cocycle. A dual quasitriangular structure makes it braided, and symmetric if
`𝓡(b₁, a₁) 𝓡(a₂, b₂) = ε(a) ε(b)`. For the monoid algebra of a commutative monoid `G` with the
coboundary of a 2-cochain `F` this is the symmetric monoidal category of `G`-graded modules of
Proposition 2.5, where `R_F[G]` is commutative.

Reference: H. Albuquerque, S. Majid, *Quasialgebra structure of the octonions*, section 2
(arXiv:math/9802116).
-/

set_option autoImplicit false

universe u w

open TensorProduct CategoryTheory

namespace DualQuasiBialgebra

variable {R : Type u} {H : Type w} [CommRing R] [AddCommGroup H] [Module R H] [Coalgebra R H]

/-- The right comodules over a dual quasi-bialgebra. -/
structure Comod (Q : DualQuasiBialgebra R H) where
  /-- The underlying module. -/
  carrier : Type u
  [addCommGroup : AddCommGroup carrier]
  [module : Module R carrier]
  /-- The coaction. -/
  coaction : Coaction R H carrier

namespace Comod

variable {Q : DualQuasiBialgebra R H}

attribute [instance] addCommGroup module

/-- A map of comodules. -/
@[ext] structure Hom (X Y : Comod Q) where
  /-- The linear map. -/
  lin : X.carrier →ₗ[R] Y.carrier
  covariant : X.coaction.Covariant Y.coaction lin (CoalgHom.id R H)

instance : Category.{u} (Comod Q) where
  Hom := Hom
  id X := ⟨LinearMap.id, X.coaction.covariant_id⟩
  comp f g := ⟨g.lin ∘ₗ f.lin, f.covariant.trans g.covariant⟩
  id_comp _ := rfl
  comp_id _ := rfl
  assoc _ _ _ := rfl

@[ext] theorem hom_ext {X Y : Comod Q} {f g : X ⟶ Y} (h : ∀ x, f.lin x = g.lin x) : f = g :=
  Hom.ext (LinearMap.ext h)

@[simp] theorem id_lin (X : Comod Q) : (𝟙 X : X ⟶ X).lin = LinearMap.id := rfl
@[simp] theorem comp_lin {X Y Z : Comod Q} (f : X ⟶ Y) (g : Y ⟶ Z) :
    (f ≫ g).lin = g.lin ∘ₗ f.lin := rfl

/-- An isomorphism from a covariant linear equivalence. -/
def isoMk {X Y : Comod Q} (e : X.carrier ≃ₗ[R] Y.carrier)
    (h : X.coaction.Covariant Y.coaction e.toLinearMap (CoalgHom.id R H)) : X ≅ Y where
  hom := ⟨e.toLinearMap, h⟩
  inv := ⟨e.symm.toLinearMap, h.symm⟩
  hom_inv_id := hom_ext e.symm_apply_apply
  inv_hom_id := hom_ext e.apply_symm_apply

/-- The tensor product of two maps of comodules. -/
noncomputable def tensorMap {X X' Y Y' : Comod Q} (f : X ⟶ X') (g : Y ⟶ Y') :
    Hom (Q := Q) ⟨X.carrier ⊗[R] Y.carrier, tens Q X.coaction Y.coaction⟩
      ⟨X'.carrier ⊗[R] Y'.carrier, tens Q X'.coaction Y'.coaction⟩ :=
  ⟨TensorProduct.map f.lin g.lin, (f.covariant.tensor g.covariant).push
    (hom_ext₂ fun _ _ => rfl)⟩

noncomputable instance : MonoidalCategoryStruct (Comod Q) where
  tensorObj X Y := ⟨X.carrier ⊗[R] Y.carrier, tens Q X.coaction Y.coaction⟩
  whiskerLeft X _ _ f := tensorMap (𝟙 X) f
  whiskerRight f Y := tensorMap f (𝟙 Y)
  tensorHom f g := tensorMap f g
  tensorUnit := ⟨R, unitCoaction Q⟩
  associator X Y Z := isoMk (assocEquiv Q X.coaction Y.coaction Z.coaction)
    (covariant_assocEquiv Q _ _ _)
  leftUnitor X := isoMk (TensorProduct.lid R X.carrier) (covariant_lid Q _)
  rightUnitor X := isoMk (TensorProduct.rid R X.carrier) (covariant_rid Q _)

/-- The associator is natural. -/
theorem assocEquiv_naturality {X X' Y Y' Z Z' : Comod Q} (f : X ⟶ X') (g : Y ⟶ Y') (h : Z ⟶ Z')
    (t : (X.carrier ⊗[R] Y.carrier) ⊗[R] Z.carrier) :
    assocEquiv Q X'.coaction Y'.coaction Z'.coaction
      (TensorProduct.map (TensorProduct.map f.lin g.lin) h.lin t) =
      TensorProduct.map f.lin (TensorProduct.map g.lin h.lin)
        (assocEquiv Q X.coaction Y.coaction Z.coaction t) := by
  obtain ⟨x, rfl⟩ := (TensorProduct.assoc R _ _ _).symm.surjective t
  have e : TensorProduct.map (TensorProduct.map f.lin g.lin) h.lin
      ((TensorProduct.assoc R _ _ _).symm x) = (TensorProduct.assoc R _ _ _).symm
        (TensorProduct.map f.lin (TensorProduct.map g.lin h.lin) x) := LinearMap.congr_fun
    (f := TensorProduct.map (TensorProduct.map f.lin g.lin) h.lin ∘ₗ
      (TensorProduct.assoc R _ _ _).symm.toLinearMap)
    (g := (TensorProduct.assoc R _ _ _).symm.toLinearMap ∘ₗ
      TensorProduct.map f.lin (TensorProduct.map g.lin h.lin))
    (TensorProduct.ext_threefold' fun _ _ _ => rfl) x
  have e' : tmap (CoalgHom.id R H) (tmap (CoalgHom.id R H) (CoalgHom.id R H)) =
      CoalgHom.id R (H ⊗[R] (H ⊗[R] H)) := hom_ext₃ fun _ _ _ => rfl
  have h1 := (f.covariant.tensor (g.covariant.tensor h.covariant)).map_act Q.φ.1 x
  rw [e'] at h1
  rw [e, assocEquiv_symm_apply, assocEquiv_symm_apply]
  exact h1.symm

/-- **The comodules over a dual quasi-bialgebra form a monoidal category**, with associator
`(v ⊗ w) ⊗ u ↦ v₀ ⊗ (w₀ ⊗ u₀) φ(v₁, w₁, u₁)`. -/
noncomputable instance : MonoidalCategory (Comod Q) := .ofTensorHom
  (id_tensorHom_id := fun X Y => hom_ext fun x => LinearMap.congr_fun TensorProduct.map_id x)
  (tensorHom_comp_tensorHom := fun f g f' g' => hom_ext fun x => map_map_apply _ _ _ _ x)
  (associator_naturality := fun f g h => hom_ext fun x => assocEquiv_naturality f g h x)
  (leftUnitor_naturality := fun f => hom_ext fun x => LinearMap.congr_fun
    (TensorProduct.ext' fun r x => (map_smul f.lin r x).symm) x)
  (rightUnitor_naturality := fun f => hom_ext fun x => LinearMap.congr_fun
    (TensorProduct.ext' fun x r => (map_smul f.lin r x).symm) x)
  (pentagon := fun X Y Z W => hom_ext fun x =>
    pentagon Q X.coaction Y.coaction Z.coaction W.coaction x)
  (triangle := fun X Y => hom_ext fun x => triangle Q X.coaction Y.coaction x)

/-- The braiding is natural. -/
theorem braidEquiv_naturality (T : Quasitriangular Q) {X X' Y Y' : Comod Q} (f : X ⟶ X')
    (g : Y ⟶ Y') (t : X.carrier ⊗[R] Y.carrier) :
    braidEquiv X'.coaction Y'.coaction T (TensorProduct.map f.lin g.lin t) =
      TensorProduct.map g.lin f.lin (braidEquiv X.coaction Y.coaction T t) := by
  have e' : tmap (CoalgHom.id R H) (CoalgHom.id R H) = CoalgHom.id R (H ⊗[R] H) :=
    hom_ext₂ fun _ _ => rfl
  have h1 := (f.covariant.tensor g.covariant).map_act T.r.1 t
  rw [e'] at h1
  rw [braidEquiv_apply, braidEquiv_apply, TensorProduct.map_comm]
  exact congrArg _ h1.symm

/-- A dual quasitriangular structure makes the category of comodules braided. -/
@[reducible] noncomputable def braided (T : Quasitriangular Q) : BraidedCategory (Comod Q) where
  braiding X Y := isoMk (braidEquiv X.coaction Y.coaction T) (covariant_braidEquiv _ _ T)
  braiding_naturality_right X _ _ f := hom_ext fun x => braidEquiv_naturality T (𝟙 X) f x
  braiding_naturality_left f Z := hom_ext fun x => braidEquiv_naturality T f (𝟙 Z) x
  hexagon_forward X Y Z := hom_ext fun x =>
    hexagon_forward X.coaction Y.coaction Z.coaction T x
  hexagon_reverse X Y Z := hom_ext fun x =>
    hexagon_reverse X.coaction Y.coaction Z.coaction T x

/-- The category of comodules is symmetric if `𝓡(b₁, a₁) 𝓡(a₂, b₂) = ε(a) ε(b)`. -/
@[reducible] noncomputable def symmetric (T : Quasitriangular Q)
    (hT : pullUnits (swap R H H) T.r * T.r = 1) : SymmetricCategory (Comod Q) where
  __ := braided T
  symmetry X Y := hom_ext fun x => braidEquiv_braidEquiv X.coaction Y.coaction T hT x

end Comod

/-- **Albuquerque–Majid, Proposition 2.5**: for a commutative monoid `G` and a 2-cochain `F`, the
`G`-graded modules, that is the comodules over `(R[G], ∂F)`, form a symmetric monoidal category with
the braiding `F(x, y) / F(y, x)` on elements of degrees `x`, `y`.

Cited result: arxiv-math-9802116v1#proposition:2.5 -/
noncomputable def gradedSymmetric {G : Type w} [CommMonoid G] (F : UnitCochain G R) :
    SymmetricCategory (Comod (ofGroupCocycle (.ofCochain F))) :=
  Comod.symmetric (quasitriangularOfGroup (.ofCochain F)) <| Units.ext <|
    functional_ext₂ fun x y => by
      change (pull (swap R _ _) (units₂ F.braid).1 * (units₂ F.braid).1) (δ R x ⊗ₜ δ R y) = _
      rw [(groupLike₂ x y).mul_apply, pull_apply, swap_tmul, units₂_δ, units₂_δ, ← Units.val_mul,
        F.braid_mul_braid]
      exact (groupLike₂ x y).2.symm

/-- **Proposition 2.5**: `R_F[G]`, graded by `G`, is commutative for this braiding: `a b = m(Ψ(a ⊗ b))`. -/
theorem twisted_braided_comm {G : Type*} [CommMonoid G] (F : UnitCochain G R)
    (t : TwistedGroupAlgebra F ⊗[R] TwistedGroupAlgebra F) :
    let ρ := degreeCoaction (Module.Basis.ofRepr (LinearEquiv.refl R (G →₀ R)) :
      Module.Basis G R (TwistedGroupAlgebra F)) id
    LinearMap.mul' R (TwistedGroupAlgebra F)
      (braidEquiv ρ ρ (quasitriangularOfGroup (.ofCochain F)) t) = LinearMap.mul' R _ t := by
  intro ρ
  let b : Module.Basis G R (TwistedGroupAlgebra F) := .ofRepr (LinearEquiv.refl R (G →₀ R))
  refine LinearMap.congr_fun (f := LinearMap.mul' R (TwistedGroupAlgebra F) ∘ₗ
      (braidEquiv ρ ρ (quasitriangularOfGroup (.ofCochain F))).toLinearMap)
    (g := LinearMap.mul' R (TwistedGroupAlgebra F)) ((b.tensorProduct b).ext fun p => ?_) t
  obtain ⟨x, y⟩ := p
  rw [Module.Basis.tensorProduct_apply, LinearMap.comp_apply, LinearEquiv.coe_coe, braidEquiv_apply]
  have hb : ∀ x, b x = TwistedGroupAlgebra.of F x 1 := fun _ => rfl
  have hρ : ∀ x, ρ.ρ (b x) = b x ⊗ₜ δ R x := fun x => b.constr_basis R _ x
  have h1 : (ρ.tensor ρ).act (units₂ F.braid).1 (b x ⊗ₜ b y) =
      (F.braid x y : R) • (b x ⊗ₜ[R] b y) := by
    rw [Coaction.act_apply, Coaction.tensor_ρ_tmul, hρ, hρ]
    change (units₂ F.braid).1 (δ R x ⊗ₜ δ R y) • (b x ⊗ₜ[R] b y) = _
    rw [units₂_δ]
  refine (congrArg (fun u => LinearMap.mul' R (TwistedGroupAlgebra F)
    (TensorProduct.comm R _ _ u)) h1).trans ?_
  rw [map_smul, map_smul]
  change (F.braid x y : R) • (b y * b x) = b x * b y
  rw [hb, hb, TwistedGroupAlgebra.of_mul_of, TwistedGroupAlgebra.of_mul_of, TwistedGroupAlgebra.smul_of,
    mul_comm y x, ← F.braid_mul x y, Units.val_mul]
  simp

end DualQuasiBialgebra
