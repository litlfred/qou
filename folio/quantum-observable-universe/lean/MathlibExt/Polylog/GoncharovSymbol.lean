/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.TensorAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.GroupWithZero.Units.Basic
import Mathlib.Algebra.BigOperators.Ring.List
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.LinearCombination
import Mathlib.LinearAlgebra.TensorProduct.Map

/-!
# The symbol of an iterated integral, and equality modulo products

Let `R` be a commutative ring. The **letters** are the elements of `Rˣ ⊗ ℚ`, a `ℚ`-vector space
in which torsion, such as the sign `-1`, is zero. A **symbol** of weight `n` is an element of the
`n`-th tensor power of the letters; all weights together form the tensor algebra `Sym R`, whose
product is concatenation of tensors. Over a field `K`, the letters are `K^× ⊗ ℚ`, as in the source.

* `letter a` is `1 ⊗ a` for a unit `a`, and `0` otherwise. Over a field the second case is `a = 0`,
  the usual regularisation: a factor `a_i - a_j` that vanishes is dropped from the symbol.
* `gsym l`, for `l = [a₀, a₁, …, aₙ, aₙ₊₁]`, is Goncharov's symbol of the iterated integral
  `I(a₀; a₁, …, aₙ; aₙ₊₁)`, defined by the recursion
  `S(I(a₀; a₁ … aₙ; aₙ₊₁)) = Σᵢ S(I(a₀; … âᵢ …; aₙ₊₁)) ⊗ (aᵢ - aᵢ₊₁) - S(I(a₀; … âᵢ …; aₙ₊₁)) ⊗ (aᵢ - aᵢ₋₁)`,
  with `S(I(a₀; ; a₁)) = 1`.
* `Li n x = -S(I(0; x⁻¹, 0, …, 0; 1))`, with `n - 1` zeros, where `x⁻¹` is `Ring.inverse x`.
  For `x` and `1 - x` units its value is `-(1 - x) ⊗ x ⊗ ⋯ ⊗ x` (`Li_three`).
* `shuffleSpan R` is the span of all shuffle products of two symbols of positive weight: the
  symbols of products of functions of lower weight. `a ≐ b` (`ModProducts`) means `a - b` lies in
  it. The source's "modulo products" means modulo shuffle products of symbols of functions, a
  priori a smaller span. For symbols of functions the two agree: the projector of
  Duhr–Gangl–Rhodes, whose kernel is the span of all shuffles, maps the symbol of a function to the
  symbol of a function, so a symbol of a function that lies in the span of all shuffles is a
  combination of shuffles of symbols of functions.

The definitions follow Goncharov, *Galois symmetries of fundamental groupoids and noncommutative
geometry*, Duke Math. J. 128 (2005), §2, in the form recalled by Gangl, *Multiple polylogarithms in
weight 4*, arXiv:1609.05557, §3.3, eq. (1), whose nine-term symbol of `I_{3,1}(x, y)` is
`gsym [0, x, 0, 0, y, 1]`.

-- Ref: [gangl2016-weight4] §1 (conventions), §3.3 (the symbol)
-/

set_option autoImplicit false

namespace MathlibExt.Polylog.Symbol

open TensorProduct

variable (R : Type*) [CommRing R]

/-- The letters `Rˣ ⊗ ℚ`. -/
abbrev Letters := ℚ ⊗[ℤ] Additive Rˣ

/-- Symbols: the tensor algebra over `ℚ` on the letters. -/
abbrev Sym := TensorAlgebra ℚ (Letters R)

variable {R} [DecidablePred (IsUnit : R → Prop)]

/-- The letter of `a : R`: `1 ⊗ a` if `a` is a unit, and `0` otherwise. -/
noncomputable def letter (a : R) : Letters R :=
  if h : IsUnit a then (1 : ℚ) ⊗ₜ Additive.ofMul h.unit else 0

