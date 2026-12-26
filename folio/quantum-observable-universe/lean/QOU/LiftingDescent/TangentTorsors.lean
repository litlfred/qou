/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import MathlibExt.TangentGroupFunctorial
import Mathlib.Algebra.Category.CommAlgCat.Basic
import QOU.Core.Cech.SplitExtension

/-!
# Torsors under a tangent group

`G` is an affine group over a commutative ring `R` with coordinate algebra `A`, a commutative Hopf
algebra, and `TG` is its tangent group, with coordinate algebra `T(A)`. For a presheaf `𝒪` of
commutative `R`-algebras on a topological space, `points A 𝒪` is the presheaf of groups
`V ↦ G(𝒪(V))`. The projection `TG → G`, with its zero section, gives a split extension

`1 → Lie(G)(𝒪) → TG(𝒪) → G(𝒪) → 1`   (`tangentExtension`),

whose kernel is central only when the adjoint action is trivial.

* `exists_tangent_lift`: every 1-cocycle of `G(𝒪)` lifts to a 1-cocycle of `TG(𝒪)`. There is no
  obstruction class, whatever `G` and `𝒪` are.
* `tangent_rel_iff`: if sections of `𝒪` can be averaged over the cover (`LinearContraction`, for
  example by a partition of unity), then two 1-cocycles of `TG(𝒪)` are gauge equivalent exactly
  when their images in `G(𝒪)` are.
* `tangent_map_bijective`: in that case `Ȟ¹(Y, TG(𝒪)) → Ȟ¹(Y, G(𝒪))` is a bijection.
* `tower_map_bijective`: the same for every step of the tower `A₀ = A`, `Aₙ₊₁ = T(Aₙ)`.

No `sorry`, no axiom, no empirical input.

-- Ref: [frenkel1957] non-abelian H¹ (bean qou-plof)
-/

set_option autoImplicit false

universe u w v

namespace QOU.LiftingDescent

open CategoryTheory Opposite TopologicalSpace CentralExtension.Cech CentralExtension.CechGerbe
  MathlibExt.AffineGroupPoints

variable {R : Type v} [CommRing R]

section Presheaves

variable {C : Type*} [Category C] (A : Type w) [CommRing A] [HopfAlgebra R A]
  (𝒪 : Cᵒᵖ ⥤ CommAlgCat.{w} R)

/-- The presheaf of groups `V ↦ G(𝒪(V))`, for `G` the affine group with coordinate algebra `A`. -/
noncomputable def points : Cᵒᵖ ⥤ GrpCat.{w} where
  obj V := GrpCat.of (Pts R A (𝒪.obj V))
  map f := GrpCat.ofHom (Pts.map (𝒪.map f).hom)
  map_id V := GrpCat.hom_ext <| MonoidHom.ext fun (x : Pts R A (𝒪.obj V)) => by
    change Pts.map (𝒪.map (𝟙 V)).hom x = x
    rw [𝒪.map_id]; rfl
  map_comp {V _ _} f g := GrpCat.hom_ext <| MonoidHom.ext fun (x : Pts R A (𝒪.obj V)) => by
    change Pts.map (𝒪.map (f ≫ g)).hom x = _
    rw [𝒪.map_comp]; rfl

/-- The presheaf of additive groups `V ↦ Lie(G)(𝒪(V))`, written multiplicatively. -/
noncomputable def liePoints : Cᵒᵖ ⥤ GrpCat.{w} where
  obj V := GrpCat.of (Multiplicative (HopfPoint.lie R A (𝒪.obj V)))
  map f := GrpCat.ofHom (AddMonoidHom.toMultiplicative
    { toFun := TangentGroup.lieMap (𝒪.map f).hom
      map_zero' := TangentGroup.lie_ext fun _ => map_zero (𝒪.map f).hom
      map_add' := fun v v' => TangentGroup.lie_ext fun _ => map_add (𝒪.map f).hom _ _ })
  map_id V := GrpCat.hom_ext <| MonoidHom.ext fun (x : Multiplicative (HopfPoint.lie R A (𝒪.obj V))) => by
    change Multiplicative.ofAdd (TangentGroup.lieMap (𝒪.map (𝟙 V)).hom x.toAdd) = x
    rw [𝒪.map_id]; rfl
  map_comp {V _ _} f g := GrpCat.hom_ext <| MonoidHom.ext
    fun (x : Multiplicative (HopfPoint.lie R A (𝒪.obj V))) => by
      change Multiplicative.ofAdd (TangentGroup.lieMap (𝒪.map (f ≫ g)).hom x.toAdd) = _
      rw [𝒪.map_comp]; rfl

