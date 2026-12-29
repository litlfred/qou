import Mathlib.Data.Nat.Choose.Central
import Mathlib.Data.Nat.Choose.Sum
import Mathlib.Algebra.BigOperators.NatAntidiagonal
import Mathlib.Tactic.LinearCombination
import Mathlib.Algebra.BigOperators.Ring.Finset
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Closed walks on the cubic lattices and their recurrences

The numbers of closed walks (Guttmann 2010, equations (14)–(17)) and the recurrences with polynomial
coefficients they satisfy. All statements are over `ℤ`; no walk is divided by anything.

* `diamondWalks n`: closed walks of length `2n` on the diamond lattice; `diamond_rec`.
* `honeycombWalks n`: closed walks of length `2n` on the honeycomb lattice; `honeycomb_rec`.
* `scWalks n = C(2n,n) · honeycombWalks n`: simple cubic, length `2n`; `sc_rec`.
* `bccWalks n = C(2n,n)³`: body-centred cubic, length `2n`; `bcc_rec`.
* `fccWalks n`: face-centred cubic, length `n`, the binomial transform of the diamond numbers;
  `fcc_rec`.

The first two recurrences come from the products `C(i+j,i)² C(2i,i) C(2j,j)` summed over
`i + j = n`: multiplying by `i³` lowers `i` by one (`sum_cube_mul`). Nothing is summed by a computer
algebra certificate with denominators.
-/

namespace LatticeWalk

open Finset

/-- Closed walks of length `2n` on the diamond lattice. -/
def diamondWalks (n : ℕ) : ℤ :=
  ∑ p ∈ antidiagonal n, ((p.1 + p.2).choose p.1 : ℤ) ^ 2 * p.1.centralBinom * p.2.centralBinom

/-- Closed walks of length `2n` on the honeycomb lattice. -/
def honeycombWalks (n : ℕ) : ℤ := ∑ p ∈ antidiagonal n, ((p.1 + p.2).choose p.1 : ℤ) ^ 2 * p.1.centralBinom

/-- Closed walks of length `2n` on the simple cubic lattice. -/
def scWalks (n : ℕ) : ℤ := n.centralBinom * honeycombWalks n

/-- Closed walks of length `2n` on the body-centred cubic lattice. -/
def bccWalks (n : ℕ) : ℤ := (n.centralBinom : ℤ) ^ 3

theorem centralBinom_rec (n : ℕ) : ((n : ℤ) + 1) * (n + 1).centralBinom = 2 * (2 * n + 1) * n.centralBinom := by
  exact_mod_cast Nat.succ_mul_centralBinom_succ n

theorem choose_left (i j : ℕ) : ((i : ℤ) + 1) * ((i + 1 + j).choose (i + 1) : ℤ) = (i + j + 1) * (i + j).choose i := by
  have h := Nat.add_one_mul_choose_eq (i + j) i
  rw [show i + j + 1 = i + 1 + j by omega] at h
  have h' : ((i : ℤ) + 1 + j) * (i + j).choose i = (i + 1 + j).choose (i + 1) * (i + 1) := by exact_mod_cast h
  linear_combination -h'

theorem choose_right (i j : ℕ) : ((j : ℤ) + 1) * ((i + (j + 1)).choose i : ℤ) = (i + j + 1) * (i + j).choose i := by
  have h := choose_left j i
  rw [show (j + 1 + i).choose (j + 1) = (i + (j + 1)).choose i by rw [Nat.add_comm, Nat.choose_symm_add],
    show (j + i).choose j = (i + j).choose i by rw [Nat.add_comm, Nat.choose_symm_add]] at h
  linear_combination h

/-! ## Moving a factor `i³` -/

/-- The product `C(i+j,i)² C(2i,i) y(j)`. -/
def term (y : ℕ → ℤ) (i j : ℕ) : ℤ := ((i + j).choose i : ℤ) ^ 2 * i.centralBinom * y j

