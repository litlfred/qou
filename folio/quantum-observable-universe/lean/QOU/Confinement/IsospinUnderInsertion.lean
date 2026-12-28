import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Algebra.Ring.Parity
import Mathlib.Data.Fintype.Pi
import Mathlib.Data.Fintype.Card
import Mathlib.Tactic.Abel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Weak isospin when a braid is inserted

Bean `qou-wkcd`. Weak isospin is not assumed to act on every strand. It acts on a set `S` of strands, and the other
strands do not see it. A state gives every strand a value up or down, and `weightOn S s` is `2 T³` of the state `s`.
An operator from states on `X` to states on `Y` is given by its entries `T s t`.

* `acted_doublet_odd`, `acted_singlet_even`: a doublet needs an odd number of acted strands, a singlet an even number.
  The number of all strands does not matter.
* `swap_weight`: a crossing joins two states that differ by the exchange of two strands. It keeps `2 T³` exactly when
  both strands are acted on or neither is.
* `letter_all_or_none`: so if a power `σ ^ k` commutes with isospin, the two strands it touches are both acted on or
  neither is. `coeff_pos`: this applies to every power `k ≥ 1` when `q > 1`.
* `entry_weight`: an operator that commutes with isospin joins only states with the same `2 T³`.
* `comp_invariant`, `add_invariant`, `smul_invariant`: products and combinations of such operators are again of this
  kind. So any rearrangement by such letters, and any choice of a least one among them, keeps `2 T³`.
* `insertion_parity`: a nonzero operator of this kind changes the number of acted strands by an even number.
* `no_doublet_to_singlet`: so it is zero from a doublet to a singlet, unless what is inserted brings an odd number of
  acted strands.
* `even_power_least_on_singlet`: when a matter strand and a Higgs strand are both acted on and joined by an even power
  of the crossing, the least value is on the singlet, for `q > 1`.
-/

set_option autoImplicit false

namespace QOU.Confinement.IsospinUnderInsertion

open Finset

variable {X Y Z : Type*} [DecidableEq X]

/-- The value `±1` of a strand. -/
def val (b : Bool) : ℤ := if b then 1 else -1

/-- The weight `2 T³` of a state, when isospin acts on the strands in `S`. -/
def weightOn (S : Finset X) (s : X → Bool) : ℤ := ∑ i ∈ S, val (s i)

omit [DecidableEq X] in
theorem weightOn_parity (S : Finset X) (s : X → Bool) : Even (weightOn S s - S.card) := by
  have e : weightOn S s - S.card = ∑ i ∈ S, (val (s i) - 1) := by simp [weightOn]
  rw [e, even_iff_two_dvd]
  refine dvd_sum fun i _ => ?_
  cases s i <;> decide

omit [DecidableEq X] in
/-- **A doublet has an odd number of acted strands.** -/
theorem acted_doublet_odd (S : Finset X) (s : X → Bool) (h : weightOn S s = 1) : Odd S.card := by
  have := weightOn_parity S s
  rw [h, Int.even_sub] at this
  rw [← Nat.not_even_iff_odd]
  intro hn
  exact absurd (this.mpr (by exact_mod_cast hn)) (by decide)

omit [DecidableEq X] in
/-- **A singlet has an even number of acted strands.** -/
theorem acted_singlet_even (S : Finset X) (s : X → Bool) (h : weightOn S s = 0) : Even S.card := by
  have := weightOn_parity S s
  rw [h, zero_sub, even_neg] at this
  exact_mod_cast this

