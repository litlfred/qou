/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import Mathlib.LinearAlgebra.TensorAlgebra.Basic
import Mathlib.LinearAlgebra.TensorProduct.Basic
import Mathlib.Algebra.Group.Units.Basic
import Mathlib.Data.Rat.Defs
import Mathlib.Algebra.BigOperators.Ring.List
import Mathlib.Tactic.NoncommRing
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.LinearCombination

/-!
# The symbol of an iterated integral, and equality modulo products

Let `K` be a field. The **letters** are the elements of `K^× ⊗ ℚ`, a `ℚ`-vector space in which
torsion, such as the sign `-1`, is zero. A **symbol** of weight `n` is an element of the `n`-th
tensor power of the letters; all weights together form the tensor algebra `Sym K`, whose product
is concatenation of tensors.

* `letter a` is `a ⊗ 1` for `a ≠ 0`, and `0` for `a = 0`. The second case is the usual
  regularisation: a factor `a_i - a_j` that vanishes is dropped from the symbol.
* `gsym l`, for `l = [a₀, a₁, …, aₙ, aₙ₊₁]`, is Goncharov's symbol of the iterated integral
  `I(a₀; a₁, …, aₙ; aₙ₊₁)`, defined by the recursion
  `S(I(a₀; a₁ … aₙ; aₙ₊₁)) = Σᵢ S(I(a₀; … âᵢ …; aₙ₊₁)) ⊗ (aᵢ - aᵢ₊₁) - S(I(a₀; … âᵢ …; aₙ₊₁)) ⊗ (aᵢ - aᵢ₋₁)`,
  with `S(I(a₀; ; a₁)) = 1`.
* `Li n x = -S(I(0; x⁻¹, 0, …, 0; 1))`, with `n - 1` zeros. Its value is `-(1 - x) ⊗ x ⊗ ⋯ ⊗ x`.
* `shuffleSpan K` is the span of all shuffle products of two symbols of positive weight: the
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

variable (K : Type*) [Field K] [DecidableEq K]

/-- The letters `K^× ⊗ ℚ`. -/
abbrev Letters := ℚ ⊗[ℤ] Additive Kˣ

/-- Symbols: the tensor algebra over `ℚ` on the letters. -/
abbrev Sym := TensorAlgebra ℚ (Letters K)

variable {K}

/-- The letter of `a : K`: `1 ⊗ a` if `a ≠ 0`, and `0` if `a = 0`. -/
noncomputable def letter (a : K) : Letters K :=
  if h : a = 0 then 0 else (1 : ℚ) ⊗ₜ Additive.ofMul (Units.mk0 a h)

/-- The symbol `ι(a₁) ⊗ ⋯ ⊗ ι(aₙ)` of a word of letters. -/
noncomputable def wordL (w : List (Letters K)) : Sym K :=
  (w.map (TensorAlgebra.ι ℚ)).prod

/-- The elementary tensor `a₁ ⊗ ⋯ ⊗ aₙ` of elements of `K`. -/
noncomputable def word (w : List K) : Sym K :=
  wordL (w.map letter)

/-- One step of Goncharov's recursion at the interior position `i + 1` of `l`: the letter
`(aᵢ₊₁ - aᵢ₊₂) / (aᵢ₊₁ - aᵢ)`, written additively. -/
noncomputable def stepLetter (l : List K) (i : ℕ) : Sym K :=
  TensorAlgebra.ι ℚ (letter (l.getD (i + 1) 0 - l.getD (i + 2) 0)) -
    TensorAlgebra.ι ℚ (letter (l.getD (i + 1) 0 - l.getD i 0))

/-- Goncharov's symbol, with fuel `n`, the number of interior points. -/
noncomputable def gsymAux : ℕ → List K → Sym K
  | 0, _ => 1
  | n + 1, l => ∑ i ∈ Finset.range n.succ, gsymAux n (l.eraseIdx (i + 1)) * stepLetter l i

/-- Goncharov's symbol `S(I(a₀; a₁, …, aₙ; aₙ₊₁))` of `l = [a₀, a₁, …, aₙ, aₙ₊₁]`. -/
noncomputable def gsym (l : List K) : Sym K :=
  gsymAux (l.length - 2) l

/-- The symbol of the classical polylogarithm, `Li_n(x) = -I(0; x⁻¹, 0, …, 0; 1)`. -/
noncomputable def Li (n : ℕ) (x : K) : Sym K :=
  -gsym (0 :: x⁻¹ :: (List.replicate (n - 1) 0 ++ [1]))

