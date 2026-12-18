/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.TorsorObstruction

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# Čech `H¹` classifies torsors trivialised on a cover

Let `(C, J)` be a small site, `F : Cᵒᵖ ⥤ GrpCat` a presheaf of groups and `U : I → C` a family of
objects covering the final object (`∀ T, Sieve.ofObjects U T ∈ J T`). Mathlib defines the
nonabelian Čech cohomology `PresheafOfGroups.H1 F U` (Frenkel 1957), and its documentation lists
the comparison with torsors as not done. This file does that comparison for torsors that have a
section over each `U i`:

* `transitionClass P s`: the class in `H1 F U` of the transition cocycle of sections `sᵢ`.
* `transitionClass_indep`: it does not depend on the sections.
* `TorsorIso`: an `F`-equivariant natural isomorphism of torsors; `transitionClass_eq_of_iso`:
  isomorphic torsors have the same class.
* `nonempty_torsorIso_of_transitionClass_eq`: **equal classes give isomorphic torsors.** This
  needs no sheaf condition on `F`; it uses the descent isomorphism of `MathlibExt.TorsorDescent`
  and an explicit isomorphism `twistedIsoOfRel` between the torsors glued from two cohomologous
  cocycles.
* `transitionClass_cocycleTorsor`: if `F` is a `J`-sheaf, every class is the class of the torsor
  glued from a representative (`MathlibExt.CocycleTorsor`).
* `torsorClassEquiv`: hence, for a sheaf of groups `F`, isomorphism classes of `F`-torsors with a
  section over each `U i` are in bijection with `H1 F U`.