/-- **A crossing keeps `2 T³` exactly when isospin acts on both of its strands or on neither.** -/
theorem swap_weight (S : Finset X) (s : X → Bool) {i j : X} (hs : s i ≠ s j) :
    weightOn S (s ∘ Equiv.swap i j) = weightOn S s ↔ (i ∈ S ↔ j ∈ S) := by
  have hij : i ≠ j := fun e => hs (by rw [e])
  have key : weightOn S (s ∘ Equiv.swap i j) - weightOn S s =
      (if i ∈ S then val (s j) - val (s i) else 0) + (if j ∈ S then val (s i) - val (s j) else 0) := by
    have h : ∀ x, val ((s ∘ Equiv.swap i j) x) - val (s x) =
        (if i = x then val (s j) - val (s i) else 0) + (if j = x then val (s i) - val (s j) else 0) := by
      intro x
      by_cases h1 : i = x
      · subst h1; simp [hij.symm]
      · by_cases h2 : j = x
        · subst h2; simp [hij]
        · simp [h1, h2, Equiv.swap_apply_of_ne_of_ne (Ne.symm h1) (Ne.symm h2)]
    rw [weightOn, weightOn, ← sum_sub_distrib, sum_congr rfl fun x _ => h x, sum_add_distrib,
      sum_ite_eq, sum_ite_eq]
  have hv : val (s i) - val (s j) ≠ 0 := by
    revert hs
    cases s i <;> cases s j <;> simp [val]
  rw [← sub_eq_zero, key]
  by_cases hi : i ∈ S <;> by_cases hj : j ∈ S <;> simp [hi, hj, hv]
  intro h
  exact hv (by linarith)

section Operators

variable {R : Type*} [CommRing R]

