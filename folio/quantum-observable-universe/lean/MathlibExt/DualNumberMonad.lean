/-
Copyright (c) 2027 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Category.AlgCat.Basic
import Mathlib.Algebra.Category.CommAlgCat.Basic
import Mathlib.Algebra.DualNumber
import Mathlib.RingTheory.TensorProduct.Basic
import MathlibExt.CosimplicialGerbe

/-!
# The dual number monad, and the cosimplicial crossed groupoid of a gerbe

For an algebra `S` over a commutative ring, commutative or not, let `S[ε]` be the dual numbers, with `ε` central and
`ε² = 0`. Then `S ↦ S[ε]` is a monad: the unit is the inclusion of constants, and the multiplication
`S[ε₁, ε₂] → S[ε]` sends both `ε₁` and `ε₂` to `ε`. So the unit inserts a zero tangent vector, and the multiplication
adds two tangent vectors. Setting `ε = 0` is an augmentation.

* `dualMonad`, `dualMonadComm`: the monad on all algebras and on commutative algebras.
* `cosimplicial_crossed_groupoid`: for every functor `𝒢` from algebras to crossed groupoids and every cover, the levels
  `𝒢(S[ε₁, …, εₙ₊₁])` form a cosimplicial object in crossed groupoids, every gerbe at level `0` lifts to all levels
  strictly compatibly, and the strictly compatible lifts are exactly these.
* `unitsFunctor`: an example. For an algebra `A`, commutative or not, the structure group over `S` is the group of
  units of `A ⊗ S`, with the units of `S` as central band. For the `k × k` arrays this is `GL_k`. These units are not
  the points of a quantum group.
-/

set_option autoImplicit false

open CategoryTheory TensorProduct

universe u v u₁ v₁ u₂ v₂ w₂

namespace MathlibExt.DualNumberMonad

section Maps

variable (R : Type u) [CommRing R] {S S' : Type v} [Ring S] [Algebra R S] [Ring S'] [Algebra R S']

/-- The dual numbers of an algebra are an algebra, with `R` acting on both coordinates. The general
instance of Mathlib does not apply twice in a row when `S` is not commutative. -/
@[implicit_reducible] def dualAlgebra (S : Type v) [Ring S] [Algebra R S] : Algebra R (DualNumber S) where
  smul r x := (r • x.fst, r • x.snd)
  algebraMap := (TrivSqZeroExt.inlHom S S).comp (algebraMap R S)
  commutes' r x := TrivSqZeroExt.ext (Algebra.commutes r x.fst) (by
    show algebraMap R S r * x.snd + 0 * x.fst = x.fst * 0 + x.snd * algebraMap R S r
    rw [zero_mul, mul_zero, add_zero, zero_add, Algebra.commutes])
  smul_def' r x := TrivSqZeroExt.ext (Algebra.smul_def r x.fst) (by
    show r • x.snd = algebraMap R S r * x.snd + 0 * x.fst
    rw [zero_mul, add_zero, Algebra.smul_def])

attribute [local instance 2000] dualAlgebra

/-- The inclusion of constants. -/
def unit (S : Type v) [Ring S] [Algebra R S] : S →ₐ[R] DualNumber S :=
  { TrivSqZeroExt.inlHom S S with commutes' := fun _ => rfl }

/-- `ε ↦ 0`. -/
def aug (S : Type v) [Ring S] [Algebra R S] : DualNumber S →ₐ[R] S where
  toFun x := x.fst
  map_one' := rfl
  map_zero' := rfl
  map_add' _ _ := rfl
  map_mul' _ _ := rfl
  commutes' _ := rfl

variable {R}

/-- A map of algebras acts on both coordinates. -/
def map (f : S →ₐ[R] S') : DualNumber S →ₐ[R] DualNumber S' where
  toFun x := (f x.fst, f x.snd)
  map_one' := TrivSqZeroExt.ext (map_one f) (map_zero f)
  map_zero' := TrivSqZeroExt.ext (map_zero f) (map_zero f)
  map_add' x y := TrivSqZeroExt.ext (map_add f _ _) (map_add f _ _)
  map_mul' x y := TrivSqZeroExt.ext (map_mul f _ _) (by
    show f (x.fst * y.snd + x.snd * y.fst) = f x.fst * f y.snd + f x.snd * f y.fst
    rw [map_add, map_mul, map_mul])
  commutes' r := TrivSqZeroExt.ext (f.commutes r) (map_zero f)

variable (R)

/-- `ε₁, ε₂ ↦ ε`: the sum of the two tangent vectors. -/
def add (S : Type v) [Ring S] [Algebra R S] : DualNumber (DualNumber S) →ₐ[R] DualNumber S where
  toFun x := (x.fst.fst, x.fst.snd + x.snd.fst)
  map_one' := TrivSqZeroExt.ext rfl (add_zero (0 : S))
  map_zero' := TrivSqZeroExt.ext rfl (add_zero (0 : S))
  map_add' x y := TrivSqZeroExt.ext rfl (add_add_add_comm x.fst.snd y.fst.snd x.snd.fst y.snd.fst)
  map_mul' x y := TrivSqZeroExt.ext rfl (by
    show (x.fst.fst * y.fst.snd + x.fst.snd * y.fst.fst) + (x.fst.fst * y.snd.fst + x.snd.fst * y.fst.fst) =
      x.fst.fst * (y.fst.snd + y.snd.fst) + (x.fst.snd + x.snd.fst) * y.fst.fst
    rw [mul_add, add_mul, add_add_add_comm])
  commutes' r := TrivSqZeroExt.ext rfl (add_zero (0 : S))

