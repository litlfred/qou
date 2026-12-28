import QOU.PreTranscription.T2CausalChiralitySheaf
import Mathlib.Order.UpperLower.CompleteLattice
import Mathlib.Algebra.Ring.Pi
import Mathlib.Algebra.Ring.Subring.Basic

/-!
# The vacuum rings of a connected universe on causal prefixes

Let `P` be a partially ordered set of events, and let the causal prefixes be its lower sets. A prefix may fall into
several components, which a later event can join. The vacuum ring of a prefix `U` consists of the functions `U → R`
that are constant along comparable events, so it is one copy of `R` for each component of `U`. These rings form a
sheaf (`componentPresheaf_isJoinSheaf`). So the chirality roots form one too: each component carries its own root, and
roots on components that a later prefix connects must agree there (`eq_of_connected`).
-/

set_option autoImplicit false

open QOU.PreTranscription.T0PrefixCausalSite QOU.PreTranscription.T2CausalChiralitySheaf

namespace QOU.AlgebraicSubstrate.OqSU2.ComponentVacuum

universe u v
variable (P : Type u) [PartialOrder P] (R : Type v) [CommRing R]

/-- Functions on a prefix that are constant along comparable events. -/
def compRing (U : LowerSet P) : Subring (U → R) where
  carrier := {f | ∀ x y : U, x ≤ y → f x = f y}
  mul_mem' ha hb x y h := congrArg₂ (· * ·) (ha x y h) (hb x y h)
  one_mem' _ _ _ := rfl
  add_mem' ha hb x y h := congrArg₂ (· + ·) (ha x y h) (hb x y h)
  zero_mem' _ _ _ := rfl
  neg_mem' ha x y h := congrArg Neg.neg (ha x y h)