/-- The symbol `ι(a₁) ⊗ ⋯ ⊗ ι(aₙ)` of a word of letters. -/
noncomputable def wordL (w : List (Letters R)) : Sym R :=
  (w.map (TensorAlgebra.ι ℚ)).prod

/-- The elementary tensor `a₁ ⊗ ⋯ ⊗ aₙ` of elements of `R`. -/
noncomputable def word (w : List R) : Sym R :=
  wordL (w.map letter)

/-- One step of Goncharov's recursion at the interior position `i + 1` of `l`: the letter
`(aᵢ₊₁ - aᵢ₊₂) / (aᵢ₊₁ - aᵢ)`, written additively. -/
noncomputable def stepLetter (l : List R) (i : ℕ) : Sym R :=
  TensorAlgebra.ι ℚ (letter (l.getD (i + 1) 0 - l.getD (i + 2) 0)) -
    TensorAlgebra.ι ℚ (letter (l.getD (i + 1) 0 - l.getD i 0))

/-- Goncharov's symbol, with fuel `n`, the number of interior points. -/
noncomputable def gsymAux : ℕ → List R → Sym R
  | 0, _ => 1
  | n + 1, l => ∑ i ∈ Finset.range n.succ, gsymAux n (l.eraseIdx (i + 1)) * stepLetter l i

/-- Goncharov's symbol `S(I(a₀; a₁, …, aₙ; aₙ₊₁))` of `l = [a₀, a₁, …, aₙ, aₙ₊₁]`. -/
noncomputable def gsym (l : List R) : Sym R :=
  gsymAux (l.length - 2) l

/-- The symbol of the classical polylogarithm, `Li_n(x) = -I(0; x⁻¹, 0, …, 0; 1)`. -/
noncomputable def Li (n : ℕ) (x : R) : Sym R :=
  -gsym (0 :: Ring.inverse x :: (List.replicate (n - 1) 0 ++ [1]))

/-- `I_{3,1}(x, y) = I(0; x, 0, 0, y; 1)`, Gangl's depth-two weight-four integral. -/
noncomputable def I31 (x y : R) : Sym R :=
  gsym [0, x, 0, 0, y, 1]

/-- All shuffles of two lists. -/
def shuffles {α : Type*} : List α → List α → List (List α)
  | [], w => [w]
  | a :: u, [] => [a :: u]
  | a :: u, b :: w =>
      (shuffles u (b :: w)).map (a :: ·) ++ (shuffles (a :: u) w).map (b :: ·)

/-- The products: the span of the shuffle products of two words of positive length. -/
noncomputable def shuffleSpan (R : Type*) [CommRing R] : Submodule ℚ (Sym R) :=
  Submodule.span ℚ
    {s | ∃ u w : List (Letters R), u ≠ [] ∧ w ≠ [] ∧ s = ((shuffles u w).map wordL).sum}

/-- Equality of symbols modulo products. -/
def ModProducts (a b : Sym R) : Prop :=
  a - b ∈ shuffleSpan R

@[inherit_doc] scoped infix:50 " ≐ " => ModProducts

/-! ## Computing letters -/

section Letters

variable {R : Type*} [CommRing R] [DecidablePred (IsUnit : R → Prop)]

@[simp] theorem letter_one : letter (1 : R) = 0 := by
  simp only [letter, isUnit_one, dite_true]
  rw [show (isUnit_one : IsUnit (1 : R)).unit = 1 from Units.ext rfl, ofMul_one,
    TensorProduct.tmul_zero]

theorem letter_of_not_isUnit {a : R} (h : ¬IsUnit a) : letter a = 0 := by
  simp [letter, h]

@[simp] theorem letter_zero : letter (0 : R) = 0 := by
  by_cases h : IsUnit (0 : R)
  · rw [show (0 : R) = 1 from isUnit_zero_iff.1 h, letter_one]
  · exact letter_of_not_isUnit h