theorem term_left (y : ℕ → ℤ) (i j : ℕ) :
    ((i : ℤ) + 1) ^ 3 * term y (i + 1) j = 2 * (2 * i + 1) * (i + j + 1) ^ 2 * term y i j := by
  have h1 := choose_left i j; have h2 := centralBinom_rec i
  have h3 := congrArg (· ^ 2) h1; try dsimp only at h3
  unfold term
  linear_combination ((i : ℤ) + 1) * (i + 1).centralBinom * y j * h3 + (i + j + 1) ^ 2 * (i + j).choose i ^ 2 * y j * h2

/-- Multiplying by `i³` lowers `i` by one. -/
theorem sum_cube_mul (y : ℕ → ℤ) (P : ℤ → ℤ → ℤ) (n : ℕ) :
    ∑ p ∈ antidiagonal (n + 1), (p.1 : ℤ) ^ 3 * P p.1 p.2 * term y p.1 p.2
      = ((n : ℤ) + 1) ^ 2 * ∑ p ∈ antidiagonal n, 2 * (2 * p.1 + 1) * P (p.1 + 1) p.2 * term y p.1 p.2 := by
  rw [Nat.sum_antidiagonal_succ, mul_sum]
  simp only [Nat.cast_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_mul, zero_add]
  refine sum_congr rfl fun p hp => ?_
  have h : (p.1 : ℤ) + p.2 = n := by exact_mod_cast mem_antidiagonal.1 hp
  have := term_left y p.1 p.2
  rw [h] at this
  push_cast; linear_combination P (p.1 + 1) p.2 * this

/-! ## The honeycomb lattice -/

theorem honeycomb_eq (n : ℕ) : honeycombWalks n = ∑ p ∈ antidiagonal n, term (fun _ => 1) p.1 p.2 :=
  sum_congr rfl fun p _ => by rw [term, mul_one]

