import MathlibExt.TorsorClassification
import MathlibExt.QuadraticRootTorsor
import Mathlib.Algebra.Category.Ring.Basic

/-!
# The quadratic double cover of a ringed site as a `ℤ/2`-torsor, and its class in `H¹`

Let `O` be a presheaf of commutative rings on a category `C`, and let `δ` be a global section
of `O` (a compatible family `δ_U ∈ O(U)`). Over each `U`, the roots of `q² + δ_U q + 1` in
`O(U)` form the set `QuadRoot δ_U`, and the idempotents of `O(U)` form the group
`IdemGroup (O(U))`, the `O(U)`-points of the constant group `ℤ/2`
(`MathlibExt.QuadraticRootTorsor`). This file makes both into presheaves on `C` and
glues the ring-level action into a presheaf action.

## Main definitions and results

* `idemGrp O` : the presheaf of groups `U ↦ IdemGroup (O(U))`.
* `roots O δ` : the presheaf of roots `U ↦ QuadRoot δ_U`.
* `rootAction O δ` : the action `e • u = u − e(2u + δ)`, natural in `U`.
* `isSheaf_roots`, `isSheaf_idem` : both are sheaves when `O` is.
* `rootTorsor` : where `δ² − 4` is a unit on every `U` and roots exist locally, the roots form
  a multiplicative `idemGrp O`-torsor (`MulSheafTorsor`).
* `rootClass` : its class in Mathlib's Čech `H1 (idemGrp O) U`, for sections over a cover.
* `rootClass_eq_iff` and `rootClass_eq_one_iff` : the class decides the torsor up to
  isomorphism, and it is trivial exactly when the torsor is isomorphic to the trivial one.

Everything is ring-first: no division by `2` and no ordering.

## References

SGA 1, Exp. I; Milne, *Lectures on Étale Cohomology*, §11.

TODO upstream: together with `MathlibExt.TorsorClassification`, a candidate for Mathlib's
`CategoryTheory.Sites` once the torsor API there exists.
-/
-- Ref: [milne2013] §11, torsors under a finite constant group and their classes in H¹

universe w

namespace StackGerbe.QuadraticRoot

open CategoryTheory Opposite PresheafOfGroups MathlibExt.QuadraticRootTorsor

variable {C : Type w} [Category.{w} C] (O : Cᵒᵖ ⥤ CommRingCat.{w})

/-- The presheaf of groups of idempotents, `U ↦ IdemGroup (O(U))`: the constant group `ℤ/2`
evaluated on `O`. -/
def idemGrp : Cᵒᵖ ⥤ GrpCat.{w} where
  obj U := GrpCat.of (IdemGroup (O.obj U))
  map f := GrpCat.ofHom (IdemGroup.map (O.map f).hom)
  map_id U := by
    ext e
    change (O.map (𝟙 U)).hom (e : IdemGroup (O.obj U)).val = (e : IdemGroup (O.obj U)).val
    simp
  map_comp f g := by
    ext e
    change (O.map (f ≫ g)).hom (e : IdemGroup (O.obj _)).val =
      (O.map g).hom ((O.map f).hom (e : IdemGroup (O.obj _)).val)
    simp

/-- A global section of `O`: the coefficient `δ` of the quadratic `q² + δq + 1`. -/
structure DeltaSection where
  /-- The section over each `U`. -/
  val : ∀ U : Cᵒᵖ, O.obj U
  /-- Compatibility with restriction. -/
  map_val : ∀ {U V : Cᵒᵖ} (f : U ⟶ V), (O.map f).hom (val U) = val V

attribute [simp] DeltaSection.map_val

variable {O} (δ : DeltaSection O)

/-- The presheaf of roots of `q² + δq + 1`. -/
def roots : Cᵒᵖ ⥤ Type w where
  obj U := QuadRoot (δ.val U)
  map f := TypeCat.ofHom fun u => ⟨(O.map f).hom u.val, by
    have h := congrArg (O.map f).hom u.isRoot
    simpa only [map_add, map_mul, map_pow, map_one, map_zero, δ.map_val] using h⟩
  map_id U := by
    ext u
    change (O.map (𝟙 U)).hom u.val = u.val
    simp
  map_comp f g := by
    ext u
    change (O.map (f ≫ g)).hom u.val = (O.map g).hom ((O.map f).hom u.val)
    simp

@[simp] theorem roots_map_val {U V : Cᵒᵖ} (f : U ⟶ V) (u : (roots δ).obj U) :
    ((roots δ).map f u).val = (O.map f).hom u.val := rfl

@[simp] theorem idemGrp_map_val {U V : Cᵒᵖ} (f : U ⟶ V)
    (e : ((idemGrp O) ⋙ forget GrpCat).obj U) :
    (((idemGrp O) ⋙ forget GrpCat).map f e : IdemGroup (O.obj V)).val =
      (O.map f).hom (e : IdemGroup (O.obj U)).val := rfl

