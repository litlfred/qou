import QOU.PreTranscription.T0EventMultisetPresheaf
import Mathlib.Algebra.BigOperators.Group.Multiset.Basic

/-!
# Restriction by evaluation

Owner 2026-12-13: "Still open: that End(1_a) is generated freely … do we get from QOU axioms?"
No: closed diagrams satisfy relations (a loop is `δ`), so `End(1_a)` is not free, and deleting
an event breaks `loop = δ`. Restriction is instead **evaluation**: keep the events in `a` and
replace every other event by its scalar value.

Model. Events take values `ev : E → M` in a commutative monoid `M` (the scalars). A section over
`a` is a pair `(m, s)`: a multiset `m` of events still open in `a`, and an accumulated scalar `s`.
Restriction to `a ≤ b` keeps the events of `m` in `a` and multiplies `s` by the values of the
rest.

Proved, sorry-free:
* `evalPresheaf`: this is a presheaf of commutative monoids (no assumption on `M`).
* `total_res`: the total scalar `s · ev(m)` is unchanged by restriction, so the full evaluation
  is a map to the constant presheaf `M`.
* `evalPresheaf_binaryGluing`: if `M` is a group (every value invertible) it glues along binary
  unions. Uniqueness uses cancellation and existence uses division; for a non-cancellative `M`
  the scalar part need not glue.

It is not a sheaf for the empty cover: the sections over `∅` are the scalars `M`, not a point.
That is the expected answer for a vacuum: the empty stage still carries the base scalars.
-/

set_option autoImplicit false

namespace QOU.PreTranscription.T0EvaluationPresheaf

open QOU.PreTranscription.T0PrefixCausalSite
open QOU.PreTranscription.T0ChiralityPullback
open QOU.PreTranscription.T0EventMultisetPresheaf

-- Membership in each stage is decided by a hypothesis, not by classical logic.

universe u v

variable {E : Type u} {M : Type v} [∀ (a : Set E) (x : E), Decidable (x ∈ a)]

/-- The scalar value of a multiset of events. -/
def evm [CommMonoid M] (ev : E → M) (m : Multiset E) : M := (m.map ev).prod

omit [(a : Set E) → (x : E) → Decidable (x ∈ a)] in
theorem evm_add [CommMonoid M] (ev : E → M) (m n : Multiset E) :
    evm ev (m + n) = evm ev m * evm ev n := by
  simp [evm]

omit [(a : Set E) → (x : E) → Decidable (x ∈ a)] in
theorem evm_zero [CommMonoid M] (ev : E → M) : evm ev 0 = 1 := by simp [evm]

/-- The events of `m` outside `a`. -/
noncomputable def out (a : Set E) (m : Multiset E) : Multiset E := m.filter (fun x => x ∉ a)

theorem out_add (a : Set E) (m n : Multiset E) : out a (m + n) = out a m + out a n :=
  Multiset.filter_add _ _ _

theorem out_eq_zero {a : Set E} {m : Multiset E} (hm : m ∈ stage a) : out a m = 0 :=
  fnil fun x hx h => h (hm x hx)

/-- `m` splits into its events in `a` and its events outside `a`. -/
theorem del_add_out (a : Set E) (m : Multiset E) : del a m + out a m = m :=
  fsplit (fun x => x ∈ a) m

/-- Outside `a`, for `a ≤ b`: first outside `b`, then the part in `b` but outside `a`. -/
theorem out_trans {a b : Set E} (h : a ≤ b) (m : Multiset E) :
    out a m = out b m + out a (del b m) := by
  have e1 : out a (del b m) = (out a m).filter (fun x => x ∈ b) := by
    unfold out del
    rw [Multiset.filter_filter, Multiset.filter_filter]
    exact fcongr fun x _ => ⟨fun h => ⟨h.2, h.1⟩, fun h => ⟨h.2, h.1⟩⟩
  have e2 : out b m = (out a m).filter (fun x => ¬ x ∈ b) := by
    unfold out
    rw [Multiset.filter_filter]
    exact fcongr fun x _ => ⟨fun hb => ⟨hb, fun ha => hb (h ha)⟩, fun h => h.1⟩
  rw [e1, e2, add_comm]
  exact (fsplit (fun x => x ∈ b) (out a m)).symm

/-- On a two-piece cover, the events outside `a` are the events of the `b`-part outside `a`. -/
theorem out_of_cover {a b : Set E} {m : Multiset E} (hm : ∀ x ∈ m, x ∈ a ∨ x ∈ b) :
    out a m = out a (del b m) := by
  unfold out del
  rw [Multiset.filter_filter]
  exact fcongr fun x hx => ⟨fun h => ⟨h, (hm x hx).resolve_left h⟩, fun h => h.1⟩

/-- For events in `a`, being outside `a ⊓ b` is being outside `b`. -/
theorem out_inf_left {a b : Set E} {m : Multiset E} (hm : m ∈ stage a) :
    out (a ⊓ b) m = out b m :=
  fcongr fun x hx => ⟨fun h hb => h ⟨hm x hx, hb⟩, fun h hab => h hab.2⟩

theorem out_inf_right {a b : Set E} {m : Multiset E} (hm : m ∈ stage b) :
    out (a ⊓ b) m = out a m :=
  fcongr fun x hx => ⟨fun h ha => h ⟨ha, hm x hx⟩, fun h hab => h hab.1⟩

section Mon

variable [CommMonoid M] (ev : E → M)

/-- Sections over `a`: open events in `a`, and an accumulated scalar. -/
abbrev Sec (a : Set E) : Type (max u v) := Multiplicative (stage a) × M