theorem sum_sq_mul (P : ℤ → ℤ → ℤ) (n : ℕ) :
    ∑ p ∈ antidiagonal (n + 1), (p.2 : ℤ) ^ 2 * P p.1 p.2 * term (fun _ => 1) p.1 p.2
      = ((n : ℤ) + 1) ^ 2 * ∑ p ∈ antidiagonal n, P p.1 (p.2 + 1) * term (fun _ => 1) p.1 p.2 := by
  rw [Nat.sum_antidiagonal_succ', mul_sum]
  simp only [Nat.cast_zero, ne_eq, OfNat.ofNat_ne_zero, not_false_eq_true, zero_pow, zero_mul, zero_add]
  refine sum_congr rfl fun p hp => ?_
  have h : (p.1 : ℤ) + p.2 = n := by exact_mod_cast mem_antidiagonal.1 hp
  have h3 := congrArg (· ^ 2) (choose_right p.1 p.2); try dsimp only at h3
  rw [h] at h3
  unfold term; push_cast; linear_combination P p.1 (p.2 + 1) * p.1.centralBinom * h3

theorem honeycomb_rec (n : ℕ) : ((n : ℤ) + 2) ^ 2 * honeycombWalks (n + 2)
    = (10 * (n + 1) ^ 2 + 10 * (n + 1) + 3) * honeycombWalks (n + 1) - 9 * (n + 1) ^ 2 * honeycombWalks n := by
  have s1 : ((n : ℤ) + 2) ^ 4 * honeycombWalks (n + 2)
      = ∑ p ∈ antidiagonal (n + 1 + 1), (p.1 : ℤ) ^ 3 * (fun i j : ℤ => i + 4 * j) p.1 p.2 * term (fun _ => 1) p.1 p.2
        + ∑ p ∈ antidiagonal (n + 1 + 1), (p.2 : ℤ) ^ 2 * (fun i j : ℤ => 6 * i ^ 2 + 4 * i * j + j ^ 2) p.1 p.2
          * term (fun _ => 1) p.1 p.2 := by
    rw [honeycomb_eq, mul_sum, ← sum_add_distrib]
    refine sum_congr rfl fun p hp => ?_
    have h : (p.1 : ℤ) + p.2 = n + 2 := by exact_mod_cast mem_antidiagonal.1 hp
    rw [← h]; ring
  have s2 := sum_sq_mul (fun _ _ : ℤ => 1) n
  have s3 : ∑ p ∈ antidiagonal (n + 1), 2 * (2 * (p.1 : ℤ) + 1) * (fun i j : ℤ => i + 4 * j) (p.1 + 1) p.2
        * term (fun _ => 1) p.1 p.2
      + ∑ p ∈ antidiagonal (n + 1), (fun i j : ℤ => 6 * i ^ 2 + 4 * i * j + j ^ 2) p.1 (p.2 + 1) * term (fun _ => 1) p.1 p.2
      = (10 * ((n : ℤ) + 1) ^ 2 + 10 * (n + 1) + 3) * honeycombWalks (n + 1)
        - 9 * ∑ p ∈ antidiagonal (n + 1), (p.2 : ℤ) ^ 2 * 1 * term (fun _ => 1) p.1 p.2 := by
    rw [honeycomb_eq, mul_sum, mul_sum, ← sum_add_distrib, ← sum_sub_distrib]
    refine sum_congr rfl fun p hp => ?_
    have h : (p.1 : ℤ) + p.2 = n + 1 := by exact_mod_cast mem_antidiagonal.1 hp
    rw [← h]; ring
  have c1 := sum_cube_mul (fun _ => 1) (fun i j => i + 4 * j) (n + 1)
  have c2 := sum_sq_mul (fun i j => 6 * i ^ 2 + 4 * i * j + j ^ 2) (n + 1)
  simp only [one_mul] at s2
  rw [← honeycomb_eq] at s2
  have hn : ((n : ℤ) + 2) ^ 2 ≠ 0 := by positivity
  refine mul_left_cancel₀ hn ?_
  dsimp only at s1 c1 c2 s3
  push_cast at c1 c2
  linear_combination s1 + c1 + c2 + ((n : ℤ) + 2) ^ 2 * s3 - 9 * (n + 2) ^ 2 * s2

/-! ## The diamond lattice -/

theorem diamond_eq (n : ℕ) : diamondWalks n = ∑ p ∈ antidiagonal n, term (fun j => j.centralBinom) p.1 p.2 := rfl

theorem term_symm (i j : ℕ) :
    term (fun j => (j.centralBinom : ℤ)) i j = term (fun j => (j.centralBinom : ℤ)) j i := by
  unfold term; rw [Nat.choose_symm_add, Nat.add_comm i j]; ring

/-- The sum of a polynomial does not change when `i` and `j` are exchanged. -/
theorem sum_symm (P : ℤ → ℤ → ℤ) (n : ℕ) :
    ∑ p ∈ antidiagonal n, P p.1 p.2 * term (fun j => (j.centralBinom : ℤ)) p.1 p.2
      = ∑ p ∈ antidiagonal n, P p.2 p.1 * term (fun j => (j.centralBinom : ℤ)) p.1 p.2 := by
  rw [← Nat.sum_antidiagonal_swap]
  exact sum_congr rfl fun p _ => by rw [Prod.fst_swap, Prod.snd_swap, term_symm]

theorem diamond_rec (n : ℕ) : ((n : ℤ) + 2) ^ 3 * diamondWalks (n + 2)
    = 2 * (2 * n + 3) * (5 * (n + 2) ^ 2 - 5 * (n + 2) + 2) * diamondWalks (n + 1) - 64 * (n + 1) ^ 3 * diamondWalks n := by
  let y : ℕ → ℤ := fun j => j.centralBinom
  have s1 : ((n : ℤ) + 2) ^ 5 * diamondWalks (n + 2)
      = ∑ p ∈ antidiagonal (n + 1 + 1), (fun i j : ℤ => i ^ 3 * (i ^ 2 + 5 * i * j + 10 * j ^ 2)) (p.1 : ℤ) p.2 * term y p.1 p.2
        + ∑ p ∈ antidiagonal (n + 1 + 1), (fun i j : ℤ => i ^ 3 * (i ^ 2 + 5 * i * j + 10 * j ^ 2)) (p.1 : ℤ) p.2
          * term y p.1 p.2 := by
    conv_rhs => arg 2; rw [sum_symm (fun i j : ℤ => i ^ 3 * (i ^ 2 + 5 * i * j + 10 * j ^ 2))]
    rw [diamond_eq, mul_sum, ← sum_add_distrib]
    refine sum_congr rfl fun p hp => ?_
    have h : (p.1 : ℤ) + p.2 = n + 2 := by exact_mod_cast mem_antidiagonal.1 hp
    rw [← h]; ring
  have c1 := sum_cube_mul y (fun i j : ℤ => i ^ 2 + 5 * i * j + 10 * j ^ 2) (n + 1)
  have c2 := sum_cube_mul y (fun _ _ : ℤ => 1) n
  -- the average of a polynomial and its mirror image
  have s2 : 2 * ∑ p ∈ antidiagonal (n + 1), 2 * (2 * (p.1 : ℤ) + 1)
        * (fun i j : ℤ => i ^ 2 + 5 * i * j + 10 * j ^ 2) ((p.1 : ℤ) + 1) p.2 * term y p.1 p.2
      = 2 * (2 * n + 3) * (5 * (n + 2) ^ 2 - 5 * (n + 2) + 2) * diamondWalks (n + 1)
        - 32 * ∑ p ∈ antidiagonal (n + 1), (p.1 : ℤ) ^ 3 * 1 * term y p.1 p.2 := by
    have e (P : ℤ → ℤ → ℤ) : 2 * ∑ p ∈ antidiagonal (n + 1), P p.1 p.2 * term y p.1 p.2
        = ∑ p ∈ antidiagonal (n + 1), (P p.1 p.2 + P p.2 p.1) * term y p.1 p.2 := by
      rw [two_mul]; conv_lhs => arg 2; rw [sum_symm P]
      rw [← sum_add_distrib]; exact sum_congr rfl fun p _ => by ring
    rw [e (fun i j : ℤ => 2 * (2 * i + 1) * ((i + 1) ^ 2 + 5 * (i + 1) * j + 10 * j ^ 2)),
      show (32 : ℤ) * ∑ p ∈ antidiagonal (n + 1), (p.1 : ℤ) ^ 3 * 1 * term y p.1 p.2
        = 16 * (2 * ∑ p ∈ antidiagonal (n + 1), (p.1 : ℤ) ^ 3 * 1 * term y p.1 p.2) by ring,
      e (fun i _ : ℤ => i ^ 3 * 1), diamond_eq, mul_sum, mul_sum, ← sum_sub_distrib]
    refine sum_congr rfl fun p hp => ?_
    have h : (p.1 : ℤ) + p.2 = n + 1 := by exact_mod_cast mem_antidiagonal.1 hp
    rw [show (n : ℤ) = p.1 + p.2 - 1 by linear_combination -h]; ring
  have s3 : 2 * ∑ p ∈ antidiagonal n, 2 * (2 * (p.1 : ℤ) + 1) * 1 * term y p.1 p.2 = 4 * (n + 1) * diamondWalks n := by
    rw [two_mul]; conv_lhs => arg 2; rw [sum_symm (fun i _ : ℤ => 2 * (2 * i + 1) * 1)]
    rw [← sum_add_distrib, diamond_eq, mul_sum]
    refine sum_congr rfl fun p hp => ?_
    have h : (p.1 : ℤ) + p.2 = n := by exact_mod_cast mem_antidiagonal.1 hp
    rw [← h]; ring
  have hn : ((n : ℤ) + 2) ^ 2 ≠ 0 := by positivity
  refine mul_left_cancel₀ hn ?_
  dsimp only at s1 c1 c2 s2
  push_cast at c1
  rw [c1] at s1
  linear_combination s1 + ((n : ℤ) + 2) ^ 2 * s2 - 32 * (n + 2) ^ 2 * c2 - 16 * (n + 2) ^ 2 * (n + 1) ^ 2 * s3

/-! ## The cubic lattices -/

theorem sc_rec (n : ℕ) : ((n : ℤ) + 2) ^ 3 * scWalks (n + 2)
    = 2 * (2 * n + 3) * (10 * (n + 1) ^ 2 + 10 * (n + 1) + 3) * scWalks (n + 1)
      - 36 * (n + 1) * (2 * n + 1) * (2 * n + 3) * scWalks n := by
  have h := honeycomb_rec n
  have b1 := centralBinom_rec n
  have b2 := centralBinom_rec (n + 1)
  push_cast at b2
  unfold scWalks
  linear_combination ((n : ℤ) + 2) * (n + 2).centralBinom * h
    + ((10 * ((n : ℤ) + 1) ^ 2 + 10 * (n + 1) + 3) * honeycombWalks (n + 1) - 9 * (n + 1) ^ 2 * honeycombWalks n) * b2
    - 18 * (n + 1) * (2 * n + 3) * honeycombWalks n * b1

theorem bcc_rec (n : ℕ) : ((n : ℤ) + 1) ^ 3 * bccWalks (n + 1) = 8 * (2 * n + 1) ^ 3 * bccWalks n := by
  have h := congrArg (· ^ 3) (centralBinom_rec n); try dsimp only at h
  unfold bccWalks; linear_combination h

/-- The transform `d ↦ (∑ₖ C(n,k) (−4)ⁿ⁻ᵏ d(k))ₙ` of a sequence, by recursion on `n`. -/
def shiftT (d : ℕ → ℤ) : ℕ → ℤ
  | 0 => d 0
  | n + 1 => shiftT (fun k => d (k + 1)) n - 4 * shiftT d n

/-- Closed walks of length `n` on the face-centred cubic lattice. -/
def fccWalks (n : ℕ) : ℤ := ∑ p ∈ antidiagonal n, (n.choose p.1 : ℤ) * ((-4) ^ p.2 * diamondWalks p.1)

theorem shiftT_eq (n : ℕ) : ∀ d : ℕ → ℤ,
    shiftT d n = ∑ p ∈ antidiagonal n, (n.choose p.1 : ℤ) * ((-4) ^ p.2 * d p.1) := by
  induction n with
  | zero => intro d; simp [shiftT]
  | succ n ih =>
    intro d
    have h := Finset.sum_antidiagonal_choose_succ_mul (fun i j => (-4 : ℤ) ^ j * d i) n
    rw [h, shiftT, ih, ih, mul_sum, add_comm, sub_eq_add_neg, ← sum_neg_distrib]
    refine congrArg₂ _ (sum_congr rfl fun p hp => ?_) (sum_congr rfl fun p _ => by ring)
    rw [← mem_antidiagonal.1 hp, Nat.choose_symm_add]

theorem shiftT_add (d e : ℕ → ℤ) (n : ℕ) : shiftT (fun k => d k + e k) n = shiftT d n + shiftT e n := by
  induction n generalizing d e with
  | zero => rfl
  | succ n ih => rw [shiftT, shiftT, shiftT, ih d e, ih (fun k => d (k + 1))]; ring

theorem shiftT_mul (c : ℤ) (d : ℕ → ℤ) (n : ℕ) : shiftT (fun k => c * d k) n = c * shiftT d n := by
  induction n generalizing d with
  | zero => rfl
  | succ n ih => rw [shiftT, shiftT, ih d, ih (fun k => d (k + 1))]; ring

/-- Multiplication by the index, transformed. -/
theorem shiftT_index (d : ℕ → ℤ) (n : ℕ) :
    shiftT (fun k => (k : ℤ) * d k) (n + 1) = (n + 1) * (shiftT d (n + 1) + 4 * shiftT d n) := by
  induction n generalizing d with
  | zero => simp [shiftT]
  | succ n ih =>
    have e : (fun k : ℕ => ((k + 1 : ℕ) : ℤ) * d (k + 1)) = fun k : ℕ => (k : ℤ) * d (k + 1) + d (k + 1) := by
      funext k; push_cast; ring
    rw [shiftT, e, shiftT_add, ih d, ih (fun k => d (k + 1))]
    simp only [shiftT]; push_cast; ring

theorem shiftT_index' (d : ℕ → ℤ) (n : ℕ) :
    shiftT (fun k => (k : ℤ) * d k) n = n * (shiftT d n + 4 * shiftT d (n - 1)) := by
  rcases n with _ | n
  · simp [shiftT]
  · rw [shiftT_index, Nat.add_sub_cancel]; push_cast; ring

theorem shiftT_succ (d : ℕ → ℤ) (n : ℕ) : shiftT (fun k => d (k + 1)) n = shiftT d (n + 1) + 4 * shiftT d n := by
  rw [shiftT]; ring

theorem fccWalks_eq (n : ℕ) : fccWalks n = shiftT diamondWalks n := (shiftT_eq n _).symm

/-- The transform of a cubic polynomial in the index times a sequence. -/
theorem shiftT_cubic (c₀ c₁ c₂ c₃ : ℤ) (d : ℕ → ℤ) (n : ℕ) :
    shiftT (fun k => (c₀ + c₁ * k + c₂ * k ^ 2 + c₃ * k ^ 3) * d k) n = c₀ * shiftT d n
      + c₁ * shiftT (fun k => (k : ℤ) * d k) n + c₂ * shiftT (fun k => (k : ℤ) * ((k : ℤ) * d k)) n
      + c₃ * shiftT (fun k => (k : ℤ) * ((k : ℤ) * ((k : ℤ) * d k))) n := by
  rw [← shiftT_mul, ← shiftT_mul, ← shiftT_mul, ← shiftT_mul, ← shiftT_add, ← shiftT_add, ← shiftT_add]
  congr 1; funext k; ring

theorem fcc_rec (n : ℕ) : ((n : ℤ) + 3) ^ 3 * fccWalks (n + 3)
    = 2 * (n + 3) * (2 * n + 5) * (n + 2) * fccWalks (n + 2)
      + 16 * (n + 2) * (5 * (n + 3) ^ 2 - 10 * (n + 3) + 6) * fccWalks (n + 1)
      + 96 * (n + 2) * (n + 1) * (2 * n + 3) * fccWalks n := by
  simp only [fccWalks_eq]
  induction n with
  | zero => decide
  | succ n ih =>
    have h : shiftT (fun k => (8 + 12 * (k : ℤ) + 6 * k ^ 2 + 1 * k ^ 3) * diamondWalks (k + 1 + 1)
        + ((-72 + (-138) * (k : ℤ) + (-90) * k ^ 2 + (-20) * k ^ 3) * diamondWalks (k + 1)
          + (64 + 192 * (k : ℤ) + 192 * k ^ 2 + 64 * k ^ 3) * diamondWalks k)) (n + 2) = 0 := by
      have e : (fun k : ℕ => (8 + 12 * (k : ℤ) + 6 * k ^ 2 + 1 * k ^ 3) * diamondWalks (k + 1 + 1)
          + ((-72 + (-138) * (k : ℤ) + (-90) * k ^ 2 + (-20) * k ^ 3) * diamondWalks (k + 1)
            + (64 + 192 * (k : ℤ) + 192 * k ^ 2 + 64 * k ^ 3) * diamondWalks k)) = fun k => 0 * diamondWalks k := by
        funext k; linear_combination diamond_rec k
      rw [e, shiftT_mul, zero_mul]
    rw [shiftT_add, shiftT_add, shiftT_cubic 8 12 6 1 (fun k => diamondWalks (k + 1 + 1)),
      shiftT_cubic (-72) (-138) (-90) (-20) (fun k => diamondWalks (k + 1)), shiftT_cubic] at h
    simp only [shiftT_index', shiftT_succ (fun k => diamondWalks (k + 1)), shiftT_succ diamondWalks,
      show n + 2 - 1 = n + 1 by omega, show n + 1 - 1 = n by omega] at h
    rcases n with _ | n
    · revert h ih; decide
    · simp only [Nat.add_sub_cancel] at h
      push_cast at h ih ⊢
      linear_combination h - 4 * ih

end LatticeWalk