/-- The action `e • u = u − e(2u + δ)` on sections, natural in `U`. -/
def rootAction : PresheafAction ((idemGrp O) ⋙ forget GrpCat) (roots δ) where
  smul U e u := @HSMul.hSMul (IdemGroup (O.obj U)) (QuadRoot (δ.val U)) (QuadRoot (δ.val U))
    instHSMul e u
  map_smul f e u := by
    apply QuadRoot.ext
    change (O.map f).hom (u.val - (e : IdemGroup (O.obj _)).val * (2 * u.val + δ.val _)) =
      (O.map f).hom u.val - (O.map f).hom (e : IdemGroup (O.obj _)).val *
        (2 * (O.map f).hom u.val + δ.val _)
    simp [map_sub, map_mul, map_add, map_ofNat]

/-- The action is a group action on every `U`. -/
theorem rootAction_isMulAction : (rootAction δ).IsMulAction where
  one_smul U u := one_smul (IdemGroup (O.obj U)) (show QuadRoot (δ.val U) from u)
  mul_smul U a b u := mul_smul (show IdemGroup (O.obj U) from a)
    (show IdemGroup (O.obj U) from b) (show QuadRoot (δ.val U) from u)

/-- **Simple transitivity on every `U`**, where `δ² − 4` is a unit on every `U`. -/
theorem rootAction_isPseudoTorsor (hD : ∀ U : Cᵒᵖ, IsUnit (δ.val U ^ 2 - 4)) :
    (rootAction δ).IsPseudoTorsor :=
  fun U p q => QuadRoot.existsUnique_smul_eq (hD U) (show QuadRoot (δ.val U) from p) q

variable {J : GrothendieckTopology C}

