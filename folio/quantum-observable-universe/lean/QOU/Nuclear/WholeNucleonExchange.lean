/-
Copyright (c) 2027 Carl Leitner. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Data.Fintype.Perm
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Prod
import Mathlib.Data.Fintype.BigOperators
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring

/-!
# Nucleons that exchange as at `q = 1`

Two facts.

* `exchange_loop_sq`: let `u₁`, `u₂` be the two cups on three doublets, with loop value `δ`.
  If `a + b u` squares to one and satisfies the braid relation, then `b = 0` or `δ² = 4`.
  With `δ = q + q⁻¹` this is `(q² - 1)² = 0` (`exchange_q`).
* `value_relabel`: a rule that moves strands, and acts in any way on a further label such as
  colour, has the same value on a state and on its relabelling. Relabelling spin as isospin takes
  the deuteron kind to two alike nucleons (`deuteron_swap`). That such a rule then gives both the
  same value is put together by hand.
-/

namespace QOU.Nuclear.WholeNucleonExchange

section Exchange

variable {R A : Type*} [CommRing R] [Ring A] [Algebra R A]

/-- The difference of the two sides of the braid relation for `a + b u`. -/
theorem braid_defect (a b δ : R) (u v : A) (hu : u * u = δ • u) (hv : v * v = δ • v)
    (huv : u * v * u = u) (hvu : v * u * v = v) :
    (a • 1 + b • u) * (a • 1 + b • v) * (a • 1 + b • u)
      - (a • 1 + b • v) * (a • 1 + b • u) * (a • 1 + b • v)
      = (b * (a ^ 2 + a * b * δ + b ^ 2)) • (u - v) := by
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hu, hv, huv, hvu,
    smul_add, smul_sub, smul_smul]
  module

/-- The square of `a + b u`. -/
theorem exchange_sq (a b δ : R) (u : A) (hu : u * u = δ • u) :
    (a • 1 + b • u) * (a • 1 + b • u) = (a ^ 2) • (1 : A) + (b * (2 * a + b * δ)) • u := by
  simp only [add_mul, mul_add, smul_mul_assoc, mul_smul_comm, one_mul, mul_one, hu, smul_add,
    smul_smul]
  module

/-- **An exchange that squares to one, satisfies the braid relation and is not a number needs loop
value `±2`.** -/
theorem exchange_loop_sq [IsDomain R] (a b δ : R) (u v : A) (hu : u * u = δ • u) (hv : v * v = δ • v)
    (huv : u * v * u = u) (hvu : v * u * v = v)
    (free : ∀ c : R, c • (u - v) = 0 → c = 0)
    (free₁ : ∀ c d : R, c • (1 : A) + d • u = 0 → c = 0 ∧ d = 0)
    (sq : (a • 1 + b • u) * (a • 1 + b • u) = 1)
    (braid : (a • 1 + b • u) * (a • 1 + b • v) * (a • 1 + b • u)
      = (a • 1 + b • v) * (a • 1 + b • u) * (a • 1 + b • v)) :
    b = 0 ∨ δ ^ 2 = 4 := by
  have hs : (a ^ 2 - 1) • (1 : A) + (b * (2 * a + b * δ)) • u = 0 := by
    rw [exchange_sq a b δ u hu] at sq
    rw [sub_smul, one_smul, sub_add_eq_add_sub, sq, sub_self]
  obtain ⟨h1', sq₂⟩ := free₁ _ _ hs
  have sq₁ : a ^ 2 = 1 := sub_eq_zero.mp h1'
  have h := free _ ((braid_defect a b δ u v hu hv huv hvu).symm.trans (sub_eq_zero.mpr braid))
  rcases mul_eq_zero.mp h with h0 | h1
  · exact Or.inl h0
  rcases mul_eq_zero.mp sq₂ with h0 | h2
  · exact Or.inl h0
  right
  have hb : b ^ 2 = 1 := by linear_combination h1 - a * h2 + sq₁
  linear_combination (-δ ^ 2) * hb + (b * δ - 2 * a) * h2 + 4 * sq₁

/-- With `δ = q + q⁻¹`, loop value `±2` means `q² = 1`. -/
theorem exchange_q [IsDomain R] (q : Rˣ) (h : ((q : R) + ↑q⁻¹) ^ 2 = 4) : (q : R) ^ 2 = 1 := by
  have e := q.mul_inv
  have h0 : ((q : R) ^ 2 - 1) ^ 2 = 0 := by
    linear_combination (q : R) ^ 2 * h - (2 * (q : R) ^ 2 + q * ↑q⁻¹ + 1) * e
  linear_combination pow_eq_zero_iff (two_ne_zero) |>.mp h0

