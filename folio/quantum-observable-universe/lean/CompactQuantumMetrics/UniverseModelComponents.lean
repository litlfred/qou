import CompactQuantumMetrics.ComponentVacuumPresheaf
import CompactQuantumMetrics.DatumUniverse
import CompactQuantumMetrics.UniverseModelDescent

/-!
# Causal chirality descent with one copy of the universe for each component

Let `P` be a partially ordered set of events, with its lower sets as causal prefixes. In `constantDescent` every prefix has
the same unit object. Here a prefix has one copy of the model `M` for each of its components: a closed diagram on a prefix
is a family of closed diagrams of `M`, constant along comparable events (`closedFamily`), and the vacuum ring is one copy
of `R` for each component (`componentPresheaf`).

* `componentDescent`: every model carries causal chirality descent in this form, with the value of any closed diagram `f` as
  loop value.
* `componentDescent_loop`: the loop value at a prefix is the transcription of the diagram `f` at that prefix.
* `componentDescent_surjective`: the vacuum rings are the image of the closed diagrams, if this holds in the model. It holds
  for the model of a datum (`UniverseDatum.closedValue_surjective`).
* `component_roots_disjoint`: roots on two prefixes without a common event always extend to the join, in one way.
* `component_ring_connected`: on a prefix with one component the vacuum ring is `R`.
* `constant_root_eq`: with one unit object, a root on a join has the same value on both prefixes, also if they have no common
  event.
* `constant_not_sheaf`: with one unit object, and `R` not zero, the vacuum rings are not a sheaf, since the empty prefix is
  covered by no prefix.

The partial order `P` is given. It is not derived from the model.
-/

set_option autoImplicit false

open CategoryTheory MonoidalCategory
open QOU.PreTranscription.T0PrefixCausalSite QOU.PreTranscription.T2CausalChiralitySheaf
open QOU.PreTranscription.T0ChiralityPullback QOU.AlgebraicSubstrate.OqSU2.ComponentVacuum

universe u u' v' w ua

namespace QOU.Core.FunctorialModels.UniverseModel

variable {R : Type w} [CommRing R] (M : UniverseModel.{u, w, u', v', w} R) (P : Type ua) [PartialOrder P]

/-- Families of closed diagrams on a prefix that are constant along comparable events. -/
def closedFamily (U : LowerSet P) : Submonoid (U → End (𝟙_ M.base.C)) where
  carrier := {f | ∀ x y : U, x ≤ y → f x = f y}
  mul_mem' ha hb x y h := congrArg₂ (· * ·) (ha x y h) (hb x y h)
  one_mem' _ _ _ := rfl

