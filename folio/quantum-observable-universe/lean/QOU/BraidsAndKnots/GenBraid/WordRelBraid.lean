/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.WordRel
import QOU.BraidsAndKnots.GenBraid.ReadsClass

set_option autoImplicit false

/-!
# Words related by braid moves are equal braids

A word in the letters `σ_i^{±1}` is a braid on `m + 1` strands. Braid moves (`WordRel`) do not
change it: `σ_i^b σ_i^{-b} = 1`; far generators commute (`σ_comm`); and the braid relation
`σ_i σ_{i+1} σ_i = σ_{i+1} σ_i σ_{i+1}` (`σ_braid`) gives its signed forms, in any group:
from `a b a = b a b`,

`a b a⁻¹ = b⁻¹ a b`, `a⁻¹ b a = b a b⁻¹`, `a b⁻¹ a⁻¹ = b⁻¹ a⁻¹ b`, `a⁻¹ b⁻¹ a = b a⁻¹ b⁻¹`,
`a⁻¹ b⁻¹ a⁻¹ = b⁻¹ a⁻¹ b⁻¹`.

## What is a THEOREM here

* `braid_signed` — the signed forms of the braid relation in a group.
* `wordBraid_eq_of_rel` — **words related by braid moves are equal braids.**

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open QOU.LinkCarrier FreeGroup

lemma braid_conj {G : Type*} [Group G] {a b : G} (h : a * b * a = b * a * b) :
    a * b * a⁻¹ = b⁻¹ * a * b ∧ a⁻¹ * b * a = b * a * b⁻¹ := by
  constructor
  · calc a * b * a⁻¹ = b⁻¹ * (b * a * b) * a⁻¹ := by group
      _ = b⁻¹ * (a * b * a) * a⁻¹ := by rw [h]
      _ = b⁻¹ * a * b := by group
  · calc a⁻¹ * b * a = a⁻¹ * (b * a * b) * b⁻¹ := by group
      _ = a⁻¹ * (a * b * a) * b⁻¹ := by rw [h]
      _ = b * a * b⁻¹ := by group

/-- **The signed forms of the braid relation.** -/
theorem braid_signed {G : Type*} [Group G] {a b : G} (h : a * b * a = b * a * b) :
    a * b * a⁻¹ = b⁻¹ * a * b ∧ a⁻¹ * b * a = b * a * b⁻¹ ∧ a * b⁻¹ * a⁻¹ = b⁻¹ * a⁻¹ * b ∧
      a⁻¹ * b⁻¹ * a = b * a⁻¹ * b⁻¹ ∧ a⁻¹ * b⁻¹ * a⁻¹ = b⁻¹ * a⁻¹ * b⁻¹ := by
  have h' : a⁻¹ * b⁻¹ * a⁻¹ = b⁻¹ * a⁻¹ * b⁻¹ := by
    have := congrArg (·⁻¹) h
    simpa [mul_assoc] using this
  obtain ⟨h1, h2⟩ := braid_conj h
  obtain ⟨h3, h4⟩ := braid_conj h'
  simp only [inv_inv] at h3 h4
  exact ⟨h1, h2, h4, h3, h'⟩

/-- The braid of one letter. -/
def letterBraid {m : ℕ} (x : Fin m × Bool) : Braid m := if x.2 then σ x.1 else (σ x.1)⁻¹

/-- The braid of a word. -/
def listBraid {m : ℕ} (l : List (Fin m × Bool)) : Braid m := (l.map letterBraid).prod

lemma listBraid_append {m : ℕ} (l l' : List (Fin m × Bool)) :
    listBraid (l ++ l') = listBraid l * listBraid l' := by
  simp [listBraid]

lemma listBraid_cons {m : ℕ} (x : Fin m × Bool) (l : List (Fin m × Bool)) :
    listBraid (x :: l) = letterBraid x * listBraid l := by
  simp [listBraid]

lemma listBraid_step {m : ℕ} {l l' : List (Fin m × Bool)} (h : WordStep l l') :
    listBraid l = listBraid l' := by
  cases h with
  | cancel u v i b =>
    simp only [listBraid_append, listBraid_cons, letterBraid]
    cases b <;> simp
  | comm u v i j b c hij =>
    simp only [listBraid_append, listBraid_cons, letterBraid]
    have hc := σ_comm i j hij
    have e : ∀ x y : Braid m, x * y = y * x → x⁻¹ * y = y * x⁻¹ := fun x y hxy => by
      calc x⁻¹ * y = x⁻¹ * (y * x) * x⁻¹ := by group
        _ = x⁻¹ * (x * y) * x⁻¹ := by rw [hxy]
        _ = y * x⁻¹ := by group
    have e' : ∀ x y : Braid m, x * y = y * x → x⁻¹ * y⁻¹ = y⁻¹ * x⁻¹ := fun x y hxy => by
      rw [← mul_inv_rev, ← mul_inv_rev, hxy]
    congr 1
    rw [← mul_assoc, ← mul_assoc]
    congr 1
    cases b <;> cases c <;> simp only [Bool.false_eq_true, if_false, if_true]
    · exact e' _ _ hc
    · exact e _ _ hc
    · exact (e _ _ hc.symm).symm
    · exact hc
  | braid u v i j hij a b c hb =>
    simp only [listBraid_append, listBraid_cons, letterBraid]
    obtain ⟨h1, h2, h3, h4, h5⟩ := braid_signed (σ_braid i j hij)
    congr 1
    simp only [← mul_assoc]
    congr 1
    cases a <;> cases b <;> cases c <;> simp only [Bool.false_eq_true, Bool.true_eq_false,
      or_false, false_or, or_self, if_false, if_true] at hb ⊢ <;>
      first
      | exact σ_braid i j hij
      | exact h1 | exact h1.symm | exact h2 | exact h2.symm | exact h3 | exact h3.symm
      | exact h4 | exact h4.symm | exact h5

/-- **Words related by braid moves are equal braids.** -/
theorem listBraid_eq_of_rel {m : ℕ} {l l' : List (Fin m × Bool)} (h : WordRel l l') :
    listBraid l = listBraid l' := by
  induction h with
  | rel a b hab => exact listBraid_step hab
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

lemma mk_eq_listBraid {m : ℕ} (l : List (Fin m × Bool)) :
    (QuotientGroup.mk (FreeGroup.mk l) : Braid m) = listBraid l := by
  induction l with
  | nil => rfl
  | cons x l ih =>
    rw [listBraid_cons, ← ih, show x :: l = [x] ++ l from rfl, ← FreeGroup.mul_mk,
      QuotientGroup.mk_mul]
    congr 1
    obtain ⟨i, b⟩ := x
    cases b
    · show (QuotientGroup.mk (FreeGroup.of i)⁻¹ : Braid m) = (σ i)⁻¹
      rw [QuotientGroup.mk_inv]; rfl
    · rfl

/-- **Words related by braid moves have the same braid**, hence the same closed braid. -/
theorem wordBraid_eq_of_rel {m : ℕ} {l l' : List (Fin m × Bool)} (h : WordRel l l') :
    wordBraid l = wordBraid l' := by
  unfold wordBraid
  rw [mk_eq_listBraid, mk_eq_listBraid, listBraid_eq_of_rel h]

end QOU.MathlibExt.PL
