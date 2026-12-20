import QOU.PreTranscription.T0EventMultisetPresheaf
import Mathlib.GroupTheory.Congruence.Hom

/-!
# Relations among closed diagrams: when deletion survives, and why `loop = δ` does not

Owner 2026-12-13 ("go", after: End(1_a) is not free; restriction must respect the relations).

Closed diagrams over a stage are the multisets of events modulo relations: a congruence `c` on
the free commutative monoid of events. Restriction by deleting events passes to the quotient
exactly when the relations are **deletion-stable**: related diagrams stay related after deleting
the events outside any stage.

Proved, sorry-free:
* `quotientPresheaf`: for a deletion-stable congruence, the quotients form a presheaf of
  commutative monoids, and the quotient maps from `eventPresheaf` commute with restriction
  (`quotient_res_mk`).
* `deletionStable_loop_forces_trivial` (**obstruction**): a deletion-stable congruence that
  relates a loop event `ℓ` to a distinct scalar event `d` (the relation `loop = δ`) also relates
  the empty diagram to `d`, that is, it forces `δ = 1`.

So the QOU loop relation is not deletion-stable unless `δ = 1`. That is why restriction of
`End(1_a)` is evaluation (`T0EvaluationPresheaf`), not deletion.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T1RelationQuotientPresheaf

open QOU.PreTranscription.T0ChiralityPullback
open QOU.PreTranscription.T0EventMultisetPresheaf

-- Membership in each stage is decided by a hypothesis, not by classical logic.

universe u

variable {E : Type u} [∀ (a : Set E) (x : E), Decidable (x ∈ a)]

/-- A relation (congruence) on closed diagrams, written multiplicatively. -/
abbrev Rel (E : Type u) := Con (Multiplicative (Multiset E))

/-- Deletion-stable: related diagrams stay related after deleting events outside any stage. -/
def DeletionStable (c : Rel E) : Prop :=
  ∀ (a : Set E) (m n : Multiset E), c (Multiplicative.ofAdd m) (Multiplicative.ofAdd n) →
    c (Multiplicative.ofAdd (del a m)) (Multiplicative.ofAdd (del a n))

/-- Inclusion of a stage into all diagrams. -/
def incl (a : Set E) : Multiplicative (stage a) →* Multiplicative (Multiset E) where
  toFun x := Multiplicative.ofAdd (Multiplicative.toAdd x).1
  map_one' := rfl
  map_mul' _ _ := rfl

/-- The relation restricted to one stage. -/
def relAt (c : Rel E) (a : Set E) : Con (Multiplicative (stage a)) :=
  c.comap (incl a) (incl a).map_mul

variable {c : Rel E}

/-- Restriction on the quotient. -/
noncomputable def qres (hc : DeletionStable c) {a b : Set E} (h : a ≤ b) :
    (relAt c b).Quotient →* (relAt c a).Quotient :=
  (relAt c b).lift ((relAt c a).mk'.comp (resHom h)) (by
    intro x y hxy
    rw [Con.ker_rel]
    show (relAt c a).mk' (resHom h x) = (relAt c a).mk' (resHom h y)
    exact (Con.eq _).mpr (hc a _ _ hxy))

theorem quotient_res_mk (hc : DeletionStable c) {a b : Set E} (h : a ≤ b)
    (x : Multiplicative (stage b)) :
    qres hc h ((relAt c b).mk' x) = (relAt c a).mk' (resHom h x) :=
  Con.lift_mk' _ x

/-- **For deletion-stable relations, the quotient diagrams form a presheaf of commutative
monoids.** -/
noncomputable def quotientPresheaf (hc : DeletionStable c) : MonoidPresheaf.{u, u} (Set E) where
  mon a := (relAt c a).Quotient
  res h := qres hc h
  res_refl q := by
    induction q using Con.induction_on with
    | H x =>
      show qres hc le_rfl ((relAt c _).mk' x) = (relAt c _).mk' x
      rw [quotient_res_mk]
      exact congrArg _ ((eventPresheaf (E := E)).res_refl x)
  res_res hab hbc q := by
    induction q using Con.induction_on with
    | H x =>
      show qres hc hab (qres hc hbc ((relAt c _).mk' x)) = qres hc _ ((relAt c _).mk' x)
      rw [quotient_res_mk, quotient_res_mk, quotient_res_mk]
      exact congrArg _ ((eventPresheaf (E := E)).res_res hab hbc x)

/-- **Obstruction.** If a deletion-stable relation identifies a loop event `ℓ` with a distinct
scalar event `d` (`loop = δ`), it identifies the empty diagram with `d` (`δ = 1`). -/
theorem deletionStable_loop_forces_trivial (hc : DeletionStable c) {ℓ d : E} (hne : ℓ ≠ d)
    (hloop : c (Multiplicative.ofAdd {ℓ}) (Multiplicative.ofAdd {d})) :
    c (Multiplicative.ofAdd 0) (Multiplicative.ofAdd {d}) := by
  have h := hc {d} _ _ hloop
  have e1 : del ({d} : Set E) ({ℓ} : Multiset E) = 0 := by simp [del, hne]
  have e2 : del ({d} : Set E) ({d} : Multiset E) = {d} := by simp [del]
  rwa [e1, e2] at h

end QOU.PreTranscription.T1RelationQuotientPresheaf