/-- The closed diagrams on the causal prefixes. -/
def closedPresheaf : MonoidPresheaf.{ua, max ua w} (LowerSet P) where
  mon U := closedFamily M P U
  inst U :=
    { (inferInstance : Monoid (closedFamily M P U)) with
      mul_comm := fun f g => Subtype.ext (funext fun x =>
        CommMonoid.mul_comm (M := End (𝟙_ M.base.C)) (f.1 x) (g.1 x)) }
  res h :=
    { toFun := fun f => ⟨fun x => f.1 ⟨x.1, h x.2⟩, fun x y hxy => f.2 ⟨x.1, h x.2⟩ ⟨y.1, h y.2⟩ hxy⟩
      map_one' := rfl
      map_mul' := fun _ _ => rfl }
  res_refl _ := rfl
  res_res _ _ _ := rfl

/-- **Causal chirality descent with one copy of the universe for each component.** The loop value is that of `f`. -/
def componentDescent (f : 𝟙_ M.base.C ⟶ 𝟙_ M.base.C) : CausalDescent.{ua, max ua w} (LowerSet P) where
  diagrams := M.closedPresheaf P
  vac := componentPresheaf P R (M.closedValue f)
  transcribe _ :=
    { toFun := fun g => ⟨fun x => M.closedValue (g.1 x).asHom, fun x y h => congrArg (fun t => M.closedValue (End.asHom t)) (g.2 x y h)⟩
      map_one' := Subtype.ext (funext fun _ => M.closedValue_id)
      map_mul' := fun g g' => Subtype.ext (funext fun x =>
        (M.closedValue_comp (g'.1 x).asHom (g.1 x).asHom).trans (mul_comm _ _)) }
  transcribe_res _ _ := rfl
  descent := componentPresheaf_descent (M.closedValue f)

/-- The loop value at a prefix is the transcription of the closed diagram `f`. -/
theorem componentDescent_loop (f : 𝟙_ M.base.C ⟶ 𝟙_ M.base.C) (U : LowerSet P) :
    (M.componentDescent P f).transcribe U (⟨fun _ => End.of f, fun _ _ _ => rfl⟩ : closedFamily M P U) =
      (M.componentDescent P f).vac.δ U := rfl

/-- If every number is the value of a closed diagram, the vacuum rings are the image of the closed diagrams, as
`def:quantum-universe-model` asks. -/
theorem componentDescent_surjective (h : Function.Surjective M.closedValue) (f : 𝟙_ M.base.C ⟶ 𝟙_ M.base.C)
    (U : LowerSet P) : Function.Surjective ((M.componentDescent P f).transcribe U) := fun (g : compRing P R U) =>
  let c := Function.surjInv h
  ⟨(⟨fun x => End.of (c (g.1 x)), fun x y hxy => congrArg (fun r => End.of (c r)) (g.2 x y hxy)⟩ : closedFamily M P U),
    Subtype.ext (funext fun x => Function.surjInv_eq h (g.1 x))⟩

variable {P}

/-- **Prefixes without a common event carry independent roots.** -/
theorem component_roots_disjoint (δ : R) {U V : LowerSet P} (h : U ⊓ V = ⊥) (a : (componentPresheaf P R δ).Root U)
    (b : (componentPresheaf P R δ).Root V) : ∃! c : (componentPresheaf P R δ).Root (U ⊔ V),
      (componentPresheaf P R δ).roots.res le_sup_left c = a ∧ (componentPresheaf P R δ).roots.res le_sup_right c = b :=
  (componentPresheaf_descent δ).glue U V _ rfl a b (Subtype.ext (Subtype.ext (funext fun x => by
    have h1 : x.1 ∈ (⊥ : LowerSet P) := h ▸ x.2
    exact h1.elim)))

/-- **On a prefix with one component the vacuum ring is `R`.** -/
theorem component_ring_connected {U : LowerSet P} (x : U) (h : ∀ y : U, Relation.EqvGen (· ≤ ·) x y) :
    Function.Bijective fun f : compRing P R U => f.1 x := by
  refine ⟨fun f g e => Subtype.ext (funext fun y => ?_), fun r => ⟨⟨fun _ => r, fun _ _ _ => rfl⟩, rfl⟩⟩
  have key : ∀ (f : compRing P R U) {a b : U}, Relation.EqvGen (· ≤ ·) a b → f.1 a = f.1 b := fun f a b hab => by
    induction hab with
    | rel a b h => exact f.2 a b h
    | refl => rfl
    | symm _ _ _ ih => exact ih.symm
    | trans _ _ _ _ _ h1 h2 => exact h1.trans h2
  exact (key f (h y)).symm.trans (e.trans (key g (h y)))

variable {α : Type ua} [DistribLattice α] [OrderBot α]

/-- With one unit object, roots on two prefixes that come from their join are equal, as elements of `R`. -/
theorem constant_root_eq (δ : R) {a b : α} (c : (M.constantDescent α δ).vac.Root (a ⊔ b)) :
    (((M.constantDescent α δ).vac.roots.res le_sup_left c).1 : R) =
      ((M.constantDescent α δ).vac.roots.res le_sup_right c).1 := rfl

/-- With one unit object the vacuum rings are not a sheaf, if `R` is not zero. -/
theorem constant_not_sheaf [Nontrivial R] (δ : R) : ¬ (M.constantDescent α δ).vac.toPresheaf.IsJoinSheaf := fun h => by
  obtain ⟨y, hy⟩ := ((PrefixPresheaf.isJoinSheaf_iff _).1 h).1
  exact zero_ne_one (α := R) ((hy (0 : R)).trans (hy (1 : R)).symm)

end QOU.Core.FunctorialModels.UniverseModel

/-- In the universe of a datum every number is the value of a closed diagram. -/
theorem QOU.QuantumUniverse.UniverseDatum.closedValue_surjective {R : Type u} [CommRing R]
    (D : QOU.QuantumUniverse.UniverseDatum R) : Function.Surjective D.model.closedValue := fun r => by
  refine ⟨(D.model.unitEndEquiv r).asHom, ?_⟩
  refine (congrArg (fun f => D.model.unitEndEquiv.symm (End.of f)) ?_).trans (D.model.unitEndEquiv.symm_apply_apply r)
  exact (Category.id_comp _).trans (Category.comp_id _)