The convention is the one of `MathlibExt.TorsorDescent`: `gᵢⱼ · sⱼ = sᵢ` on overlaps, and
`α, β` cohomologous means `αᵢ gᵢⱼ = hᵢⱼ αⱼ` (Mathlib's `OneCohomologyRelation`); sections
`s, s'` with `dᵢ · sᵢ = s'ᵢ` give cohomologous cocycles via `α = d`.

Sorry-free and generic over a small site; nothing archimedean.

TODO upstream: `Mathlib.CategoryTheory.Sites.NonabelianCohomology.H1` (the classification item of
its TODO list), together with `StackGerbe`, `CocycleTorsor` and `TorsorDescent`.

## Sources

Giraud, *Cohomologie non abélienne* (1971), III.2.4; Frenkel, *Cohomologie non abélienne et
espaces fibrés* (1957); Stacks Project, Tag 02FN (torsors and `H¹`); Milne, *Étale Cohomology*
(1980), III.4.
-/

-- Ref: [milne2013] §11, principal homogeneous spaces and H¹ (Giraud 1971, III.2.4, not in the bibliography)

set_option autoImplicit false

universe w

namespace StackGerbe

open CategoryTheory Opposite PresheafOfGroups

variable {C : Type w} [Category.{w} C] {I : Type w} {U : I → C}

/-! ### Torsors glued from cohomologous cocycles are isomorphic -/

section Twisted

variable {A : Cᵒᵖ ⥤ Type w} [∀ T : Cᵒᵖ, Group (A.obj T)]

/-- The relation `αᵢ gᵢⱼ = hᵢⱼ αⱼ` between two cocycles (Mathlib's `OneCohomologyRelation`). -/
def CocycleRel (g h : TorsCocycle U A) (α : ∀ i, A.obj (op (U i))) : Prop :=
  ∀ (i j : I) ⦃V : C⦄ (a : V ⟶ U i) (b : V ⟶ U j),
    A.map a.op (α i) * g.ev i j a b = h.ev i j a b * A.map b.op (α j)

variable (hA : IsPresheafOfGroups A) {g h : TorsCocycle U A} {α : ∀ i, A.obj (op (U i))}

/-- Left multiplication by `α` sends twisted sections of `g` to twisted sections of `h`. -/
def twistedSectionRel (hα : CocycleRel g h α) {T : C} (x : TwistedSection g T) :
    TwistedSection h T where
  val i _ k a := A.map a.op (α i) * x.val i k a
  val_precomp i _ _ φ k a := by
    rw [hA.map_mul, x.val_precomp, ← types_comp_apply, ← Functor.map_comp]
    rfl
  val_twist i j _ k a b := by
    rw [x.val_twist i j k a b, ← mul_assoc, hα i j a b, mul_assoc]

/-- The relation, read from right to left, for `α⁻¹`. -/
theorem CocycleRel.symm (hA : IsPresheafOfGroups A) (hα : CocycleRel g h α) : CocycleRel h g (fun i => (α i)⁻¹) := by
  intro i j V a b
  rw [hA.map_inv, hA.map_inv, inv_mul_eq_iff_eq_mul, ← mul_assoc, eq_mul_inv_iff_mul_eq,
    hα i j a b]

theorem twistedSectionRel_val (hα : CocycleRel g h α) {T : C} (x : TwistedSection g T) (i : I)
    {V : C} (k : V ⟶ T) (a : V ⟶ U i) :
    (twistedSectionRel hA hα x).val i k a = A.map a.op (α i) * x.val i k a := rfl

/-- **The torsors glued from two cohomologous cocycles are isomorphic** (as presheaves; the
isomorphism is equivariant, `twistedIsoOfRel_smul`). -/
def twistedIsoOfRel (hα : CocycleRel g h α) : twistedPresheaf g ≅ twistedPresheaf h :=
  NatIso.ofComponents
    (fun T =>
      { hom := twistedSectionRel hA hα
        inv := twistedSectionRel hA (CocycleRel.symm hA hα)
        hom_inv_id := by
          funext x
          refine TwistedSection.ext ?_
          funext i V k a
          change A.map a.op (α i)⁻¹ * (A.map a.op (α i) * x.val i k a) = x.val i k a
          rw [hA.map_inv, inv_mul_cancel_left]
        inv_hom_id := by
          funext x
          refine TwistedSection.ext ?_
          funext i V k a
          change A.map a.op (α i) * (A.map a.op (α i)⁻¹ * x.val i k a) = x.val i k a
          rw [hA.map_inv, mul_inv_cancel_left] })
    (by
      intro T T' f
      funext x
      refine TwistedSection.ext ?_
      funext i V k a
      rfl)

theorem twistedIsoOfRel_smul (hα : CocycleRel g h α) (T : Cᵒᵖ) (c : A.obj T)
    (x : (twistedPresheaf g).obj T) :
    (twistedIsoOfRel hA hα).hom.app T ((twistedAction g hA).smul T c x) =
      (twistedAction h hA).smul T c ((twistedIsoOfRel hA hα).hom.app T x) := by
  refine TwistedSection.ext ?_
  funext i V k a
  change A.map a.op (α i) * (x.val i k a * (A.map k.op c)⁻¹) =
    (A.map a.op (α i) * x.val i k a) * (A.map k.op c)⁻¹
  rw [mul_assoc]

end Twisted

/-! ### Isomorphisms of torsors -/

variable {J : GrothendieckTopology C} {F : Cᵒᵖ ⥤ GrpCat.{w}}

/-- An **isomorphism of multiplicative torsors**: a natural isomorphism of the underlying
presheaves that commutes with the actions. -/
structure TorsorIso (P Q : MulSheafTorsor J (F ⋙ forget GrpCat)) where
  /-- The underlying natural isomorphism. -/
  iso : P.carrier ≅ Q.carrier
  /-- Equivariance. -/
  map_smul : ∀ (T : Cᵒᵖ) (c : (F ⋙ forget GrpCat).obj T) (p : P.carrier.obj T),
    iso.hom.app T (P.torsor.action.smul T c p) = Q.torsor.action.smul T c (iso.hom.app T p)

namespace TorsorIso

/-- The identity isomorphism. -/
def refl (P : MulSheafTorsor J (F ⋙ forget GrpCat)) : TorsorIso P P where
  iso := Iso.refl _
  map_smul _ _ _ := rfl

variable {P Q R : MulSheafTorsor J (F ⋙ forget GrpCat)}

/-- The inverse isomorphism. -/
def symm (e : TorsorIso P Q) : TorsorIso Q P where
  iso := e.iso.symm
  map_smul T c q := by
    apply (show Function.Injective (e.iso.hom.app T) from
      fun x y hxy => by simpa using congrArg (e.iso.inv.app T) hxy)
    change e.iso.hom.app T (e.iso.inv.app T _) = e.iso.hom.app T
      (P.torsor.action.smul T c (e.iso.inv.app T q))
    rw [e.map_smul]
    simp only [Iso.inv_hom_id_app_apply]

/-- Composition of isomorphisms. -/
def trans (e : TorsorIso P Q) (e' : TorsorIso Q R) : TorsorIso P R where
  iso := e.iso ≪≫ e'.iso
  map_smul T c p := by
    change e'.iso.hom.app T (e.iso.hom.app T _) = _
    rw [e.map_smul, e'.map_smul]
    rfl

end TorsorIso

/-- Being isomorphic is an equivalence relation on torsors. -/
theorem torsorIso_equivalence :
    Equivalence (fun P Q : MulSheafTorsor J (F ⋙ forget GrpCat) => Nonempty (TorsorIso P Q)) where
  refl P := ⟨TorsorIso.refl P⟩
  symm := fun ⟨e⟩ => ⟨e.symm⟩
  trans := fun ⟨e⟩ ⟨e'⟩ => ⟨e.trans e'⟩

/-! ### The transition class -/

variable (P : MulSheafTorsor J (F ⋙ forget GrpCat))

/-- **The class in `H¹`** of the transition cocycle of sections `sᵢ ∈ P(U i)`. -/
noncomputable def transitionClass (s : ∀ i, P.carrier.obj (op (U i))) : H1 F U :=
  (toOneCocycle (transition P s)).class

/-- Changing the sections changes the transition cocycle by a coboundary. -/
theorem transition_cocycleRel (s s' : ∀ i, P.carrier.obj (op (U i))) :
    CocycleRel (transition P s) (transition P s') (fun i => torsorQuot P (s i) (s' i)) := by
  intro i j V a b
  have hP := P.torsor.isPseudoTorsor (op V) (P.carrier.map b.op (s j))
    (P.carrier.map a.op (s' i))
  apply hP.unique
  · rw [P.isMulAction.mul_smul, transition_spec, ← P.torsor.action.map_smul, torsorQuot_spec]
  · rw [P.isMulAction.mul_smul, ← P.torsor.action.map_smul, torsorQuot_spec, transition_spec]

/-- **The class does not depend on the sections.** -/
theorem transitionClass_indep (s s' : ∀ i, P.carrier.obj (op (U i))) :
    transitionClass P s = transitionClass P s' :=
  OneCocycle.IsCohomologous.class_eq ⟨fun i => torsorQuot P (s i) (s' i), transition_cocycleRel P s s'⟩

/-- An isomorphism carries the transition cocycle of `s` to that of its image. -/
theorem transition_iso_ev {Q : MulSheafTorsor J (F ⋙ forget GrpCat)} (e : TorsorIso P Q)
    (s : ∀ i, P.carrier.obj (op (U i))) (i j : I) {V : C} (a : V ⟶ U i) (b : V ⟶ U j) :
    (transition Q (fun i => e.iso.hom.app _ (s i))).ev i j a b = (transition P s).ev i j a b := by
  apply torsorQuot_eq
  have na := NatTrans.naturality_apply e.iso.hom a.op (s i)
  have nb := NatTrans.naturality_apply e.iso.hom b.op (s j)
  rw [← na, ← nb, ← e.map_smul, transition_spec]

/-- **Isomorphic torsors have the same class.** -/
theorem transitionClass_eq_of_iso {Q : MulSheafTorsor J (F ⋙ forget GrpCat)} (e : TorsorIso P Q)
    (s : ∀ i, P.carrier.obj (op (U i))) (t : ∀ i, Q.carrier.obj (op (U i))) :
    transitionClass P s = transitionClass Q t := by
  rw [transitionClass_indep Q t (fun i => e.iso.hom.app _ (s i))]
  refine OneCocycle.IsCohomologous.class_eq ⟨1, fun i j V a b => ?_⟩
  simp only [Cochain₀.one_apply, map_one, one_mul, mul_one]
  exact (transition_iso_ev P e s i j a b).symm

/-- The descent isomorphism of `MathlibExt.TorsorDescent`, as a torsor isomorphism. -/
noncomputable def descentTorsorIso (hU : ∀ T : C, Sieve.ofObjects U T ∈ J T)
    (s : ∀ i, P.carrier.obj (op (U i))) :
    { e : P.carrier ≅ twistedPresheaf (transition P s) //
      ∀ (T : Cᵒᵖ) (c : (F ⋙ forget GrpCat).obj T) (p : P.carrier.obj T),
        e.hom.app T (P.torsor.action.smul T c p) =
          (twistedAction (transition P s) (isPresheafOfGroups_forget F)).smul T c
            (e.hom.app T p) } :=
  ⟨descentIso P s (isPresheafOfGroups_forget F) hU, fun T c p =>
    descentMap_smul P s (isPresheafOfGroups_forget F) (T := T.unop) c p⟩

/-- **Equal classes give isomorphic torsors.** No sheaf condition on `F` is needed. -/
theorem nonempty_torsorIso_of_transitionClass_eq (hU : ∀ T : C, Sieve.ofObjects U T ∈ J T)
    {Q : MulSheafTorsor J (F ⋙ forget GrpCat)} (s : ∀ i, P.carrier.obj (op (U i)))
    (t : ∀ i, Q.carrier.obj (op (U i))) (h : transitionClass P s = transitionClass Q t) :
    Nonempty (TorsorIso P Q) := by
  obtain ⟨α, hα⟩ := (OneCocycle.class_eq_iff _ _).mp h
  have hα' : CocycleRel (transition P s) (transition Q t) α := hα
  have hA := isPresheafOfGroups_forget F
  obtain ⟨eP, heP⟩ := descentTorsorIso P hU s
  obtain ⟨eQ, heQ⟩ := descentTorsorIso Q hU t
  refine ⟨⟨eP ≪≫ twistedIsoOfRel hA hα' ≪≫ eQ.symm, fun T c p => ?_⟩⟩
  have hinj : Function.Injective (eQ.hom.app T) :=
    fun x y hxy => by simpa using congrArg (eQ.inv.app T) hxy
  apply hinj
  change eQ.hom.app T (eQ.inv.app T _) = eQ.hom.app T (Q.torsor.action.smul T c
    (eQ.inv.app T ((twistedIsoOfRel hA hα').hom.app T (eP.hom.app T p))))
  rw [heQ]
  simp only [Iso.inv_hom_id_app_apply]
  change (twistedIsoOfRel hA hα').hom.app T (eP.hom.app T _) = _
  rw [heP, twistedIsoOfRel_smul]

/-- **Classification, injectivity half:** two torsors trivialised on `U` are isomorphic iff their
classes in `H1 F U` agree. -/
theorem transitionClass_eq_iff (hU : ∀ T : C, Sieve.ofObjects U T ∈ J T)
    {Q : MulSheafTorsor J (F ⋙ forget GrpCat)} (s : ∀ i, P.carrier.obj (op (U i)))
    (t : ∀ i, Q.carrier.obj (op (U i))) :
    transitionClass P s = transitionClass Q t ↔ Nonempty (TorsorIso P Q) :=
  ⟨nonempty_torsorIso_of_transitionClass_eq P hU s t, fun ⟨e⟩ => transitionClass_eq_of_iso P e s t⟩

/-! ### Every class is realised -/

/-- **Classification, surjectivity half.** The torsor glued from a cocycle `γ`, with its canonical
sections, has class `γ`. -/
theorem transitionClass_cocycleTorsor (hAs : Presheaf.IsSheaf J (F ⋙ forget GrpCat))
    (hU : ∀ T : C, Sieve.ofObjects U T ∈ J T) (γ : OneCocycle F U) :
    transitionClass
        (cocycleTorsor (isPresheafOfGroups_forget F) hAs hU (ofOneCocycle γ))
        (cocycleSection (ofOneCocycle γ)) = γ.class := by
  refine OneCocycle.IsCohomologous.class_eq ⟨1, fun i j V a b => ?_⟩
  simp only [Cochain₀.one_apply, map_one, one_mul, mul_one]
  apply torsorQuot_eq
  exact (cocycleSection_transition (isPresheafOfGroups_forget F) i j a b).symm

/-! ### The bijection -/

variable (J F U) in
/-- A multiplicative `F`-torsor together with a section over each `U i`. -/
structure TrivialisedTorsor where
  /-- The torsor. -/
  torsor : MulSheafTorsor J (F ⋙ forget GrpCat)
  /-- A section over each member of the family. -/
  sec : ∀ i, torsor.carrier.obj (op (U i))

variable (J F U) in
/-- Isomorphism of the underlying torsors (the sections are forgotten). -/
def TrivialisedTorsor.setoid : Setoid (TrivialisedTorsor U J F) where
  r P Q := Nonempty (TorsorIso P.torsor Q.torsor)
  iseqv :=
    { refl := fun P => torsorIso_equivalence.refl P.torsor
      symm := fun h => torsorIso_equivalence.symm h
      trans := fun h h' => torsorIso_equivalence.trans h h' }

/-- **`H¹` classifies torsors.** For a sheaf of groups `F` and a family `U` covering the final
object, isomorphism classes of `F`-torsors admitting a section over each `U i` are in bijection
with `H1 F U`, by the class of the transition cocycle. -/
noncomputable def torsorClassEquiv (hAs : Presheaf.IsSheaf J (F ⋙ forget GrpCat))
    (hU : ∀ T : C, Sieve.ofObjects U T ∈ J T) :
    Quotient (TrivialisedTorsor.setoid U J F) ≃ H1 F U :=
  Equiv.ofBijective
    (Quotient.lift (fun P : TrivialisedTorsor U J F => transitionClass P.torsor P.sec)
      (fun P Q (h : Nonempty _) => (transitionClass_eq_iff P.torsor hU P.sec Q.sec).mpr h))
    ⟨by
      rintro ⟨P⟩ ⟨Q⟩ h
      exact Quotient.sound ((transitionClass_eq_iff P.torsor hU P.sec Q.sec).mp h),
     by
      rintro ⟨γ⟩
      exact ⟨Quotient.mk _
        ⟨cocycleTorsor (isPresheafOfGroups_forget F) hAs hU (ofOneCocycle γ),
          cocycleSection (ofOneCocycle γ)⟩,
        transitionClass_cocycleTorsor hAs hU γ⟩⟩

/-- **A torsor is trivial iff its class is the base point**: it is isomorphic to the torsor glued
from the trivial cocycle exactly when its class is `1`. -/
theorem transitionClass_eq_one_iff (hAs : Presheaf.IsSheaf J (F ⋙ forget GrpCat))
    (hU : ∀ T : C, Sieve.ofObjects U T ∈ J T) (s : ∀ i, P.carrier.obj (op (U i))) :
    transitionClass P s = 1 ↔
      Nonempty (TorsorIso P (cocycleTorsor (isPresheafOfGroups_forget F) hAs hU
        (ofOneCocycle (1 : OneCocycle F U)))) := by
  rw [← transitionClass_eq_iff P hU s (cocycleSection _), transitionClass_cocycleTorsor]
  rfl

end StackGerbe