/-- `I_{3,1}(x, y) = I(0; x, 0, 0, y; 1)`, Gangl's depth-two weight-four integral. -/
noncomputable def I31 (x y : K) : Sym K :=
  gsym [0, x, 0, 0, y, 1]

/-- All shuffles of two lists. -/
def shuffles {α : Type*} : List α → List α → List (List α)
  | [], w => [w]
  | a :: u, [] => [a :: u]
  | a :: u, b :: w =>
      (shuffles u (b :: w)).map (a :: ·) ++ (shuffles (a :: u) w).map (b :: ·)

/-- The products: the span of the shuffle products of two words of positive length. -/
noncomputable def shuffleSpan (K : Type*) [Field K] : Submodule ℚ (Sym K) :=
  Submodule.span ℚ
    {s | ∃ u w : List (Letters K), u ≠ [] ∧ w ≠ [] ∧ s = ((shuffles u w).map wordL).sum}

/-- Equality of symbols modulo products. -/
def ModProducts (a b : Sym K) : Prop :=
  a - b ∈ shuffleSpan K

@[inherit_doc] scoped infix:50 " ≐ " => ModProducts

/-! ## Computing letters -/

section Letters

variable {K : Type*} [Field K] [DecidableEq K]

@[simp] theorem letter_zero : letter (0 : K) = 0 := by simp [letter]

@[simp] theorem letter_one : letter (1 : K) = 0 := by
  simp only [letter, one_ne_zero, dite_false]
  rw [show Units.mk0 (1 : K) one_ne_zero = 1 from Units.ext rfl, ofMul_one, TensorProduct.tmul_zero]

theorem letter_mul {a b : K} (ha : a ≠ 0) (hb : b ≠ 0) :
    letter (a * b) = letter a + letter b := by
  simp only [letter, ha, hb, mul_ne_zero ha hb, dite_false]
  rw [show Units.mk0 (a * b) (mul_ne_zero ha hb) = Units.mk0 a ha * Units.mk0 b hb from
    Units.ext rfl, ofMul_mul, TensorProduct.tmul_add]

@[simp] theorem letter_inv (a : K) : letter a⁻¹ = -letter a := by
  by_cases ha : a = 0
  · simp [ha]
  simp only [letter, ha, inv_ne_zero ha, dite_false]
  rw [show Units.mk0 a⁻¹ (inv_ne_zero ha) = (Units.mk0 a ha)⁻¹ from Units.ext rfl, ofMul_inv,
    TensorProduct.tmul_neg]

/-- Torsion is zero in `K^× ⊗ ℚ`: the letter of `-1` vanishes. -/
theorem letter_neg_one : letter (-1 : K) = 0 := by
  by_cases h : (-1 : K) = 0
  · simp [letter, h]
  simp only [letter, h, dite_false]
  have hu : Units.mk0 (-1 : K) h * Units.mk0 (-1) h = 1 := Units.ext (by simp)
  have h2 : Additive.ofMul (Units.mk0 (-1 : K) h) + Additive.ofMul (Units.mk0 (-1 : K) h) = 0 := by
    rw [← ofMul_mul, hu, ofMul_one]
  have hx : (2 : ℚ) • ((1 : ℚ) ⊗ₜ[ℤ] Additive.ofMul (Units.mk0 (-1 : K) h)) = 0 := by
    rw [two_smul, ← TensorProduct.tmul_add, h2, TensorProduct.tmul_zero]
  exact (smul_eq_zero.1 hx).resolve_left two_ne_zero

@[simp] theorem letter_neg (a : K) : letter (-a) = letter a := by
  by_cases ha : a = 0
  · simp [ha]
  have h1 : (-1 : K) ≠ 0 := neg_ne_zero.2 one_ne_zero
  rw [show -a = -1 * a by ring, letter_mul h1 ha, letter_neg_one, zero_add]

theorem letter_div {a b : K} (ha : a ≠ 0) (hb : b ≠ 0) :
    letter (a / b) = letter a - letter b := by
  rw [div_eq_mul_inv, letter_mul ha (inv_ne_zero hb), letter_inv, sub_eq_add_neg]

theorem letter_pow {a : K} (ha : a ≠ 0) (n : ℕ) : letter (a ^ n) = n • letter a := by
  induction n with
  | zero => simp
  | succ n ih => rw [pow_succ, letter_mul (pow_ne_zero _ ha) ha, ih, succ_nsmul]