/-- The projection `TG(𝒪) → G(𝒪)`, the pull-back along `ℓ : A → T(A)`. -/
noncomputable def tangentProj : points (R := R) (TangentAlgebra R A) 𝒪 ⟶ points A 𝒪 where
  app _ := GrpCat.ofHom (Pts.comap (TangentAlgebra.inclHom R A))
  naturality _ _ _ := rfl

/-- The zero section `G(𝒪) → TG(𝒪)`, the pull-back along `r : T(A) → A`. -/
noncomputable def tangentZero : points (R := R) A 𝒪 ⟶ points (TangentAlgebra R A) 𝒪 where
  app _ := GrpCat.ofHom (Pts.comap (TangentAlgebra.retrHom R A))
  naturality _ _ _ := rfl

/-- The inclusion `Lie(G)(𝒪) → TG(𝒪)`, `v ↦ 1 + ε v`. -/
noncomputable def tangentIncl : liePoints (R := R) A 𝒪 ⟶ points (TangentAlgebra R A) 𝒪 where
  app V := GrpCat.ofHom (TangentGroup.lieIncl R A (𝒪.obj V))
  naturality V _ f := GrpCat.hom_ext <| MonoidHom.ext
    fun (x : Multiplicative (HopfPoint.lie R A (𝒪.obj V))) =>
      TangentGroup.lieIncl_natural (𝒪.map f).hom x.toAdd

end Presheaves

variable {X : Type u} [TopologicalSpace X] {I : Type w} {U : I → Opens X}
  (A : Type w) [CommRing A] [HopfAlgebra R A] (𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} R)

/-- **The split extension `1 → Lie(G)(𝒪) → TG(𝒪) → G(𝒪) → 1`.** -/
noncomputable def tangentExtension :
    SplitExtension (liePoints (R := R) A 𝒪) (points (TangentAlgebra R A) 𝒪) (points A 𝒪) where
  ι := tangentIncl A 𝒪
  p := tangentProj A 𝒪
  s := tangentZero A 𝒪
  p_s _ g := TangentGroup.comap_inclHom_comap_retrHom g
  injective _ := TangentGroup.lieIncl_injective
  exact _ F := TangentGroup.comap_inclHom_eq_one_iff F

/-- **Every `G`-torsor lifts to `TG`**, in terms of cocycles: a 1-cocycle of `G(𝒪)` on any family of
open sets is the image of a 1-cocycle of `TG(𝒪)`. -/
theorem exists_tangent_lift (γ : PresheafOfGroups.OneCocycle (points (R := R) A 𝒪) U) :
    ∃ γ' : PresheafOfGroups.OneCocycle (points (TangentAlgebra R A) 𝒪) U,
      mapOneCocycle (tangentProj A 𝒪) γ' = γ :=
  (tangentExtension A 𝒪).exists_lift γ