variable {R}

theorem unit_natural (f : S →ₐ[R] S') : (unit R S').comp f = (map f).comp (unit R S) :=
  AlgHom.ext fun _ => TrivSqZeroExt.ext rfl (map_zero f).symm

theorem add_natural (f : S →ₐ[R] S') : (add R S').comp (map (map f)) = (map f).comp (add R S) :=
  AlgHom.ext fun _ => TrivSqZeroExt.ext rfl (map_add f _ _).symm

theorem add_comp_unit : (add R S).comp (unit R (DualNumber S)) = AlgHom.id R _ :=
  AlgHom.ext fun x => TrivSqZeroExt.ext rfl (add_zero x.snd)

theorem add_comp_map_unit : (add R S).comp (map (unit R S)) = AlgHom.id R _ :=
  AlgHom.ext fun x => TrivSqZeroExt.ext rfl (zero_add x.snd)

theorem add_assoc' : (add R S).comp (map (add R S)) = (add R S).comp (add R (DualNumber S)) :=
  AlgHom.ext fun _ => TrivSqZeroExt.ext rfl (add_assoc _ _ _)

end Maps

attribute [local instance 2000] dualAlgebra

variable (R : Type u) [CommRing R]

/-- **The dual number monad on algebras**, commutative or not. -/
def dualMonad : Monad (AlgCat.{v} R) where
  obj S := AlgCat.of R (DualNumber S)
  map f := AlgCat.ofHom (map f.hom)
  map_id _ := rfl
  map_comp _ _ := rfl
  η := { app := fun S => AlgCat.ofHom (unit R S)
         naturality := fun _ _ f => congrArg AlgCat.ofHom (unit_natural f.hom) }
  μ := { app := fun S => AlgCat.ofHom (add R S)
         naturality := fun _ _ f => congrArg AlgCat.ofHom (add_natural f.hom) }
  left_unit _ := congrArg AlgCat.ofHom add_comp_unit
  right_unit _ := congrArg AlgCat.ofHom add_comp_map_unit
  assoc _ := congrArg AlgCat.ofHom add_assoc'

/-- **The dual number monad on commutative algebras.** -/
def dualMonadComm : Monad (CommAlgCat.{v} R) where
  obj S := CommAlgCat.of R (DualNumber S)
  map f := CommAlgCat.ofHom (map f.hom)
  map_id _ := rfl
  map_comp _ _ := rfl
  η := { app := fun S => CommAlgCat.ofHom (unit R S)
         naturality := fun _ _ f => congrArg CommAlgCat.ofHom (unit_natural f.hom) }
  μ := { app := fun S => CommAlgCat.ofHom (add R S)
         naturality := fun _ _ f => congrArg CommAlgCat.ofHom (add_natural f.hom) }
  left_unit _ := congrArg CommAlgCat.ofHom add_comp_unit
  right_unit _ := congrArg CommAlgCat.ofHom add_comp_map_unit
  assoc _ := congrArg CommAlgCat.ofHom add_assoc'

/-- The augmentation `ε ↦ 0`. -/
def dualAug : (dualMonad.{u, v} R).toFunctor ⟶ 𝟭 _ where
  app S := AlgCat.ofHom (aug R S)
  naturality _ _ _ := rfl

/-- The augmentation `ε ↦ 0`, for commutative algebras. -/
def dualAugComm : (dualMonadComm.{u, v} R).toFunctor ⟶ 𝟭 _ where
  app S := CommAlgCat.ofHom (aug R S)
  naturality _ _ _ := rfl

open CrossedGroupoid

