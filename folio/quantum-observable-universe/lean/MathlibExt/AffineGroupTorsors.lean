import MathlibExt.AffineGroupPoints
import MathlibExt.CocycleTorsor
import Mathlib.Algebra.Category.CommAlgCat.Basic

/-!
# Torsors under an affine group scheme from Čech cocycles (layer L3)

Layer L3 of the group-scheme infrastructure plan
(`docs/audits/2026-12-05-group-scheme-infrastructure-inventory-and-plan.md`).

Let `H` be a commutative Hopf algebra over `R` and `X : Cᵒᵖ ⥤ CommAlgCat R` a presheaf of
`R`-algebras on a small site (for instance the structure presheaf of a small site of affine
schemes). The functor of points of `Spec H` along `X` is

`ptsPresheaf H X : Cᵒᵖ ⥤ Type w`,  `T ↦ Pts R H (X T)`,

with the convolution group law of `AffineGroupPoints`. This file shows it is a presheaf of groups
(`isPresheafOfGroups_ptsPresheaf`) and applies the effective-descent theorem
`StackGerbe.cocycleTorsor` to it: **a Čech 1-cocycle with values in `G(X)` glues to a `G`-torsor**
(`ptsCocycleTorsor`), and over each `U i` the torsor has the canonical section whose transition
functions are the cocycle (`ptsCocycleSection_transition`).

Honest scope: the descent theorem needs `ptsPresheaf H X` to be a `J`-sheaf. That is a
hypothesis here (for `H` of finite type over `R` it is the fpqc sheaf property of representable
functors, not in Mathlib). Nothing is assumed beyond it; no instance of the sheaf property is
claimed.

`gm_natural`: the identification `𝔾_m(S) ≃* Sˣ` is natural in `S`, so `ptsPresheaf` of
`R[ℤ]` is the units presheaf.

Everything is sorry-free. No empirical input.
-/

universe w

namespace MathlibExt.AffineGroupTorsors

open CategoryTheory Opposite MathlibExt.AffineGroupPoints StackGerbe

variable {R : Type w} [CommRing R] {H : Type w} [CommRing H] [HopfAlgebra R H]
variable {C : Type w} [Category.{w} C]

variable (H) in
/-- The functor of points of `Spec H` along a presheaf of `R`-algebras `X`. -/
noncomputable def ptsPresheaf (X : Cᵒᵖ ⥤ CommAlgCat.{w} R) : Cᵒᵖ ⥤ Type w where
  obj T := Pts R H (X.obj T)
  map f := TypeCat.ofHom (Pts.map (X.map f).hom : Pts R H _ →* Pts R H _)
  map_id T := by
    ext a
    have : (X.map (𝟙 T)).hom = AlgHom.id R _ := by simp
    show Pts.map (X.map (𝟙 T)).hom a = a
    rw [this]; exact Pts.map_id a
  map_comp f g := by
    ext a
    show Pts.map (X.map (f ≫ g)).hom a = Pts.map (X.map g).hom (Pts.map (X.map f).hom a)
    rw [X.map_comp]
    exact Pts.map_comp _ _ a

variable (X : Cᵒᵖ ⥤ CommAlgCat.{w} R)

noncomputable instance (T : Cᵒᵖ) : Group ((ptsPresheaf H X).obj T) :=
  inferInstanceAs (Group (Pts R H (X.obj T)))

lemma ptsPresheaf_map {T T' : Cᵒᵖ} (f : T ⟶ T') (a : (ptsPresheaf H X).obj T) :
    (ptsPresheaf H X).map f a = Pts.map (X.map f).hom a := rfl

theorem isPresheafOfGroups_ptsPresheaf : IsPresheafOfGroups (ptsPresheaf H X) where
  map_mul f a b := (Pts.map (X.map f).hom).map_mul a b
  map_one f := (Pts.map (X.map f).hom).map_one

variable {I : Type w} {U : I → C} {J : GrothendieckTopology C}

/-- **Torsors under `Spec H` from cocycles.** If the functor of points is a `J`-sheaf, a Čech
1-cocycle with values in it glues to a multiplicative torsor. -/
noncomputable def ptsCocycleTorsor (hAs : Presheaf.IsSheaf J (ptsPresheaf H X))
    (hU : ∀ T : C, Sieve.ofObjects U T ∈ J T) (g : TorsCocycle U (ptsPresheaf H X)) :
    MulSheafTorsor J (ptsPresheaf H X) :=
  cocycleTorsor (isPresheafOfGroups_ptsPresheaf X) hAs hU g

/-- Over `U i` the glued torsor has a canonical section; the transition functions are the
cocycle. -/
theorem ptsCocycleSection_transition (g : TorsCocycle U (ptsPresheaf H X)) (i j : I) {V : C}
    (a : V ⟶ U i) (b : V ⟶ U j) :
    ((twistedPresheaf g).map a.op (cocycleSection g i)) =
      (twistedAction g (isPresheafOfGroups_ptsPresheaf X)).smul (op V) (g.ev i j a b)
        ((twistedPresheaf g).map b.op (cocycleSection g j)) :=
  cocycleSection_transition (isPresheafOfGroups_ptsPresheaf X) i j a b

lemma gm_single {S : Type w} [CommRing S] [Algebra R S] (u : Sˣ) (g : Multiplicative ℤ) :
    (gm (R := R) u : Pts R (MonoidAlgebra R (Multiplicative ℤ)) S).toAlgHom
      (MonoidAlgebra.single g 1) = ((u ^ Multiplicative.toAdd g : Sˣ) : S) := by
  rw [gm, MulEquiv.trans_apply, diagonalizable, MulEquiv.coe_mk, Equiv.coe_fn_mk, ofChar_single]
  rfl

/-- **`𝔾_m(S) ≃* Sˣ` is natural in `S`.** -/
theorem gm_natural {S S' : Type w} [CommRing S] [Algebra R S] [CommRing S'] [Algebra R S']
    (φ : S →ₐ[R] S') (u : Sˣ) :
    Pts.map φ (gm (R := R) u) = gm (R := R) (Units.map (φ : S →* S') u) := by
  apply MonoidAlgebra.algHom_ext
  · intro g
    show φ ((gm (R := R) u : Pts R (MonoidAlgebra R (Multiplicative ℤ)) S).toAlgHom
        (MonoidAlgebra.single g 1)) = (gm (R := R) (Units.map (φ : S →* S') u) :
        Pts R (MonoidAlgebra R (Multiplicative ℤ)) S').toAlgHom (MonoidAlgebra.single g 1)
    rw [gm_single, gm_single]
    exact congrArg Units.val (map_zpow (Units.map (φ : S →* S')) u (Multiplicative.toAdd g))
  · exact Subsingleton.elim _ _

end MathlibExt.AffineGroupTorsors