/-- The open events of a section. -/
abbrev evs {a : Set E} (x : Sec (M := M) a) : Multiset E := (Multiplicative.toAdd x.1).1

/-- Restriction by evaluation. -/
noncomputable def resEval {a b : Set E} (h : a ≤ b) : Sec (M := M) b →* Sec (M := M) a where
  toFun x := (resHom h x.1, x.2 * evm ev (out a (evs x)))
  map_one' := by
    refine Prod.ext ?_ ?_
    · exact (resHom h).map_one
    · simp [evs, out, evm]
  map_mul' x y := by
    refine Prod.ext ?_ ?_
    · exact (resHom h).map_mul x.1 y.1
    · show x.2 * y.2 * evm ev (out a (evs x + evs y)) =
        x.2 * evm ev (out a (evs x)) * (y.2 * evm ev (out a (evs y)))
      rw [out_add, evm_add]; ac_rfl

theorem resEval_fst {a b : Set E} (h : a ≤ b) (x : Sec (M := M) b) :
    evs (resEval ev h x) = del a (evs x) := rfl

theorem resEval_snd {a b : Set E} (h : a ≤ b) (x : Sec (M := M) b) :
    (resEval ev h x).2 = x.2 * evm ev (out a (evs x)) := rfl

/-- **Restriction by evaluation is a presheaf of commutative monoids.** -/
noncomputable def evalPresheaf : MonoidPresheaf.{u, max u v} (Set E) where
  mon a := Sec (M := M) a
  res h := resEval ev h
  res_refl x := by
    refine Prod.ext ?_ ?_
    · exact (eventPresheaf (E := E)).res_refl x.1
    · show x.2 * evm ev (out _ (evs x)) = x.2
      rw [out_eq_zero (Multiplicative.toAdd x.1).2, evm_zero, mul_one]
  res_res hab hbc x := by
    refine Prod.ext ?_ ?_
    · exact (eventPresheaf (E := E)).res_res hab hbc x.1
    · show x.2 * evm ev (out _ (evs x)) * evm ev (out _ (del _ (evs x))) =
        x.2 * evm ev (out _ (evs x))
      rw [out_trans hab (evs x), evm_add, mul_assoc]

/-- The total scalar of a section. -/
def total {a : Set E} (x : Sec (M := M) a) : M := x.2 * evm ev (evs x)

/-- **Evaluation preserves the total scalar.** -/
theorem total_res {a b : Set E} (h : a ≤ b) (x : Sec (M := M) b) :
    total ev (resEval ev h x) = total ev x := by
  unfold total
  rw [resEval_snd, resEval_fst, mul_assoc, ← evm_add, add_comm, del_add_out]

end Mon

section Grp

variable [CommGroup M] (ev : E → M)

/-- **With invertible values, evaluation glues along binary unions.** -/
theorem evalPresheaf_binaryGluing : (evalPresheaf (M := M) ev).toPresheaf.BinaryGluing := by
  intro a b w hw xa xb hab
  subst hw
  have hab1 : (eventPresheaf (E := E)).toPresheaf.res inf_le_left xa.1 =
      (eventPresheaf (E := E)).toPresheaf.res inf_le_right xb.1 := congrArg Prod.fst hab
  have hab2 : xa.2 * evm ev (out (a ⊓ b) (evs xa)) = xb.2 * evm ev (out (a ⊓ b) (evs xb)) :=
    congrArg Prod.snd hab
  rw [out_inf_left (Multiplicative.toAdd xa.1).2, out_inf_right (Multiplicative.toAdd xb.1).2]
    at hab2
  obtain ⟨y, ⟨hya, hyb⟩, hyu⟩ := eventPresheaf_binaryGluing a b _ rfl xa.1 xb.1 hab1
  have hcov : ∀ x ∈ (Multiplicative.toAdd y).1, x ∈ a ∨ x ∈ b :=
    (Multiplicative.toAdd y).2
  have hma : del a (Multiplicative.toAdd y).1 = evs xa :=
    congrArg (fun t => (Multiplicative.toAdd t).1) hya
  have hmb : del b (Multiplicative.toAdd y).1 = evs xb :=
    congrArg (fun t => (Multiplicative.toAdd t).1) hyb
  have oa : out a (Multiplicative.toAdd y).1 = out a (evs xb) := by
    rw [out_of_cover hcov, hmb]
  have ob : out b (Multiplicative.toAdd y).1 = out b (evs xa) := by
    rw [out_of_cover (fun x hx => (hcov x hx).symm), hma]
  refine ⟨(y, xa.2 * (evm ev (out a (evs xb)))⁻¹), ⟨?_, ?_⟩, ?_⟩
  · refine Prod.ext hya ?_
    show xa.2 * (evm ev (out a (evs xb)))⁻¹ * evm ev (out a (Multiplicative.toAdd y).1) = xa.2
    rw [oa, inv_mul_cancel_right]
  · refine Prod.ext hyb ?_
    show xa.2 * (evm ev (out a (evs xb)))⁻¹ * evm ev (out b (Multiplicative.toAdd y).1) = xb.2
    rw [ob, mul_right_comm, hab2, mul_inv_cancel_right]
  · rintro z ⟨hza, hzb⟩
    have hz1 : z.1 = y := hyu z.1 ⟨congrArg Prod.fst hza, congrArg Prod.fst hzb⟩
    have hz2 : z.2 * evm ev (out a (evs z)) = xa.2 := congrArg Prod.snd hza
    refine Prod.ext hz1 ?_
    show z.2 = xa.2 * (evm ev (out a (evs xb)))⁻¹
    subst hz1
    erw [oa] at hz2
    exact eq_mul_inv_of_mul_eq hz2

end Grp

end QOU.PreTranscription.T0EvaluationPresheaf