/-- The statement of the cosimplicial crossed groupoid for a monad, a functor to crossed groupoids and a cover:
the levels satisfy the cosimplicial identities and have a coaugmentation, every descent datum lifts, and strict lifts are unique. -/
def HasCosimplicialGerbes {𝒮 : Type u₁} [Category.{v₁} 𝒮] (M : Monad 𝒮) (𝒢 : 𝒮 ⥤ CrossedGroupoid.{u₂, v₂, w₂})
    (K : SimplexCategory ⥤ 𝒮) : Prop :=
  CosimplicialIdentities (fun n => (levels 𝒢 K).obj (M.iter (n + 1)))
      (fun n i => (levels 𝒢 K).map (M.coface (n + 1) i)) (fun n j => (levels 𝒢 K).map (M.codegen n j)) ∧
  (levels 𝒢 K).map (M.coface 0 0) ≫ (levels 𝒢 K).map (M.coface 1 0) =
      (levels 𝒢 K).map (M.coface 0 0) ≫ (levels 𝒢 K).map (M.coface 1 1) ∧
  (∀ d : Descent simplexFaces ((levels 𝒢 K).obj (M.iter 0)),
    ∃ dn : ∀ n, Descent simplexFaces ((levels 𝒢 K).obj (M.iter (n + 1))),
      dn 0 = descMap ((levels 𝒢 K).map (M.coface 0 0)) d ∧
      (∀ n i, i ≤ n + 1 → descMap ((levels 𝒢 K).map (M.coface (n + 1) i)) (dn n) = dn (n + 1)) ∧
      ∀ n j, j ≤ n → descMap ((levels 𝒢 K).map (M.codegen n j)) (dn (n + 1)) = dn n) ∧
  ∀ dn : ∀ n, Descent simplexFaces ((levels 𝒢 K).obj (M.iter (n + 1))),
    (∀ n i, i ≤ n + 1 → descMap ((levels 𝒢 K).map (M.coface (n + 1) i)) (dn n) = dn (n + 1)) →
    ∃! d : Descent simplexFaces ((levels 𝒢 K).obj (M.iter 0)),
      ∀ n, dn n = descMap ((levels 𝒢 K).map (M.const n)) d

/-- The constant map from level `0` equalises the two cofaces. -/
theorem coaugmentation {𝒮 : Type u₁} [Category.{v₁} 𝒮] (M : Monad 𝒮) (𝒢 : 𝒮 ⥤ CrossedGroupoid.{u₂, v₂, w₂})
    (K : SimplexCategory ⥤ 𝒮) :
    (levels 𝒢 K).map (M.coface 0 0) ≫ (levels 𝒢 K).map (M.coface 1 0) =
      (levels 𝒢 K).map (M.coface 0 0) ≫ (levels 𝒢 K).map (M.coface 1 1) := by
  rw [← Functor.map_comp, ← Functor.map_comp, Monad.coface_coface 0 0 0 le_rfl le_rfl]

/-- **The cosimplicial crossed groupoid of a gerbe.** Over every commutative ring `R`, for every functor `𝒢` from
`R`-algebras to crossed groupoids and every cover `K`, and likewise for commutative `R`-algebras: the levels
`𝒢(S[ε₁, …, εₙ₊₁])` are a cosimplicial object in crossed groupoids, and the strictly compatible families of descent
data on them are the constant images of the descent data at level `0`. -/
theorem cosimplicial_crossed_groupoid :
    (∀ (𝒢 : AlgCat.{v} R ⥤ CrossedGroupoid.{u₂, v₂, w₂}) (K : SimplexCategory ⥤ AlgCat.{v} R),
      HasCosimplicialGerbes (dualMonad R) 𝒢 K) ∧
    ∀ (𝒢 : CommAlgCat.{v} R ⥤ CrossedGroupoid.{u₂, v₂, w₂}) (K : SimplexCategory ⥤ CommAlgCat.{v} R),
      HasCosimplicialGerbes (dualMonadComm R) 𝒢 K :=
  ⟨fun 𝒢 K => ⟨levels_cosimplicial _ 𝒢 K, coaugmentation _ 𝒢 K, exists_cosimplicial_lift _ 𝒢 K,
      existsUnique_lift 𝒢 K (dualAug R) fun _ => rfl⟩,
    fun 𝒢 K => ⟨levels_cosimplicial _ 𝒢 K, coaugmentation _ 𝒢 K, exists_cosimplicial_lift _ 𝒢 K,
      existsUnique_lift 𝒢 K (dualAugComm R) fun _ => rfl⟩⟩

section Units