/-- **The vacuum presheaf** with loop value `δ`: one copy of `R` for each component of a prefix. -/
def componentPresheaf (δ : R) : VacuumPresheaf.{u, max u v} (LowerSet P) where
  ring U := compRing P R U
  res {U V} h :=
    { toFun := fun f => ⟨fun x => f.1 ⟨x.1, h x.2⟩, fun x y hxy => f.2 ⟨x.1, h x.2⟩ ⟨y.1, h y.2⟩ hxy⟩
      map_one' := rfl
      map_mul' := fun _ _ => rfl
      map_zero' := rfl
      map_add' := fun _ _ => rfl }
  res_refl _ := rfl
  res_res _ _ _ := rfl
  δ U := ⟨fun _ => δ, fun _ _ _ => rfl⟩
  res_δ _ := rfl

variable {P R} (δ : R)

theorem componentPresheaf_isJoinSheaf : (componentPresheaf P R δ).toPresheaf.IsJoinSheaf := by
  rw [PrefixPresheaf.isJoinSheaf_iff]
  refine ⟨⟨(0 : compRing P R ⊥), fun z => Subtype.ext (funext fun x => (x.2 : False).elim)⟩, ?_⟩
  rintro U V _ rfl f g hfg
  have hfg' : ∀ x (hU : x ∈ U) (hV : x ∈ V), f.1 ⟨x, hU⟩ = g.1 ⟨x, hV⟩ := fun x hU hV =>
    congrFun (congrArg Subtype.val hfg) ⟨x, hU, hV⟩
  have hex : ∀ x : (U ⊔ V : LowerSet P), ∃ r : R, (∀ h : x.1 ∈ U, r = f.1 ⟨x.1, h⟩) ∧ ∀ h : x.1 ∈ V, r = g.1 ⟨x.1, h⟩ := by
    rintro ⟨x, hx | hx⟩
    · exact ⟨f.1 ⟨x, hx⟩, fun _ => rfl, fun h => hfg' x hx h⟩
    · exact ⟨g.1 ⟨x, hx⟩, fun h => (hfg' x h hx).symm, fun _ => rfl⟩
  choose y hyf hyg using hex
  have hyU : ∀ x (h : x ∈ U), y ⟨x, Or.inl h⟩ = f.1 ⟨x, h⟩ := fun x h => hyf ⟨x, Or.inl h⟩ h
  have hyV : ∀ x (h : x ∈ V), y ⟨x, Or.inr h⟩ = g.1 ⟨x, h⟩ := fun x h => hyg ⟨x, Or.inr h⟩ h
  have hy : y ∈ compRing P R (U ⊔ V) := by
    rintro ⟨a, ha⟩ ⟨b, hb⟩ hab
    rcases hb with hb | hb
    · rw [hyU b hb, hyU a (U.lower hab hb)]; exact f.2 _ _ hab
    · rw [hyV b hb, hyV a (V.lower hab hb)]; exact g.2 _ _ hab
  refine ⟨⟨y, hy⟩, ⟨Subtype.ext (funext fun x => hyU x.1 x.2), Subtype.ext (funext fun x => hyV x.1 x.2)⟩, ?_⟩
  rintro z ⟨h1, h2⟩
  refine Subtype.ext (funext fun ⟨x, hx⟩ => ?_)
  rcases hx with hx | hx
  · exact (congrFun (congrArg Subtype.val h1) ⟨x, hx⟩).trans (hyU x hx).symm
  · exact (congrFun (congrArg Subtype.val h2) ⟨x, hx⟩).trans (hyV x hx).symm

/-- **Chirality descent holds**: roots on prefixes that agree on overlaps glue to exactly one root on the join. -/
theorem componentPresheaf_roots_isJoinSheaf : (componentPresheaf P R δ).roots.IsJoinSheaf :=
  (componentPresheaf P R δ).roots_isJoinSheaf (componentPresheaf_isJoinSheaf δ)

theorem componentPresheaf_descent : (componentPresheaf P R δ).ChiralityDescent :=
  ⟨((PrefixPresheaf.isJoinSheaf_iff _).1 (componentPresheaf_roots_isJoinSheaf δ)).2⟩

/-- The value of a root at an event. -/
def value {U : LowerSet P} (f : (componentPresheaf P R δ).Root U) (x : U) : R := (f.1 : compRing P R U).1 x

/-- **Connected events carry one root.** Two events that a chain of comparable events of `U` joins have the same root,
even when they lie in different components of an earlier prefix. -/
theorem eq_of_connected {U : LowerSet P} (f : (componentPresheaf P R δ).Root U) {x y : U}
    (h : Relation.EqvGen (· ≤ ·) x y) : value δ f x = value δ f y := by
  induction h with
  | rel x y h => exact (f.1 : compRing P R U).2 x y h
  | refl x => rfl
  | symm x y _ ih => exact ih.symm
  | trans x y z _ _ h1 h2 => exact h1.trans h2

/-- **The causal conditions.** The vacuum rings and their chirality roots are sheaves on the causal prefixes, and a
root takes one value on each connected component. -/
theorem component_vacuum :
    (componentPresheaf P R δ).toPresheaf.IsJoinSheaf ∧ (componentPresheaf P R δ).roots.IsJoinSheaf ∧
      ∀ (U : LowerSet P) (f : (componentPresheaf P R δ).Root U) (x y : U), Relation.EqvGen (· ≤ ·) x y →
        value δ f x = value δ f y :=
  ⟨componentPresheaf_isJoinSheaf δ, componentPresheaf_roots_isJoinSheaf δ, fun _ f _ _ h => eq_of_connected δ f h⟩

/-- **`thm:component-vacuum-sheaf`, every item.** The vacuum rings form a sheaf of rings for finite
joins, with `V_∅ = 0` and loop value the constant function `δ`, and `V_U` is the product of one copy of
`R` for each connected component of `U`. The roots of `u² + δ u + 1` form a sheaf of sets. A root takes
one value on each connected component, so a root on `U` that extends to a later prefix `W` takes the
same value at any two events of `U` that `W` connects. -/
theorem component_vacuum_every_item :
    ((componentPresheaf P R δ).toPresheaf.IsJoinSheaf ∧
      (∀ f g : compRing P R (⊥ : LowerSet P), f = g) ∧
      ∀ U : LowerSet P, ∃ e : compRing P R U ≃+* (Quot (fun x y : U => x ≤ y) → R),
        ∀ f x, e f (Quot.mk _ x) = f.1 x) ∧
    (componentPresheaf P R δ).roots.IsJoinSheaf ∧
    (∀ (U : LowerSet P) (f : (componentPresheaf P R δ).Root U) (x y : U),
      Relation.EqvGen (· ≤ ·) x y → value δ f x = value δ f y) ∧
    ∀ (U W : LowerSet P) (h : U ≤ W) (f : (componentPresheaf P R δ).Root U)
      (g : (componentPresheaf P R δ).Root W), (∀ x : U, value δ g ⟨x.1, h x.2⟩ = value δ f x) →
      ∀ x y : U, Relation.EqvGen (· ≤ ·) (⟨x.1, h x.2⟩ : W) ⟨y.1, h y.2⟩ → value δ f x = value δ f y := by
  refine ⟨⟨componentPresheaf_isJoinSheaf δ,
    fun f g => Subtype.ext (funext fun x => (x.2 : False).elim), fun U => ?_⟩,
    componentPresheaf_roots_isJoinSheaf δ, fun _ f _ _ h => eq_of_connected δ f h,
    fun U W h f g hg x y hxy => by rw [← hg, ← hg]; exact eq_of_connected δ g hxy⟩
  exact ⟨{ toFun := fun f => Quot.lift f.1 fun x y hxy => f.2 x y hxy
           invFun := fun g => ⟨fun x => g (Quot.mk _ x), fun x y hxy => congrArg g (Quot.sound hxy)⟩
           left_inv := fun f => rfl
           right_inv := fun g => funext fun c => Quot.inductionOn c fun _ => rfl
           map_mul' := fun f g => funext fun c => Quot.inductionOn c fun _ => rfl
           map_add' := fun f g => funext fun c => Quot.inductionOn c fun _ => rfl }, fun f x => rfl⟩

end QOU.AlgebraicSubstrate.OqSU2.ComponentVacuum