end Exchange

section Relabel

variable {R C L : Type*} [CommRing R] [Fintype C] [Fintype L] {n : ℕ}

/-- A rule that moves the labels `L` of `n` strands by permutations, with coefficients that act in
any way on a further label `C` (colour). -/
def act (K : Equiv.Perm (Fin n) → C → C → R) (ψ : C → (Fin n → L) → R) :
    C → (Fin n → L) → R :=
  fun c l => ∑ p, ∑ c', K p c c' * ψ c' (l ∘ p)

/-- The value of a rule between two states. -/
def value (K : Equiv.Perm (Fin n) → C → C → R) (φ ψ : C → (Fin n → L) → R) : R :=
  ∑ c, ∑ l, φ c l * act K ψ c l

/-- Rename the label of every strand. -/
def relabel (g : Equiv.Perm L) (ψ : C → (Fin n → L) → R) : C → (Fin n → L) → R :=
  fun c l => ψ c (g ∘ l)

/-- **A rule that only moves strands does not see a renaming of the labels.** -/
theorem value_relabel (K : Equiv.Perm (Fin n) → C → C → R) (g : Equiv.Perm L)
    (φ ψ : C → (Fin n → L) → R) :
    value K (relabel g φ) (relabel g ψ) = value K φ ψ := by
  unfold value
  refine Finset.sum_congr rfl fun c _ => ?_
  exact Fintype.sum_equiv (Equiv.arrowCongr (Equiv.refl _) g) _ _ fun l => rfl

end Relabel

section Nucleon

/-- The two states of three spins with total spin one half and third component `s`: antisymmetric in
the first pair, and symmetric in it. -/
def mixed (s : Bool) (x y z : Bool) : ℤ × ℤ :=
  (if x ≠ y ∧ z = s then (if x then 1 else -1) else 0,
   if x = y ∧ x = s ∧ z ≠ s then (if s then 2 else -2)
   else if x ≠ y ∧ z = s then (if s then -1 else 1) else 0)

/-- The nucleon of spin `s` and isospin `t` at `q = 1`: three times the product of the two states
antisymmetric in the first pair, plus the product of the two symmetric in it. Labels are
(spin, isospin). -/
def nucleon (s t : Bool) (l : Fin 3 → Bool × Bool) : ℤ :=
  3 * (mixed s (l 0).1 (l 1).1 (l 2).1).1 * (mixed t (l 0).2 (l 1).2 (l 2).2).1
    + (mixed s (l 0).1 (l 1).1 (l 2).1).2 * (mixed t (l 0).2 (l 1).2 (l 2).2).2

/-- The nucleon is symmetric in its three strands. -/
theorem nucleon_symmetric (s t : Bool) (p : Equiv.Perm (Fin 3)) (l : Fin 3 → Bool × Bool) :
    nucleon s t (l ∘ p) = nucleon s t l := by
  revert s t p l; decide +kernel

/-- Renaming spin as isospin turns the nucleon of spin `s` and isospin `t` into that of spin `t`
and isospin `s`. -/
theorem nucleon_swap (s t : Bool) (l : Fin 3 → Bool × Bool) :
    nucleon s t (fun i => (l i).swap) = nucleon t s l := by
  simp only [nucleon, Prod.fst_swap, Prod.snd_swap]; ring

/-- Two nucleons of spin up, one proton and one neutron, antisymmetric in isospin. -/
def deuteron (l m : Fin 3 → Bool × Bool) : ℤ :=
  nucleon true true l * nucleon true false m - nucleon true false l * nucleon true true m

/-- Two nucleons of isospin up, antisymmetric in spin. -/
def alike (l m : Fin 3 → Bool × Bool) : ℤ :=
  nucleon true true l * nucleon false true m - nucleon false true l * nucleon true true m

/-- **Renaming spin as isospin takes the deuteron kind to two alike nucleons.** -/
theorem deuteron_swap (l m : Fin 3 → Bool × Bool) :
    deuteron (fun i => (l i).swap) (fun i => (m i).swap) = alike l m := by
  simp only [deuteron, alike, nucleon_swap]

end Nucleon

end QOU.Nuclear.WholeNucleonExchange