/-- An average of sections over the pieces `T ∩ Uᵢ`, linear over the sections on `T` and natural in
`T`, for example a sum weighted by a partition of unity. -/
structure LinearContraction (𝒪 : (Opens X)ᵒᵖ ⥤ CommAlgCat.{w} R) (U : I → Opens X) where
  /-- The average. -/
  P (T : Opens X) : (∀ i, 𝒪.obj (op (T ⊓ U i))) →+ 𝒪.obj (op T)
  map_mul (T : Opens X) (b : 𝒪.obj (op T)) (f : ∀ i, 𝒪.obj (op (T ⊓ U i))) :
    P T (fun i => (𝒪.map (homOfLE (inf_le_left : T ⊓ U i ≤ T)).op).hom b * f i) = b * P T f
  map_one (T : Opens X) : P T 1 = 1
  naturality {T T' : Opens X} (φ : T ⟶ T') (f : ∀ i, 𝒪.obj (op (T' ⊓ U i))) :
    (𝒪.map φ.op).hom (P T' f) =
      P T fun i => (𝒪.map (homOfLE (inf_le_inf_right (U i) (leOfHom φ))).op).hom (f i)

variable {A 𝒪}

theorem LinearContraction.restrict (K : LinearContraction 𝒪 U) (T : Opens X) (b : 𝒪.obj (op T)) :
    K.P T (fun i => (𝒪.map (homOfLE (inf_le_left : T ⊓ U i ≤ T)).op).hom b) = b := by
  refine Eq.trans ?_ ((K.map_mul T b 1).trans (by rw [K.map_one, mul_one]))
  exact congrArg (K.P T) (funext fun i => (mul_one _).symm)

variable (A) in
/-- An average of sections of `𝒪` averages tangent vectors. -/
noncomputable def LinearContraction.lie (K : LinearContraction 𝒪 U) :
    Contraction (liePoints (R := R) A 𝒪) U where
  P T f := Multiplicative.ofAdd (TangentGroup.average
    (fun i => (𝒪.map (homOfLE (inf_le_left : T ⊓ U i ≤ T)).op).hom) (K.P T) (K.map_mul T)
      fun i => (f i).toAdd)
  map_mul T f g := congrArg Multiplicative.ofAdd <| TangentGroup.lie_ext fun a =>
    map_add (K.P T) (fun i => (f i).toAdd.1 a) fun i => (g i).toAdd.1 a
  naturality φ f := congrArg Multiplicative.ofAdd <| TangentGroup.lie_ext fun a =>
    K.naturality φ fun i => (f i).toAdd.1 a
  restrict T v := congrArg Multiplicative.ofAdd <| TangentGroup.lie_ext fun a =>
    K.restrict T (v.toAdd.1 a)

theorem LinearContraction.lie_equivariant (K : LinearContraction 𝒪 U) :
    (tangentExtension A 𝒪).Equivariant (K.lie A) := fun T F f f' h =>
  TangentGroup.lieIncl_average _ (K.P T) (K.map_mul T) F (fun i => (f i).toAdd)
    (fun i => (f' i).toAdd) h

/-- Two 1-cocycles of `TG(𝒪)` are gauge equivalent exactly when their images in `G(𝒪)` are. -/
theorem tangent_rel_iff (K : LinearContraction 𝒪 U)
    (γ γ' : PresheafOfGroups.OneCocycle (points (R := R) (TangentAlgebra R A) 𝒪) U) :
    OneCocycleRel γ γ' ↔
      OneCocycleRel (mapOneCocycle (tangentProj A 𝒪) γ) (mapOneCocycle (tangentProj A 𝒪) γ') :=
  SplitExtension.rel_iff K.lie_equivariant γ γ'

variable (A) in
/-- **A `G`-torsor has exactly one lift to `TG`, up to isomorphism**, if sections of `𝒪` can be
averaged over every admissible cover. -/
theorem tangent_map_bijective {Y : Opens X} {Cov : Cover.{w} Y → Prop}
    (K : ∀ 𝒰 : Cover.{w} Y, Cov 𝒰 → Nonempty (LinearContraction 𝒪 𝒰.obj)) :
    Function.Bijective (CechH1.map (Cov := Cov) (tangentProj (R := R) A 𝒪)) :=
  SplitExtension.map_bijective (S := tangentExtension A 𝒪) fun 𝒰 h𝒰 =>
    (K 𝒰 h𝒰).elim fun k => ⟨k.lie A, k.lie_equivariant⟩

/-- **The same at every level of the tower** `A₀ = A`, `Aₙ₊₁ = T(Aₙ)`: a torsor under the group of
level `n` has exactly one lift to level `n + 1`, up to isomorphism. -/
theorem tower_map_bijective (A₀ : TangentAlgebra.CommHopf R) (n : ℕ) {Y : Opens X}
    {Cov : Cover.{w} Y → Prop}
    (K : ∀ 𝒰 : Cover.{w} Y, Cov 𝒰 → Nonempty (LinearContraction 𝒪 𝒰.obj)) :
    Function.Bijective (CechH1.map (Cov := Cov)
      (tangentProj (R := R) (TangentAlgebra.tower A₀ n).carrier 𝒪)) :=
  tangent_map_bijective _ K

variable (A 𝒪) in
/-- **Bundle for `prop:tangent-torsor-lift`** (parts 1–4): (1) the split-extension facts of
`tangentExtension` (the projection splits the zero section, the inclusion of `Lie(G)(𝒪)` is
injective, and its image is the kernel of the projection); (2) every 1-cocycle of `G(𝒪)` lifts;
(3) for every linear contraction, gauge equivalence of `TG(𝒪)`-cocycles is detected in `G(𝒪)`;
(4) the map on `Ȟ¹` is bijective, and so is every step of the tower. -/
theorem tangent_torsor_lift :
    ((∀ (T : (Opens X)ᵒᵖ) (g : (points (R := R) A 𝒪).obj T),
        (tangentProj A 𝒪).app T ((tangentZero A 𝒪).app T g) = g) ∧
      (∀ T : (Opens X)ᵒᵖ, Function.Injective ((tangentIncl (R := R) A 𝒪).app T)) ∧
      (∀ (T : (Opens X)ᵒᵖ) (e : (points (R := R) (TangentAlgebra R A) 𝒪).obj T),
        (tangentProj A 𝒪).app T e = 1 ↔ ∃ v, (tangentIncl A 𝒪).app T v = e)) ∧
    (∀ γ : PresheafOfGroups.OneCocycle (points (R := R) A 𝒪) U,
      ∃ γ' : PresheafOfGroups.OneCocycle (points (TangentAlgebra R A) 𝒪) U,
        mapOneCocycle (tangentProj A 𝒪) γ' = γ) ∧
    (LinearContraction 𝒪 U →
      ∀ γ γ' : PresheafOfGroups.OneCocycle (points (R := R) (TangentAlgebra R A) 𝒪) U,
      OneCocycleRel γ γ' ↔
        OneCocycleRel (mapOneCocycle (tangentProj A 𝒪) γ) (mapOneCocycle (tangentProj A 𝒪) γ')) ∧
    ((∀ {Y : Opens X} {Cov : Cover.{w} Y → Prop},
        (∀ 𝒰 : Cover.{w} Y, Cov 𝒰 → Nonempty (LinearContraction 𝒪 𝒰.obj)) →
        Function.Bijective (CechH1.map (Cov := Cov) (tangentProj (R := R) A 𝒪))) ∧
      (∀ (A₀ : TangentAlgebra.CommHopf R) (n : ℕ) {Y : Opens X} {Cov : Cover.{w} Y → Prop},
        (∀ 𝒰 : Cover.{w} Y, Cov 𝒰 → Nonempty (LinearContraction 𝒪 𝒰.obj)) →
        Function.Bijective (CechH1.map (Cov := Cov)
          (tangentProj (R := R) (TangentAlgebra.tower A₀ n).carrier 𝒪)))) :=
  ⟨⟨(tangentExtension A 𝒪).p_s, (tangentExtension A 𝒪).injective, (tangentExtension A 𝒪).exact⟩,
   exists_tangent_lift A 𝒪,
   fun K γ γ' => tangent_rel_iff K γ γ',
   fun K => tangent_map_bijective A K,
   fun A₀ n _ _ K => tower_map_bijective A₀ n K⟩

end QOU.LiftingDescent
