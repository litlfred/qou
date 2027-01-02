/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# A gyrator between a proton and a neutron from a crossing (bean qou-6ldx)

A strand has two isospin states, `0` and `1`. `cross q p` is the braiding on two strands, with `p` the inverse of `q`; it
has the eigenvalues `q` and `-p`. A state of two strands is a function of the two labels.

* `cross_skein`: `(σ - q)(σ + p) = 0`.
* `order_gyrator`: a crossing followed by the exchange of the two places, minus the same seen from the other side, is the
  gyrator of strength `q - p` on the two states with unlike labels, and zero on like labels.
* `gyrator_no_energy`: that difference has the value zero in every real state.
* `unlike_det`: one plus that difference has determinant `1 + (q - p)²` on the unlike states.
* `singlet_passes`, `passes_singlet`: a pair of isospin zero passes a strand with a factor `q`.
* `nucleon_cross`: for two nucleons, each made of a pair of isospin zero and one more strand, the nine crossings of one nucleon
  with the other are `q⁴` times one crossing of the two single strands.
* `bond_like`, `bond_singlet`, `bond_triplet`: the bond `q - σ` is `q + p` on the pair of isospin zero and zero on the three
  states of isospin one.
* `order_singlet`: the gyrator moves the pair of isospin zero out of itself.

At most `q p = 1` is used. No measured value is used.
-/

namespace QOU.Nuclear.ExchangeGyrator

variable {R : Type*} [CommRing R]