/-- **The roots form a sheaf** when `O` does: a root is a section of `O` cut out by an
equation, and both existence and uniqueness of gluings pass to the solutions. -/
theorem isSheaf_roots (hO : Presheaf.IsSheaf J (O ⋙ forget CommRingCat)) :
    Presheaf.IsSheaf J (roots δ) := by
  rw [isSheaf_iff_isSheaf_of_type]
  have hO' := (isSheaf_iff_isSheaf_of_type J _).mp hO
  intro X S hS x hx
  let y : Presieve.FamilyOfElements (O ⋙ forget CommRingCat) S :=
    fun Y f hf => (x f hf).val
  have hy : y.Compatible := by
    intro Y₁ Y₂ Z g₁ g₂ f₁ f₂ h₁ h₂ comm
    exact congrArg QuadRoot.val (hx g₁ g₂ h₁ h₂ comm)
  obtain ⟨t₀, ht, -⟩ := hO' S hS y hy
  let t : O.obj (op X) := t₀
  have ht' : ∀ ⦃Y : C⦄ (f : Y ⟶ X) (hf : S f), (O.map f.op).hom t = (x f hf).val :=
    fun Y f hf => ht f hf
  have hroot : t ^ 2 + δ.val (op X) * t + 1 = 0 := by
    refine (hO' S hS).isSeparatedFor.ext (fun Y f hf => ?_)
    change (O.map f.op).hom _ = (O.map f.op).hom _
    rw [map_zero]
    simp only [map_add, map_mul, map_pow, map_one, δ.map_val, ht' f hf]
    exact (x f hf).isRoot
  refine ⟨⟨t, hroot⟩, fun Y f hf => QuadRoot.ext (ht' f hf), fun t' ht'' => ?_⟩
  apply QuadRoot.ext
  refine (hO' S hS).isSeparatedFor.ext (fun Y f hf => ?_)
  change (O.map f.op).hom t'.val = (O.map f.op).hom t
  rw [ht' f hf]
  exact congrArg QuadRoot.val (ht'' f hf)

/-- **The idempotents form a sheaf** when `O` does. -/
theorem isSheaf_idem (hO : Presheaf.IsSheaf J (O ⋙ forget CommRingCat)) :
    Presheaf.IsSheaf J ((idemGrp O) ⋙ forget GrpCat) := by
  rw [isSheaf_iff_isSheaf_of_type]
  have hO' := (isSheaf_iff_isSheaf_of_type J _).mp hO
  intro X S hS x hx
  let y : Presieve.FamilyOfElements (O ⋙ forget CommRingCat) S :=
    fun Y f hf => (x f hf : IdemGroup (O.obj (op Y))).val
  have hy : y.Compatible := by
    intro Y₁ Y₂ Z g₁ g₂ f₁ f₂ h₁ h₂ comm
    exact congrArg IdemGroup.val (hx g₁ g₂ h₁ h₂ comm)
  obtain ⟨t₀, ht, -⟩ := hO' S hS y hy
  let t : O.obj (op X) := t₀
  have ht' : ∀ ⦃Y : C⦄ (f : Y ⟶ X) (hf : S f),
      (O.map f.op).hom t = (x f hf : IdemGroup (O.obj (op Y))).val :=
    fun Y f hf => ht f hf
  have hidem : IsIdempotentElem t := by
    refine (hO' S hS).isSeparatedFor.ext (fun Y f hf => ?_)
    change (O.map f.op).hom (t * t) = (O.map f.op).hom t
    rw [map_mul, ht' f hf]
    exact (x f hf : IdemGroup (O.obj (op Y))).prop
  refine ⟨(⟨t, hidem⟩ : IdemGroup (O.obj (op X))),
    fun Y f hf => IdemGroup.ext (ht' f hf), fun t' ht'' => ?_⟩
  apply IdemGroup.ext
  refine (hO' S hS).isSeparatedFor.ext (fun Y f hf => ?_)
  change (O.map f.op).hom (t' : IdemGroup (O.obj (op X))).val = (O.map f.op).hom t
  rw [ht' f hf]
  exact congrArg IdemGroup.val (ht'' f hf)

variable (J)

/-- **The quadratic double cover as a `ℤ/2`-torsor.** Where `O` is a sheaf, `δ² − 4` is a unit
on every `U`, and roots exist locally, the roots of `q² + δq + 1` form a multiplicative torsor
under the idempotents. -/
def rootTorsor (hO : Presheaf.IsSheaf J (O ⋙ forget CommRingCat))
    (hD : ∀ U : Cᵒᵖ, IsUnit (δ.val U ^ 2 - 4)) (hloc : LocallyNonempty J (roots δ)) :
    MulSheafTorsor J ((idemGrp O) ⋙ forget GrpCat) where
  carrier := roots δ
  torsor :=
    { action := rootAction δ
      isSheaf := isSheaf_roots δ hO
      isPseudoTorsor := rootAction_isPseudoTorsor δ hD
      locallyNonempty := hloc }
  isMulAction := rootAction_isMulAction δ

variable {J} {I : Type w} {U : I → C}

/-- **The class of the double cover in `H¹(ℤ/2)`**, computed from a choice of root over each
member of a cover. -/
noncomputable def rootClass (hO : Presheaf.IsSheaf J (O ⋙ forget CommRingCat))
    (hD : ∀ U : Cᵒᵖ, IsUnit (δ.val U ^ 2 - 4)) (hloc : LocallyNonempty J (roots δ))
    (s : ∀ i, (roots δ).obj (op (U i))) : H1 (idemGrp O) U :=
  transitionClass (rootTorsor δ J hO hD hloc) s

/-- **Two quadratic double covers are isomorphic as `ℤ/2`-torsors exactly when their classes
in `H¹` agree.** -/
theorem rootClass_eq_iff (δ' : DeltaSection O) (hO : Presheaf.IsSheaf J (O ⋙ forget CommRingCat))
    (hD : ∀ U : Cᵒᵖ, IsUnit (δ.val U ^ 2 - 4)) (hD' : ∀ U : Cᵒᵖ, IsUnit (δ'.val U ^ 2 - 4))
    (hloc : LocallyNonempty J (roots δ)) (hloc' : LocallyNonempty J (roots δ'))
    (hU : ∀ T : C, Sieve.ofObjects U T ∈ J T)
    (s : ∀ i, (roots δ).obj (op (U i))) (s' : ∀ i, (roots δ').obj (op (U i))) :
    rootClass δ hO hD hloc s = rootClass δ' hO hD' hloc' s' ↔
      Nonempty (TorsorIso (rootTorsor δ J hO hD hloc) (rootTorsor δ' J hO hD' hloc')) :=
  transitionClass_eq_iff (rootTorsor δ J hO hD hloc) hU (Q := rootTorsor δ' J hO hD' hloc') s s'

/-- **The double cover is trivial exactly when its class vanishes.** -/
theorem rootClass_eq_one_iff (hO : Presheaf.IsSheaf J (O ⋙ forget CommRingCat))
    (hD : ∀ U : Cᵒᵖ, IsUnit (δ.val U ^ 2 - 4)) (hloc : LocallyNonempty J (roots δ))
    (hU : ∀ T : C, Sieve.ofObjects U T ∈ J T) (s : ∀ i, (roots δ).obj (op (U i))) :
    rootClass δ hO hD hloc s = 1 ↔
      Nonempty (TorsorIso (rootTorsor δ J hO hD hloc)
        (cocycleTorsor (isPresheafOfGroups_forget (idemGrp O)) (isSheaf_idem hO) hU
          (ofOneCocycle (1 : OneCocycle (idemGrp O) U)))) :=
  transitionClass_eq_one_iff (rootTorsor δ J hO hD hloc) (isSheaf_idem hO) hU s

end StackGerbe.QuadraticRoot