theorem letter_mul {a b : R} (ha : IsUnit a) (hb : IsUnit b) :
    letter (a * b) = letter a + letter b := by
  simp only [letter, ha, hb, ha.mul hb, dite_true]
  rw [show (ha.mul hb).unit = ha.unit * hb.unit from Units.ext rfl, ofMul_mul,
    TensorProduct.tmul_add]

/-- The letter of an inverse: if `a * b = 1` then `letter b = -letter a`. -/
theorem letter_inv_of_mul {a b : R} (h : a * b = 1) : letter b = -letter a := by
  have ha : IsUnit a := IsUnit.of_mul_eq_one (a := a) b h
  have hb : IsUnit b := IsUnit.of_mul_eq_one_right (b := b) a h
  have := letter_mul ha hb
  rw [h, letter_one] at this
  exact eq_neg_of_add_eq_zero_right this.symm

/-- Torsion is zero in `Rˣ ⊗ ℚ`: the letter of `-1` vanishes. -/
theorem letter_neg_one : letter (-1 : R) = 0 := by
  have h2 : letter (-1 : R) + letter (-1) = 0 := by
    rw [← letter_mul isUnit_one.neg isUnit_one.neg, neg_one_mul, neg_neg, letter_one]
  have hx : (2 : ℚ) • letter (-1 : R) = 0 := by rw [two_smul, h2]
  exact (eq_zero_or_eq_zero_of_smul_eq_zero hx).resolve_left two_ne_zero

@[simp] theorem letter_neg (a : R) : letter (-a) = letter a := by
  by_cases ha : IsUnit a
  · rw [show -a = -1 * a by ring, letter_mul isUnit_one.neg ha, letter_neg_one, zero_add]
  · rw [letter_of_not_isUnit ha, letter_of_not_isUnit (fun h => ha (by simpa using h.neg))]

theorem letter_pow {a : R} (ha : IsUnit a) (n : ℕ) : letter (a ^ n) = n • letter a := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ, letter_mul (ha.pow _) ha, ih, succ_nsmul]

omit [DecidablePred (IsUnit : R → Prop)] in
theorem isUnit_prodN (l : List (R × ℕ)) (h : ∀ p ∈ l, IsUnit p.1) :
    IsUnit (l.map fun p => p.1 ^ p.2).prod := by
  induction l with
  | nil => simp
  | cons p l ih =>
    simp only [List.map_cons, List.prod_cons]
    exact ((h p (by simp)).pow _).mul (ih fun q hq => h q (by simp [hq]))

/-- The letter of a product of powers of units. -/
theorem letter_prodN (l : List (R × ℕ)) (h : ∀ p ∈ l, IsUnit p.1) :
    letter (l.map fun p => p.1 ^ p.2).prod = (l.map fun p => p.2 • letter p.1).sum := by
  induction l with
  | nil => simp
  | cons p l ih =>
    have hp : IsUnit p.1 := h p (by simp)
    have hl : ∀ q ∈ l, IsUnit q.1 := fun q hq => h q (by simp [hq])
    simp only [List.map_cons, List.prod_cons, List.sum_cons]
    rw [letter_mul (hp.pow _) (isUnit_prodN l hl), letter_pow hp, ih hl]