/-- The crossing of two strands with two isospin states. -/
def cross (q p : R) (ψ : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R := fun a b =>
  if a = b then q * ψ a b else if a = 0 then (q - p) * ψ a b + ψ b a else ψ b a

/-- The exchange of the two places. -/
def flip (ψ : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R := fun a b => ψ b a

theorem cross_skein {q p : R} (h : q * p = 1) (ψ : Fin 2 → Fin 2 → R) (a b : Fin 2) :
    cross q p (cross q p ψ) a b = (q - p) * cross q p ψ a b + ψ a b := by
  fin_cases a <;> fin_cases b <;> simp [cross]
  · linear_combination (ψ 0 0) * h
  · linear_combination (ψ 1 1) * h

/-- The crossing as an operator that leaves the places fixed, minus the same operator with the two places exchanged. -/
def order (q p : R) (ψ : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R := fun a b =>
  flip (cross q p ψ) a b - cross q p (flip ψ) a b

/-- **The gyrator.** -/
theorem order_gyrator (q p : R) (ψ : Fin 2 → Fin 2 → R) :
    order q p ψ 0 0 = 0 ∧ order q p ψ 1 1 = 0 ∧
      order q p ψ 0 1 = -((q - p) * ψ 1 0) ∧ order q p ψ 1 0 = (q - p) * ψ 0 1 := by
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [order, flip, cross]

theorem gyrator_no_energy (q p : R) (ψ : Fin 2 → Fin 2 → R) : ∑ a, ∑ b, ψ a b * order q p ψ a b = 0 := by
  obtain ⟨h0, h1, h2, h3⟩ := order_gyrator q p ψ
  simp only [Fin.sum_univ_two, h0, h1, h2, h3]
  ring

/-- The state with label `a` on the first strand and `b` on the second. -/
def pt (a b : Fin 2) : Fin 2 → Fin 2 → R := fun x y => if x = a ∧ y = b then 1 else 0

/-- The determinant of `1 + order` on the two unlike states. -/
theorem unlike_det (q p : R) :
    (1 + order q p (pt 0 1) 0 1) * (1 + order q p (pt 1 0) 1 0) - order q p (pt 1 0) 0 1 * order q p (pt 0 1) 1 0 =
      1 + (q - p) ^ 2 := by
  simp [(order_gyrator q p _).2.2.1, (order_gyrator q p _).2.2.2, pt]
  ring

/-- The pair of isospin zero. -/
def singlet (q : R) : Fin 2 → Fin 2 → R := fun a b => if a = b then 0 else if a = 0 then 1 else -q

/-- **A strand passes a pair of isospin zero with a factor `q`.** The strand starts on the left. -/
theorem passes_singlet (q p : R) (x : Fin 2 → R) (a b c : Fin 2) :
    cross q p (fun b c => cross q p (fun a b => x a * singlet q b c) a b) b c = q * (singlet q a b * x c) := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [cross, singlet] <;> ring1

/-- The same with the pair on the left. -/
theorem singlet_passes (q p : R) (x : Fin 2 → R) (a b c : Fin 2) :
    cross q p (fun a b => cross q p (fun b c => singlet q a b * x c) b c) a b = q * (x a * singlet q b c) := by
  fin_cases a <;> fin_cases b <;> fin_cases c <;> simp [cross, singlet] <;> ring1

theorem cross_smul (q p k : R) (ψ : Fin 2 → Fin 2 → R) (a b : Fin 2) :
    cross q p (fun a b => k * ψ a b) a b = k * cross q p ψ a b := by
  unfold cross
  split_ifs <;> ring

section Nucleons

/-- The states of six strands. -/
abbrev Six (R : Type*) := Fin 2 → Fin 2 → Fin 2 → Fin 2 → Fin 2 → Fin 2 → R

def x12 (q p : R) (T : Six R) : Six R := fun a b c d e f => cross q p (fun a b => T a b c d e f) a b
def x23 (q p : R) (T : Six R) : Six R := fun a b c d e f => cross q p (fun b c => T a b c d e f) b c
def x34 (q p : R) (T : Six R) : Six R := fun a b c d e f => cross q p (fun c d => T a b c d e f) c d
def x45 (q p : R) (T : Six R) : Six R := fun a b c d e f => cross q p (fun d e => T a b c d e f) d e
def x56 (q p : R) (T : Six R) : Six R := fun a b c d e f => cross q p (fun e f => T a b c d e f) e f

/-- Two nucleons, the strands `1 2 3` and `4 5 6`. In each the first two strands form a pair of isospin zero, and `ψ` is the
state of the two single strands. -/
def two (q : R) (ψ : Fin 2 → Fin 2 → R) : Six R := fun a b c d e f => singlet q a b * singlet q d e * ψ c f

/-- The nine crossings that take the first nucleon past the second. -/
def pass (q p : R) (T : Six R) : Six R :=
  x34 q p (x45 q p (x23 q p (x34 q p (x12 q p (x23 q p (x56 q p (x45 q p (x34 q p T))))))))

/-- **Two nucleons cross like two strands.** -/
theorem nucleon_cross (q p : R) (ψ : Fin 2 → Fin 2 → R) :
    pass q p (two q ψ) = fun a b c d e f => q ^ 4 * two q (cross q p ψ) a b c d e f := by
  have h0 : two q ψ = fun a b c d e f => (singlet q a b * ψ c f) * singlet q d e := by
    funext a b c d e f; simp only [two]; ring
  have h1 : x45 q p (x34 q p (two q ψ)) = fun a b c d e f => (q * singlet q c d * singlet q a b) * ψ e f := by
    rw [h0]; funext a b c d e f
    exact (passes_singlet q p (fun c => singlet q a b * ψ c f) c d e).trans (by ring)
  have h2 : x56 q p (x45 q p (x34 q p (two q ψ))) =
      fun a b c d e f => singlet q a b * (q * singlet q c d * cross q p ψ e f) := by
    rw [h1]; funext a b c d e f
    exact (cross_smul q p _ ψ e f).trans (by ring)
  have h3 : x12 q p (x23 q p (x56 q p (x45 q p (x34 q p (two q ψ))))) =
      fun a b c d e f => singlet q b c * (q ^ 2 * singlet q a d * cross q p ψ e f) := by
    rw [h2]; funext a b c d e f
    exact (singlet_passes q p (fun c => q * singlet q c d * cross q p ψ e f) a b c).trans (by ring)
  have h4 : x23 q p (x34 q p (x12 q p (x23 q p (x56 q p (x45 q p (x34 q p (two q ψ))))))) =
      fun a b c d e f => singlet q c d * (q ^ 3 * singlet q a b * cross q p ψ e f) := by
    rw [h3]; funext a b c d e f
    exact (singlet_passes q p (fun d => q ^ 2 * singlet q a d * cross q p ψ e f) b c d).trans (by ring)
  unfold pass
  rw [h4]; funext a b c d e f
  exact (singlet_passes q p (fun e => q ^ 3 * singlet q a b * cross q p ψ e f) c d e).trans (by simp only [two]; ring)

end Nucleons

/-- The bond `q - σ`. -/
def bond (q p : R) (ψ : Fin 2 → Fin 2 → R) : Fin 2 → Fin 2 → R := fun a b => q * ψ a b - cross q p ψ a b

/-- The bond is zero between like labels. -/
theorem bond_like (q p : R) (ψ : Fin 2 → Fin 2 → R) (a : Fin 2) : bond q p ψ a a = 0 := by simp [bond, cross]

/-- The bond is `q + p` on the pair of isospin zero. -/
theorem bond_singlet {q p : R} (h : q * p = 1) (a b : Fin 2) :
    bond q p (singlet q) a b = (q + p) * singlet q a b := by
  fin_cases a <;> fin_cases b <;> simp [bond, cross, singlet]
  · ring
  · linear_combination h

/-- The unlike state of isospin one. -/
def triplet (q : R) : Fin 2 → Fin 2 → R := fun a b => if a = b then 0 else if a = 0 then q else 1

/-- The bond is zero on the unlike state of isospin one, as it is between like labels. -/
theorem bond_triplet {q p : R} (h : q * p = 1) (a b : Fin 2) : bond q p (triplet q) a b = 0 := by
  fin_cases a <;> fin_cases b <;> simp [bond, cross, triplet]
  linear_combination h

/-- The gyrator does not keep the isospin: it sends the pair of isospin zero to a state that is not a multiple of it, unless
`(q - p)(q² + 1)` vanishes. -/
theorem order_singlet (q p : R) :
    order q p (singlet q) 0 1 * singlet q 1 0 - order q p (singlet q) 1 0 * singlet q 0 1 =
      -((q - p) * (q ^ 2 + 1)) := by
  simp [(order_gyrator q p _).2.2.1, (order_gyrator q p _).2.2.2, singlet]
  ring

end QOU.Nuclear.ExchangeGyrator