theorem letter_zpow {a : K} (ha : a ≠ 0) (n : ℤ) : letter (a ^ n) = n • letter a := by
  cases n with
  | ofNat m => rw [Int.ofNat_eq_coe, zpow_natCast, letter_pow ha, natCast_zsmul]
  | negSucc m => rw [zpow_negSucc, letter_inv, letter_pow ha, negSucc_zsmul]

omit [DecidableEq K] in
theorem prodZ_ne_zero (l : List (K × ℤ)) (h : ∀ p ∈ l, p.1 ≠ 0) :
    (l.map fun p => p.1 ^ p.2).prod ≠ 0 := by
  refine List.prod_ne_zero fun h0 => ?_
  obtain ⟨q, hq, hq0⟩ := List.mem_map.1 h0
  exact zpow_ne_zero _ (h q hq) hq0

/-- The letter of a product of integer powers of non-zero elements. -/
theorem letter_prodZ (l : List (K × ℤ)) (h : ∀ p ∈ l, p.1 ≠ 0) :
    letter (l.map fun p => p.1 ^ p.2).prod = (l.map fun p => p.2 • letter p.1).sum := by
  induction l with
  | nil => simp
  | cons p l ih =>
    have hp : p.1 ≠ 0 := h p (by simp)
    have hl : ∀ q ∈ l, q.1 ≠ 0 := fun q hq => h q (by simp [hq])
    have hprod : (l.map fun p => p.1 ^ p.2).prod ≠ 0 := by
      refine List.prod_ne_zero fun h0 => ?_
      obtain ⟨q, hq, hq0⟩ := List.mem_map.1 h0
      exact zpow_ne_zero _ (hl q hq) hq0
    simp only [List.map_cons, List.prod_cons, List.sum_cons]
    rw [letter_mul (zpow_ne_zero _ hp) hprod, letter_zpow hp, ih hl]

/-- The symbol of the trilogarithm: `Li₃(a) = -(1 - a) ⊗ a ⊗ a`. -/
theorem Li_three {a : K} (ha : a ≠ 0) :
    Li 3 a = -(TensorAlgebra.ι ℚ (letter (1 - a)) * TensorAlgebra.ι ℚ (letter a) *
      TensorAlgebra.ι ℚ (letter a)) := by
  have e : letter (a⁻¹ - 1) = letter (1 - a) - letter a := by
    by_cases h1 : 1 - a = 0
    · have : a = 1 := by linear_combination -h1
      subst this; simp
    rw [show a⁻¹ - 1 = (1 - a) / a by field_simp, letter_div h1 ha]
  simp only [Li, gsym, gsymAux, List.length_cons, List.length_nil, List.replicate, List.cons_append,
    List.nil_append, Finset.sum_range_succ, Finset.sum_range_zero, zero_add, stepLetter,
    List.eraseIdx_cons_succ, List.eraseIdx_cons_zero, List.getD_cons_succ, List.getD_cons_zero,
    one_mul, sub_zero, zero_sub, sub_self, letter_neg, letter_inv, letter_zero, map_neg, map_zero,
    e, map_sub, mul_zero, add_zero, letter_one, sub_neg_eq_add]
  generalize TensorAlgebra.ι ℚ (letter (1 - a)) = p
  generalize TensorAlgebra.ι ℚ (letter a) = q
  noncomm_ring

omit [DecidableEq K] in
/-- Every shuffle of two non-empty words lies in the span of products. -/
theorem shuffle_mem (u w : List (Letters K)) (hu : u ≠ []) (hw : w ≠ []) :
    ((shuffles u w).map wordL).sum ∈ shuffleSpan K :=
  Submodule.subset_span ⟨u, w, hu, hw, rfl⟩

omit [DecidableEq K] in
/-- The span of products is a `ℚ`-subspace, so twice an element lies in it only if it does. -/
theorem mem_of_two_zsmul_mem {v : Sym K} (h : (2 : ℤ) • v ∈ shuffleSpan K) :
    v ∈ shuffleSpan K := by
  have := (shuffleSpan K).smul_mem ((2 : ℚ)⁻¹) h
  rwa [show (2 : ℤ) • v = (2 : ℚ) • v by rw [two_zsmul, two_smul], smul_smul,
    inv_mul_cancel₀ two_ne_zero, one_smul] at this

end Letters

end MathlibExt.Polylog.Symbol