/-- A map of crossed modules is a morphism of their crossed groupoids. -/
def crossedHom {N P N' P' : Type v} [Group N] [Group P] [Group N'] [Group P'] {C : CrossedModuleOn N P}
    {C' : CrossedModuleOn N' P'} (n : N →* N') (p : P →* P') (h₁ : ∀ g a, n (C.act g a) = C'.act (p g) (n a))
    (h₂ : ∀ a, p (C.bd a) = C'.bd (n a)) : ofCrossedModule C ⟶ ofCrossedModule C' :=
  (⟨SingleObj.mapHom _ _ p, fun _ => n, fun g a => h₁ g a, fun a => h₂ a⟩ : CrossedGroupoid.Hom _ _)

theorem crossedHom_eq {N P N' P' : Type v} [Group N] [Group P] [Group N'] [Group P'] {C : CrossedModuleOn N P}
    {C' : CrossedModuleOn N' P'} {n m : N →* N'} {p q : P →* P'} (hn : n = m) (hp : p = q) (h₁ h₂ h₁' h₂') :
    (crossedHom n p h₁ h₂ : ofCrossedModule C ⟶ ofCrossedModule C') = crossedHom m q h₁' h₂' := by
  subst hn hp; rfl

variable (A : Type v) [Ring A] [Algebra R A]

/-- The units of `A ⊗ S` with the units of `S` as central scalars. -/
def unitsCrossedModule (S : Type v) [CommRing S] [Algebra R S] : CrossedModuleOn Sˣ (A ⊗[R] S)ˣ where
  bd := Units.map (Algebra.TensorProduct.includeRight : S →ₐ[R] A ⊗[R] S).toMonoidHom
  act := 1
  equivariant g n := by
    have h : Units.map (Algebra.TensorProduct.includeRight : S →ₐ[R] A ⊗[R] S).toMonoidHom n * g =
        g * Units.map (Algebra.TensorProduct.includeRight : S →ₐ[R] A ⊗[R] S).toMonoidHom n := by
      have k : ∀ t : A ⊗[R] S, (1 : A) ⊗ₜ[R] (n : S) * t = t * (1 : A) ⊗ₜ[R] (n : S) := fun t => by
        induction t using TensorProduct.induction_on with
        | zero => rw [mul_zero, zero_mul]
        | tmul a s => rw [Algebra.TensorProduct.tmul_mul_tmul, Algebra.TensorProduct.tmul_mul_tmul, one_mul, mul_one, mul_comm]
        | add x y hx hy => rw [mul_add, add_mul, hx, hy]
      exact Units.ext (k g)
    rw [← h, mul_inv_cancel_right]; rfl
  peiffer n m := by rw [mul_comm n m, mul_inv_cancel_right]; rfl

/-- A map of algebras `S → S'` acts on the units of `A ⊗ S` and on the units of `S`. -/
def unitsHom {S S' : Type v} [CommRing S] [Algebra R S] [CommRing S'] [Algebra R S'] (f : S →ₐ[R] S') :
    ofCrossedModule (unitsCrossedModule R A S) ⟶ ofCrossedModule (unitsCrossedModule R A S') :=
  crossedHom (C := unitsCrossedModule R A S) (C' := unitsCrossedModule R A S') (Units.map f.toMonoidHom)
    (Units.map (Algebra.TensorProduct.map (AlgHom.id R A) f).toMonoidHom) (fun _ _ => rfl) fun _ => Units.ext rfl

/-- **Example: the structure group of units of an algebra `A`, commutative or not.** -/
def unitsFunctor : CommAlgCat.{v} R ⥤ CrossedGroupoid.{0, v, v} where
  obj S := ofCrossedModule (unitsCrossedModule R A S)
  map f := unitsHom R A f.hom
  map_id S := crossedHom_eq (C := unitsCrossedModule R A S) (C' := unitsCrossedModule R A S)
    (n := Units.map (AlgHom.id R S).toMonoidHom) (m := MonoidHom.id _)
    (p := Units.map (Algebra.TensorProduct.map (AlgHom.id R A) (AlgHom.id R S)).toMonoidHom) (q := MonoidHom.id _) rfl
    (MonoidHom.ext fun g => Units.ext (DFunLike.congr_fun (Algebra.TensorProduct.map_id) (g : A ⊗[R] S)))
    (fun _ _ => rfl) (fun _ => Units.ext rfl) (fun _ _ => rfl) fun _ => rfl
  map_comp {S S' S''} f g := crossedHom_eq (C := unitsCrossedModule R A S) (C' := unitsCrossedModule R A S'')
    (n := Units.map (g.hom.comp f.hom).toMonoidHom)
    (m := (Units.map g.hom.toMonoidHom).comp (Units.map f.hom.toMonoidHom))
    (p := Units.map (Algebra.TensorProduct.map (AlgHom.id R A) (g.hom.comp f.hom)).toMonoidHom)
    (q := (Units.map (Algebra.TensorProduct.map (AlgHom.id R A) g.hom).toMonoidHom).comp
      (Units.map (Algebra.TensorProduct.map (AlgHom.id R A) f.hom).toMonoidHom)) rfl
    (MonoidHom.ext fun u => Units.ext
      (DFunLike.congr_fun (Algebra.TensorProduct.map_id_comp g.hom f.hom) (u : A ⊗[R] S)))
    (fun _ _ => rfl) (fun _ => Units.ext rfl) (fun _ _ => rfl) fun _ => Units.ext rfl

end Units

end MathlibExt.DualNumberMonad