/-- An operator with entries `T s t` commutes with the diagonal isospin element, which acts on a state by `q` to the
power `2 T³`. Isospin acts on the strands `S` before and `S'` after. -/
def Invariant (q : Rˣ) (S : Finset X) (S' : Finset Y) (T : (X → Bool) → (Y → Bool) → R) : Prop :=
  ∀ s t, ((q ^ weightOn S s : Rˣ) : R) * T s t = ((q ^ weightOn S' t : Rˣ) : R) * T s t

/-- No power of `q` fixes a nonzero element. This holds for the variable `q`, and in an ordered ring for `q > 1`. -/
def Generic (q : Rˣ) : Prop := ∀ k : ℤ, k ≠ 0 → ∀ x : R, ((q ^ k : Rˣ) : R) * x = x → x = 0

variable {q : Rˣ}

omit [DecidableEq X] in
/-- **An invariant operator joins only states with the same `2 T³`.** -/
theorem entry_weight (hq : Generic q) {S : Finset X} {S' : Finset Y} {T : (X → Bool) → (Y → Bool) → R}
    (hT : Invariant q S S' T) {s : X → Bool} {t : Y → Bool} (h : T s t ≠ 0) :
    weightOn S s = weightOn S' t := by
  by_contra hne
  refine h (hq (weightOn S s - weightOn S' t) (sub_ne_zero.mpr hne) _ ?_)
  have e := congrArg (fun x => ((q ^ (-weightOn S' t) : Rˣ) : R) * x) (hT s t)
  simp only [← mul_assoc, ← Units.val_mul, ← zpow_add] at e
  rw [neg_add_cancel, zpow_zero, Units.val_one, one_mul] at e
  rw [sub_eq_add_neg, add_comm]
  exact e

omit [DecidableEq X] in
/-- **The number of acted strands changes by an even number.** -/
theorem insertion_parity (hq : Generic q) {S : Finset X} {S' : Finset Y} {T : (X → Bool) → (Y → Bool) → R}
    (hT : Invariant q S S' T) {s : X → Bool} {t : Y → Bool} (h : T s t ≠ 0) :
    Even (S.card + S'.card) := by
  have a := weightOn_parity S s
  have b := weightOn_parity S' t
  rw [← entry_weight hq hT h] at b
  have c : Even ((S.card : ℤ) + S'.card) := by
    have e : (S.card : ℤ) + S'.card =
        2 * weightOn S s - ((weightOn S s - S.card) + (weightOn S s - S'.card)) := by ring
    rw [e]
    exact (even_two_mul _).sub (a.add b)
  exact_mod_cast c

omit [DecidableEq X] in
/-- **No invariant operator takes a doublet to a singlet** when the acted strands are those of the doublet before and
those of the singlet after. Here the two are given by their numbers of acted strands, odd and even. -/
theorem no_doublet_to_singlet (hq : Generic q) {S : Finset X} {S' : Finset Y}
    {T : (X → Bool) → (Y → Bool) → R} (hT : Invariant q S S' T) (hS : Odd S.card) (hS' : Even S'.card) :
    T = 0 := by
  funext s t
  by_contra h
  exact Nat.not_even_iff_odd.mpr (hS.add_even hS') (insertion_parity hq hT h)

omit [DecidableEq X] in
theorem add_invariant {S : Finset X} {S' : Finset Y} {T U : (X → Bool) → (Y → Bool) → R}
    (hT : Invariant q S S' T) (hU : Invariant q S S' U) : Invariant q S S' (T + U) := fun s t => by
  simp only [Pi.add_apply, mul_add, hT s t, hU s t]

omit [DecidableEq X] in
theorem smul_invariant {S : Finset X} {S' : Finset Y} {T : (X → Bool) → (Y → Bool) → R} (r : R)
    (hT : Invariant q S S' T) : Invariant q S S' (fun s t => r * T s t) := fun s t => by
  rw [mul_left_comm, hT s t, mul_left_comm]

omit [DecidableEq X] in
/-- **Products of invariant operators are invariant.** So is every word in them, whatever rule chose the word. -/
theorem comp_invariant [Fintype Y] [DecidableEq Y] {S : Finset X} {S' : Finset Y} {S'' : Finset Z}
    {T : (X → Bool) → (Y → Bool) → R} {U : (Y → Bool) → (Z → Bool) → R}
    (hT : Invariant q S S' T) (hU : Invariant q S' S'' U) :
    Invariant q S S'' (fun s u => ∑ t, T s t * U t u) := fun s u => by
  rw [mul_sum, mul_sum]
  refine sum_congr rfl fun t _ => ?_
  rw [← mul_assoc, hT s t, mul_assoc, mul_left_comm, hU t u, mul_left_comm]

/-- The entries of `a σ + b` for the crossing `σ` of the strands `i` and `j`. On equal strands `σ` is `q`. On unequal
strands it exchanges them, and adds `h` times the state for one of the two orders. -/
def letter (q : Rˣ) (h a b : R) (i j : X) [Fintype X] (s t : X → Bool) : R :=
  (if t = s then b + a * (if s i = s j then (q : R) else if s i then h else 0) else 0) +
    if s i ≠ s j ∧ t = s ∘ Equiv.swap i j then a else 0

/-- **All or none.** If `a σ + b` commutes with isospin and `a ≠ 0`, isospin acts on both strands of the crossing or on
neither. -/
theorem letter_all_or_none [Fintype X] (hq : Generic q) {h a b : R} (ha : a ≠ 0) {i j : X} (hij : i ≠ j)
    {S : Finset X} (hT : Invariant q S S (letter q h a b i j)) : i ∈ S ↔ j ∈ S := by
  let s : X → Bool := fun x => decide (x = i)
  have hs : s i ≠ s j := by simp [s, hij.symm]
  have hne : s ∘ Equiv.swap i j ≠ s := by
    intro e
    have := congrFun e i
    simp only [Function.comp, Equiv.swap_apply_left] at this
    exact hs this.symm
  have he : letter q h a b i j s (s ∘ Equiv.swap i j) = a := by simp [letter, hne, hs]
  exact (swap_weight S s hs).mp (entry_weight hq hT (by rw [he]; exact ha)).symm

end Operators

section Powers

variable {R : Type*} [CommRing R]

/-- `σ ^ k = a σ + b`, with `σ² = h σ + 1`. The pair of coefficients. -/
def coeffs (h : R) : ℕ → R × R
  | 0 => (0, 1)
  | k + 1 => (h * (coeffs h k).1 + (coeffs h k).2, (coeffs h k).1)

theorem pow_eq {A : Type*} [Ring A] [Algebra R A] {h : R} {s : A} (hs : s * s = h • s + 1) (k : ℕ) :
    s ^ k = (coeffs h k).1 • s + (coeffs h k).2 • (1 : A) := by
  induction k with
  | zero => simp [coeffs]
  | succ k ih =>
    rw [pow_succ, ih, add_mul, smul_mul_assoc, smul_mul_assoc, one_mul, hs, smul_add, smul_smul, coeffs, add_smul,
      mul_comm h]
    abel

/-- **Every power `k ≥ 1` contains the crossing,** when `h > 0`, which is `q > 1`. -/
theorem coeff_pos [LinearOrder R] [IsStrictOrderedRing R] {h : R} (hh : 0 < h) (k : ℕ) :
    0 < (coeffs h (k + 1)).1 := by
  have key : ∀ k, 0 ≤ (coeffs h k).1 ∧ 0 ≤ (coeffs h k).2 ∧ 0 < (coeffs h k).1 + (coeffs h k).2 ∧
      0 < (coeffs h (k + 1)).1 := by
    intro k
    induction k with
    | zero => simp [coeffs]
    | succ k ih =>
      obtain ⟨h1, h2, h3, h4⟩ := ih
      have e : (coeffs h (k + 1)).2 = (coeffs h k).1 := rfl
      refine ⟨h4.le, by rw [e]; exact h1, by rw [e]; exact add_pos_of_pos_of_nonneg h4 h1, ?_⟩
      change 0 < h * (coeffs h (k + 1)).1 + (coeffs h (k + 1)).2
      rw [e]
      exact add_pos_of_pos_of_nonneg (mul_pos hh h4) h1
  exact (key k).2.2.2

/-- In an ordered ring every `q > 1` is generic. -/
theorem generic_of_one_lt [LinearOrder R] [IsStrictOrderedRing R] {q : Rˣ} (hq : (1 : R) < q) : Generic q := by
  have pos : ∀ n : ℕ, n ≠ 0 → (1 : R) < ((q ^ (n : ℤ) : Rˣ) : R) := fun n hn => by
    rw [zpow_natCast, Units.val_pow_eq_pow_val]
    exact one_lt_pow₀ hq hn
  have done : ∀ n : ℕ, n ≠ 0 → ∀ x : R, ((q ^ (n : ℤ) : Rˣ) : R) * x = x → x = 0 := fun n hn x h => by
    have h0 : (((q ^ (n : ℤ) : Rˣ) : R) - 1) * x = 0 := by rw [sub_mul, h, one_mul, sub_self]
    exact (mul_eq_zero.mp h0).resolve_left (sub_ne_zero.mpr (pos n hn).ne')
  intro k hk x h
  obtain ⟨n, rfl | rfl⟩ := Int.eq_nat_or_neg k
  · exact done n (by simpa using hk) x h
  · refine done n (by simpa using hk) x ?_
    have e := congrArg (fun y => ((q ^ (n : ℤ) : Rˣ) : R) * y) h
    simp only [← mul_assoc, ← Units.val_mul, ← zpow_add] at e
    rw [add_neg_cancel, zpow_zero, Units.val_one, one_mul] at e
    exact e.symm

/-- **The Higgs word `σ ^ 8`,** and every other power `k + 1`: for `q > 1`, if it commutes with isospin, isospin acts on
both of its strands or on neither. -/
theorem power_all_or_none [LinearOrder R] [IsStrictOrderedRing R] {X : Type*} [DecidableEq X] [Fintype X] {q : Rˣ}
    (hq : (1 : R) < q) {h : R} (hh : 0 < h) (k : ℕ) {i j : X} (hij : i ≠ j) {S : Finset X}
    (hT : Invariant q S S (letter q h (coeffs h (k + 1)).1 (coeffs h (k + 1)).2 i j)) : i ∈ S ↔ j ∈ S :=
  letter_all_or_none (generic_of_one_lt hq) (coeff_pos hh k).ne' hij hT

/-- **An even power of the crossing is least on the singlet.** On two strands `σ` is `q` on the triplet and `-p` on the
singlet, with `q p = 1`. For `q > 1` the even power `2 (k + 1)` has a smaller value on the singlet. The Higgs word is
`k = 3`. -/
theorem even_power_least_on_singlet [LinearOrder R] [IsStrictOrderedRing R] {q p : R} (hq : 1 < q) (hqp : q * p = 1)
    (k : ℕ) : (-p) ^ (2 * (k + 1)) < q ^ (2 * (k + 1)) := by
  have q0 : 0 < q := zero_lt_one.trans hq
  have p0 : 0 < p := pos_of_mul_pos_right (by rw [hqp]; exact one_pos) q0.le
  have p1 : p < 1 := by
    by_contra h
    have := mul_lt_mul_of_pos_right hq p0
    linarith [not_lt.mp h]
  rw [(even_two_mul (k + 1)).neg_pow]
  exact pow_lt_pow_left₀ (p1.trans hq) p0.le (by omega)

end Powers

#print axioms swap_weight
#print axioms power_all_or_none
#print axioms no_doublet_to_singlet
#print axioms comp_invariant
#print axioms pow_eq
#print axioms even_power_least_on_singlet
end QOU.Confinement.IsospinUnderInsertion