/-- The symbol of the trilogarithm: `Li₃(a) = -(1 - a) ⊗ a ⊗ a` for units `a` and `1 - a`. -/
theorem Li_three {a : R} (ha : IsUnit a) (h1 : IsUnit (1 - a)) :
    Li 3 a = -(TensorAlgebra.ι ℚ (letter (1 - a)) * TensorAlgebra.ι ℚ (letter a) *
      TensorAlgebra.ι ℚ (letter a)) := by
  have hv : a * Ring.inverse a = 1 := Ring.mul_inverse_cancel a ha
  have lv : letter (Ring.inverse a) = -letter a := letter_inv_of_mul hv
  have e : letter (Ring.inverse a - 1) = letter (1 - a) - letter a := by
    rw [show Ring.inverse a - 1 = (1 - a) * Ring.inverse a by linear_combination hv,
      letter_mul h1 (isUnit_ringInverse.2 ha), lv, ← sub_eq_add_neg]
  simp only [Li, gsym, gsymAux, List.length_cons, List.length_nil, List.replicate, List.cons_append,
    List.nil_append, Finset.sum_range_succ, Finset.sum_range_zero, zero_add, stepLetter,
    List.eraseIdx_cons_succ, List.eraseIdx_cons_zero, List.getD_cons_succ, List.getD_cons_zero,
    one_mul, sub_zero, zero_sub, sub_self, letter_neg, lv, letter_zero, map_neg, map_zero,
    e, map_sub, mul_zero, add_zero, letter_one, sub_neg_eq_add]
  generalize TensorAlgebra.ι ℚ (letter (1 - a)) = p
  generalize TensorAlgebra.ι ℚ (letter a) = q
  noncomm_ring

/-- The symbol of the tetralogarithm: `Li₄(a) = -(1 - a) ⊗ a ⊗ a ⊗ a` for units `a` and `1 - a`. -/
theorem Li_four {a : R} (ha : IsUnit a) (h1 : IsUnit (1 - a)) :
    Li 4 a = -(TensorAlgebra.ι ℚ (letter (1 - a)) * TensorAlgebra.ι ℚ (letter a) *
      TensorAlgebra.ι ℚ (letter a) * TensorAlgebra.ι ℚ (letter a)) := by
  have hv : a * Ring.inverse a = 1 := Ring.mul_inverse_cancel a ha
  have lv : letter (Ring.inverse a) = -letter a := letter_inv_of_mul hv
  have e : letter (Ring.inverse a - 1) = letter (1 - a) - letter a := by
    rw [show Ring.inverse a - 1 = (1 - a) * Ring.inverse a by linear_combination hv,
      letter_mul h1 (isUnit_ringInverse.2 ha), lv, ← sub_eq_add_neg]
  simp only [Li, gsym, gsymAux, List.length_cons, List.length_nil, List.replicate, List.cons_append,
    List.nil_append, Finset.sum_range_succ, Finset.sum_range_zero, zero_add, stepLetter,
    List.eraseIdx_cons_succ, List.eraseIdx_cons_zero, List.getD_cons_succ, List.getD_cons_zero,
    one_mul, sub_zero, zero_sub, sub_self, letter_neg, lv, letter_zero, map_neg, map_zero,
    e, map_sub, mul_zero, add_zero, letter_one, sub_neg_eq_add]
  generalize TensorAlgebra.ι ℚ (letter (1 - a)) = p
  generalize TensorAlgebra.ι ℚ (letter a) = q
  noncomm_ring

omit [DecidablePred (IsUnit : R → Prop)] in
/-- Every shuffle of two non-empty words lies in the span of products. -/
theorem shuffle_mem (u w : List (Letters R)) (hu : u ≠ []) (hw : w ≠ []) :
    ((shuffles u w).map wordL).sum ∈ shuffleSpan R :=
  Submodule.subset_span ⟨u, w, hu, hw, rfl⟩

omit [DecidablePred (IsUnit : R → Prop)] in
/-- The span of products is a `ℚ`-subspace, so a non-zero integer multiple of an element lies in
it only if the element does. -/
theorem mem_of_zsmul_mem {n : ℤ} (hn : n ≠ 0) {v : Sym R} (h : n • v ∈ shuffleSpan R) :
    v ∈ shuffleSpan R := by
  have := (shuffleSpan R).smul_mem ((n : ℚ)⁻¹) h
  rwa [← Int.cast_smul_eq_zsmul ℚ, smul_smul, inv_mul_cancel₀ (Int.cast_ne_zero.2 hn),
    one_smul] at this

end Letters

end MathlibExt.Polylog.Symbol
