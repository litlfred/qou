import MathlibExt.HypermapEuler
import Mathlib.GroupTheory.Perm.Cycle.Factors
import Mathlib.Data.Fintype.Quotient
import MathlibExt.PermInvApply

/-!
# Cycles of a permutation, the permutation they inherit, and connected hypermaps

Ring-free combinatorics for the `H¹` bridge (`qou-w8es`, audit
`docs/audits/2026-12-14-s5-genus-four-signature.md`, Addendum 1).

* `Cyc π`: the set of cycles of a permutation `π` of a finite set, as a quotient;
* `cycPerm π h`: a permutation `h` commuting with `π` permutes the cycles of `π`;
* `fixN e`: the number of fixed points of a permutation;
* for a connected hypermap (`numComp σ τ = 1`) every two darts are joined, and a function
  constant along `σ` and `τ` is constant.

No rings, modules or matrices.
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

namespace QOU.BringsSurface.HypermapCycles

open Equiv Equiv.Perm Finset
open Hypermap (numComp compRel compRel_of_stab stab)

/-- Number of fixed points of a permutation. -/
def fixN {Q : Type*} [Fintype Q] [DecidableEq Q] (e : Perm Q) : ℕ :=
  (univ.filter fun q => e q = q).card

/-! ## Cycles -/

variable {D : Type*} [Fintype D] [DecidableEq D]

/-- The cycles of a permutation. -/
abbrev Cyc (π : Perm D) := Quotient (SameCycle.setoid π)

instance instDecEqCyc (π : Perm D) : DecidableEq (Cyc π) :=
  @Quotient.decidableEq _ (SameCycle.setoid π) (fun a b => instDecidableRelSameCycle π a b)

instance instFintypeCyc (π : Perm D) : Fintype (Cyc π) :=
  @Quotient.fintype _ _ (SameCycle.setoid π) (fun a b => instDecidableRelSameCycle π a b)

/-- The cycle through a dart. -/
def cyc (π : Perm D) (a : D) : Cyc π := Quotient.mk _ a

theorem cyc_surjective (π : Perm D) : Function.Surjective (cyc π) := Quotient.mk_surjective

theorem cyc_apply (π : Perm D) (a : D) : cyc π (π a) = cyc π a :=
  Quotient.sound (sameCycle_apply_left.2 (SameCycle.refl π a))

theorem sameCycle_map {π h : Perm D} (hc : Commute h π) {a b : D} (hab : SameCycle π a b) :
    SameCycle π (h a) (h b) := by
  obtain ⟨i, rfl⟩ := hab
  refine ⟨i, ?_⟩
  rw [← Perm.mul_apply, ← Perm.mul_apply, (hc.zpow_right i).eq]

/-- The permutation of cycles induced by a commuting permutation. -/
def cycPerm (π h : Perm D) (hc : Commute h π) : Perm (Cyc π) :=
  Quotient.congr h (fun a b => ⟨fun hab => sameCycle_map hc hab, fun hab => by
    have := sameCycle_map hc.inv_left hab
    exact (by simpa only [Perm.inv_apply_self] using this : SameCycle π a b)⟩)

@[simp] theorem cycPerm_cyc (π h : Perm D) (hc : Commute h π) (a : D) :
    cycPerm π h hc (cyc π a) = cyc π (h a) := rfl

variable {σ τ : Perm D}

/-! ## Connectivity -/

theorem compRel_all (hconn : numComp σ τ = 1) (z w : D) : compRel σ τ z w := by
  have hu := (Nat.card_eq_one_iff_unique.mp hconn).1
  exact Quotient.exact (Subsingleton.elim (Quotient.mk _ z) (Quotient.mk _ w))

theorem nonempty_of_conn (hconn : numComp σ τ = 1) : Nonempty D := by
  have hn := (Nat.card_eq_one_iff_unique.mp hconn).2
  obtain ⟨q⟩ := hn
  induction q using Quotient.inductionOn with
  | h a => exact ⟨a⟩

/-- A function constant along `σ` and `τ` on a connected hypermap is constant. -/
theorem const_of_conn {β : Type*} (hconn : numComp σ τ = 1) (k : D → β)
    (hkσ : ∀ u, k (σ u) = k u) (hkτ : ∀ u, k (τ u) = k u) (z w : D) : k z = k w :=
  compRel_of_stab (k := k) hkσ hkτ (compRel_all hconn z w)

end QOU.BringsSurface.HypermapCycles
