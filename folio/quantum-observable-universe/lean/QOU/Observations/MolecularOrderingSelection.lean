import Mathlib.Algebra.Algebra.Basic
import Mathlib.Algebra.Order.Ring.Abs
import Mathlib.Logic.Equiv.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# What an ordering of strands can select

Beans `qou-5mbg` (CH₄), `qou-fycw` (H₂) and `qou-j1of` (CO₂). The question is whether the ordering
of strands with the least `Φ₁` has the symmetry of the molecule. `Φ₁` is a sum of logarithms, one for
each pair of neighbouring strands, so it is ordered as the product of the letter values. Everything
here is about that product, over an ordered commutative ring, and no logarithm is needed.

**CH₄.** `relabel_ne`, `no_strict_minimiser`: exchanging two hydrogens moves every ordering to a
different one of the same value, so no ordering is symmetric and none is the only minimiser.
`no_equidistant_triple`: no three positions on a line are at equal distances.

**H₂.** The program asks for an electron linked to both protons (`Linked`). For positive letter
values, `[p₁, e₂, p₂, e₁]` is then least exactly when the letter between the atoms is at most the
letter inside an atom (`interleaved_least_iff`). `tr n`, `trInv n` are the Markov traces of `σ ^ n`,
`σ ^ (-n)`. With the letters of the paper, `σ` and `σ ^ 5`, it is least for every `q > 1`, and
lies below two separate atoms (`interleaved_least`, `interleaved_lt_separated`). Both the constraint
and the sign are needed (`constraint_needed`, `sign_needed`).

**CO₂.** `block_order_tie`: with letters between atoms that see only the species of the strands, the
orders `O C O` and `C O O` of three blocks with the same end species have the same value.
-/

set_option autoImplicit false

namespace QOU.Molecular.OrderingSelection

section Relabel

variable {X P V : Type*}

/-- A relabelling of the strands that is not trivial moves every ordering. -/
theorem relabel_ne (π : P ≃ X) {s : Equiv.Perm X} (hs : s ≠ 1) : π.trans s ≠ π := by
  intro h
  apply hs
  ext x
  simpa using congrArg (fun e : P ≃ X => e (π.symm x)) h

/-- **No ordering is the only minimiser** of a functional that does not change under a nontrivial
relabelling. -/
theorem no_strict_minimiser [Preorder V] (Φ : (P ≃ X) → V) {s : Equiv.Perm X} (hs : s ≠ 1)
    (hΦ : ∀ π, Φ (π.trans s) = Φ π) : ¬ ∃ π, ∀ π', π' ≠ π → Φ π < Φ π' := by
  rintro ⟨π, h⟩
  exact absurd (h _ (relabel_ne π hs)) (by rw [hΦ]; exact lt_irrefl _)

end Relabel

section Line

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **No three points of a line are at equal nonzero distances.** So four hydrogens in one line of
strands do not have six equal separations. -/
theorem no_equidistant_triple {x y z : R} (hxy : x ≠ y) (h1 : |x - y| = |y - z|)
    (h2 : |x - y| = |x - z|) : False := by
  have h0 : x - y ≠ 0 := sub_ne_zero.2 hxy
  rcases abs_eq_abs.1 h1 with h | h <;> rcases abs_eq_abs.1 h2 with h' | h' <;>
    apply h0 <;> linarith

end Line

section Hydrogen

variable {R : Type*} [CommRing R]

/-- The strands of two hydrogen atoms. -/
inductive Strand
  | p1 | e1 | p2 | e2
  deriving DecidableEq

open Strand

/-- The value of the letter between two neighbouring strands. -/
def letter (cov dressed pp ee : R) : Strand → Strand → R
  | p1, e1 | e1, p1 | p2, e2 | e2, p2 => dressed
  | p1, e2 | e2, p1 | p2, e1 | e1, p2 => cov
  | p1, p2 | p2, p1 => pp
  | e1, e2 | e2, e1 => ee
  | _, _ => 1

/-- The value of an ordering: the product over its three pairs of neighbours. -/
def value (cov dressed pp ee : R) (a b c d : Strand) : R :=
  letter cov dressed pp ee a b * letter cov dressed pp ee b c * letter cov dressed pp ee c d

/-- Whether a strand is a proton. -/
def isP : Strand → Bool
  | p1 | p2 => true
  | e1 | e2 => false

/-- The covalent constraint: some electron has a proton on each side, so it is linked to both. -/
def Linked (a b c d : Strand) : Prop :=
  (isP a = true ∧ isP b = false ∧ isP c = true) ∨ (isP b = true ∧ isP c = false ∧ isP d = true)

instance (a b c d : Strand) : Decidable (Linked a b c d) := by unfold Linked; infer_instance

/-- **When the interleaved ordering is least**, among the orderings that keep the covalent
constraint. -/
theorem interleaved_least_iff [LinearOrder R] [IsStrictOrderedRing R] {cov dressed pp ee : R}
    (hc : 0 < cov) (hd : 0 < dressed) :
    (∀ a b c d : Strand, [a, b, c, d].Nodup → Linked a b c d →
      value cov dressed pp ee p1 e2 p2 e1 ≤ value cov dressed pp ee a b c d) ↔ cov ≤ dressed := by
  constructor
  · intro h
    have h1 := h p1 e1 p2 e2 (by decide) (by decide)
    simp only [value, letter] at h1
    exact le_of_mul_le_mul_left (by linarith) (mul_pos hc hd)
  · intro h a b c d hn hl
    have h1 := mul_le_mul_of_nonneg_left h (mul_pos hc hd).le
    cases a <;> cases b <;> cases c <;> cases d <;>
      first
      | (exfalso; revert hn; decide)
      | (exfalso; revert hl; decide)
      | (simp only [value, letter]; linarith)

/-- The trace of `σ ^ n`, from `σ² = h σ + 1`, `tr 1 = 1` and `tr σ = z`. -/
def tr (h z : R) : ℕ → R
  | 0 => 1
  | 1 => z
  | n + 2 => h * tr h z (n + 1) + tr h z n

/-- The trace of `σ ^ (-n)`, from `σ⁻¹ = σ - h`. -/
def trInv (h z : R) : ℕ → R
  | 0 => 1
  | 1 => z - h
  | n + 2 => trInv h z n - h * trInv h z (n + 1)

/-- `tr` is the value of a normalised linear functional on the powers of a crossing. -/
theorem trace_pow {A : Type*} [Ring A] [Algebra R A] {h z : R} {s : A} (hs : s * s = h • s + 1)
    {t : A → R} (ht : ∀ (r : R) (x y : A), t (r • x + y) = r * t x + t y) (h1 : t 1 = 1)
    (hz : t s = z) : ∀ n, t (s ^ n) = tr h z n
  | 0 => by simp [tr, h1]
  | 1 => by simp [tr, hz]
  | n + 2 => by
    have e : s ^ (n + 2) = h • s ^ (n + 1) + s ^ n := by
      rw [pow_add, pow_two, hs, mul_add, mul_one, mul_smul_comm, ← pow_succ]
    rw [e, ht, trace_pow hs ht h1 hz (n + 1), trace_pow hs ht h1 hz n, tr]

/-- `trInv` is its value on the powers of the inverse crossing `s'`. -/
theorem trace_inv_pow {A : Type*} [Ring A] [Algebra R A] {h z : R} {s' : A}
    (hs : s' * s' = (-h) • s' + 1) {t : A → R}
    (ht : ∀ (r : R) (x y : A), t (r • x + y) = r * t x + t y) (h1 : t 1 = 1)
    (hz : t s' = z - h) : ∀ n, t (s' ^ n) = trInv h z n
  | 0 => by simp [trInv, h1]
  | 1 => by simp [trInv, hz]
  | n + 2 => by
    have e : s' ^ (n + 2) = (-h) • s' ^ (n + 1) + s' ^ n := by
      rw [pow_add, pow_two, hs, mul_add, mul_one, mul_smul_comm, ← pow_succ]
    rw [e, ht, trace_inv_pow hs ht h1 hz (n + 1), trace_inv_pow hs ht h1 hz n, trInv]
    ring

variable {q p z : R}

/-- `tr σ ^ 5`, cleared of denominators. -/
theorem tr_five (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 5 * (q ^ 2 + 1) ^ 2 * tr (q - p) z 5 = q ^ 10 * (q ^ 4 + q ^ 2 + 1) - q ^ 2 := by
  simp only [tr]
  linear_combination
    (q^5*(q^2 + 1)*(p^4 - 4*p^3*q + 6*p^2*q^2 + 3*p^2 - 4*p*q^3 - 6*p*q + q^4 + 3*q^2 + 1)) * hz +
    (q^2*(q^2 + 1)*(p^3*q^5 - 4*p^2*q^6 - p^2*q^2 + 6*p*q^7 + 2*p*q^5 + 3*p*q^3 - p*q - 4*q^8 - 3*q^6 - 3*q^4 + q^2 - 1)) * hqp

theorem trInv_five (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q ^ 5 * (q ^ 2 + 1) ^ 2 * trInv (q - p) z 5 = q ^ 4 + q ^ 2 + 1 - q ^ 12 := by
  simp only [trInv]
  linear_combination
    (q^5*(q^2 + 1)*(p^4 - 4*p^3*q + 6*p^2*q^2 + 3*p^2 - 4*p*q^3 - 6*p*q + q^4 + 3*q^2 + 1)) * hz +
    ((q^2 + 1)*(p^4*q^6 + p^4*q^4 - 4*p^3*q^7 - 4*p^3*q^5 + p^3*q^3 + 6*p^2*q^8 + 10*p^2*q^6 + p^2*q^2 - 4*p*q^9 - 13*p*q^7 - 2*p*q^5 + p*q + q^10 + 7*q^8 + 2*q^6 + q^4 + 1)) * hqp

theorem trInv_one (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) :
    q * (q ^ 2 + 1) * trInv (q - p) z 1 = 1 := by
  simp only [trInv]
  linear_combination q * hz + (q ^ 2 + 1) * hqp

section Compare

variable [LinearOrder R] [IsStrictOrderedRing R]

/-- **The four letter values in order**, for `q > 1`: `σ⁻⁵`, `σ⁻¹`, `σ`, `σ⁵`. -/
theorem letters_lt (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (hq : 1 < q) :
    trInv (q - p) z 5 < trInv (q - p) z 1 ∧ trInv (q - p) z 1 < z ∧ z < tr (q - p) z 5 := by
  have h0 : 0 < q := zero_lt_one.trans hq
  have hD : 0 < q ^ 5 * (q ^ 2 + 1) ^ 2 := by positivity
  have h5 := tr_five hqp hz
  have h5' := trInv_five hqp hz
  have h1' := trInv_one hqp hz
  have hp : p < q := by
    by_contra hc
    have : q * q ≤ q * p := mul_le_mul_of_nonneg_left (not_lt.1 hc) h0.le
    nlinarith
  have e2 : (1 : R) < q ^ 2 := one_lt_pow₀ hq two_ne_zero
  have e6 : (1 : R) < q ^ 6 := one_lt_pow₀ hq (by norm_num)
  have e10 : (1 : R) < q ^ 10 := one_lt_pow₀ hq (by norm_num)
  refine ⟨lt_of_mul_lt_mul_left ?_ hD.le, ?_, lt_of_mul_lt_mul_left ?_ hD.le⟩
  · have e : q ^ 5 * (q ^ 2 + 1) ^ 2 * trInv (q - p) z 1 = q ^ 4 * (q ^ 2 + 1) := by
      linear_combination (q ^ 4 * (q ^ 2 + 1)) * h1'
    rw [h5', e]
    nlinarith [mul_pos (pow_pos h0 2) (sub_pos.2 e10)]
  · simp only [trInv]
    linarith
  · have e : q ^ 5 * (q ^ 2 + 1) ^ 2 * z = q ^ 8 * (q ^ 2 + 1) := by
      linear_combination (q ^ 5 * (q ^ 2 + 1)) * hz
    rw [h5, e]
    nlinarith [mul_pos (pow_pos h0 2) (sub_pos.2 e10), mul_pos (pow_pos h0 8) (sub_pos.2 e6)]

theorem trace_pos (hz : z * (q ^ 2 + 1) = q ^ 3) (hq : 1 < q) : 0 < z := by
  have h0 : 0 < q := zero_lt_one.trans hq
  exact pos_of_mul_pos_left (hz ▸ pow_pos h0 3) (by positivity)

/-- **The interleaved ordering is least** with the letters of the paper, `σ` between the atoms
and `σ⁵` inside them, for every `q > 1`. -/
theorem interleaved_least (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (hq : 1 < q)
    {pp ee : R} (a b c d : Strand) (hn : [a, b, c, d].Nodup) (hl : Linked a b c d) :
    value z (tr (q - p) z 5) pp ee p1 e2 p2 e1 ≤ value z (tr (q - p) z 5) pp ee a b c d := by
  have h := (letters_lt hqp hz hq).2.2
  have h0 := trace_pos hz hq
  exact (interleaved_least_iff h0 (h0.trans h)).2 h.le a b c d hn hl

/-- **It lies below two separate atoms**, each of value `tr σ⁵`: the binding is positive. -/
theorem interleaved_lt_separated (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (hq : 1 < q)
    {pp ee : R} :
    value z (tr (q - p) z 5) pp ee p1 e2 p2 e1 < tr (q - p) z 5 * tr (q - p) z 5 := by
  have h0 : 0 < q := zero_lt_one.trans hq
  have hb := (trace_pos hz hq).trans (letters_lt hqp hz hq).2.2
  have hD : 0 < q ^ 5 * (q ^ 2 + 1) ^ 2 := by positivity
  have hlt : z * z < tr (q - p) z 5 := by
    refine lt_of_mul_lt_mul_left ?_ hD.le
    have e : q ^ 5 * (q ^ 2 + 1) ^ 2 * (z * z) = q ^ 11 := by
      linear_combination (q ^ 5 * (z * (q ^ 2 + 1) + q ^ 3)) * hz
    rw [tr_five hqp hz, e]
    have e8 : (1 : R) < q ^ 8 := one_lt_pow₀ hq (by norm_num)
    nlinarith [mul_pos (pow_pos h0 11) (sub_pos.2 hq), mul_pos (pow_pos h0 2) (sub_pos.2 e8),
      pow_pos h0 14]
  simp only [value, letter]
  have := mul_lt_mul_of_pos_right hlt hb
  linarith

/-- **The covalent constraint is needed**: without it `[e₁, p₂, p₁, e₂]` lies lower, with the
repulsive letter `σ` between the protons. -/
theorem constraint_needed (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (hq : 1 < q) {ee : R} :
    value z (tr (q - p) z 5) z ee e1 p2 p1 e2 < value z (tr (q - p) z 5) z ee p1 e2 p2 e1 := by
  simp only [value, letter]
  have h0 := trace_pos hz hq
  have h := mul_lt_mul_of_pos_left (letters_lt hqp hz hq).2.2 (mul_pos h0 h0)
  linarith

/-- **The sign of the letters is needed**: with the attractive letters `σ⁻¹` and `σ⁻⁵`, two atoms side
by side, `[p₁, e₁, p₂, e₂]`, lie lower wherever the value of `σ⁻⁵` is positive. -/
theorem sign_needed (hqp : q * p = 1) (hz : z * (q ^ 2 + 1) = q ^ 3) (hq : 1 < q)
    (hd : 0 < trInv (q - p) z 5) {pp ee : R} :
    value (trInv (q - p) z 1) (trInv (q - p) z 5) pp ee p1 e1 p2 e2 <
      value (trInv (q - p) z 1) (trInv (q - p) z 5) pp ee p1 e2 p2 e1 := by
  simp only [value, letter]
  have h := (letters_lt hqp hz hq).1
  have := mul_lt_mul_of_pos_left h (mul_pos (hd.trans h) hd)
  linarith

end Compare

end Hydrogen

section Blocks

variable {R S : Type*} [CommRing R]

/-- The value of a chain of strands: the product over its pairs of neighbours. -/
def chain (w : S → S → R) : List S → R
  | [] => 1
  | [_] => 1
  | a :: b :: l => w a b * chain w (b :: l)

theorem chain_append (w : S → S → R) (l m : List S) (a b : S) :
    chain w (l ++ a :: b :: m) = chain w (l ++ [a]) * w a b * chain w (b :: m) := by
  induction l with
  | nil => simp [chain]
  | cons x l ih =>
    cases l with
    | nil => simp [chain, mul_assoc]
    | cons y l =>
      simp only [List.cons_append, chain] at ih ⊢
      rw [ih]
      ring

/-- **The order of the blocks does not matter** when the letters between different blocks have the
same value: `O C O` and `C O O` tie. Each block is written with its first and last strand. -/
theorem block_order_tie (w : S → S → R) {v : R} (l₁ l₂ l₃ : List S) (a₁ a₂ a₃ b₁ b₂ b₃ : S)
    (h12 : w b₁ a₂ = v) (h23 : w b₂ a₃ = v) (h21 : w b₂ a₁ = v) (h13 : w b₁ a₃ = v) :
    chain w ((a₁ :: l₁ ++ [b₁]) ++ (a₂ :: l₂ ++ [b₂]) ++ (a₃ :: l₃ ++ [b₃])) =
      chain w ((a₂ :: l₂ ++ [b₂]) ++ (a₁ :: l₁ ++ [b₁]) ++ (a₃ :: l₃ ++ [b₃])) := by
  have e : ∀ (a b a' b' a'' b'' : S) (l l' l'' : List S), w b a' = v → w b' a'' = v →
      chain w ((a :: l ++ [b]) ++ (a' :: l' ++ [b']) ++ (a'' :: l'' ++ [b''])) =
        chain w (a :: l ++ [b]) * v * (chain w (a' :: l' ++ [b']) * v *
          chain w (a'' :: l'' ++ [b''])) := by
    intro a b a' b' a'' b'' l l' l'' h h'
    have h1 := chain_append w (a :: l) (l' ++ b' :: (a'' :: l'' ++ [b''])) b a'
    have h2 := chain_append w (a' :: l') (l'' ++ [b'']) b' a''
    simp only [List.cons_append, List.append_assoc, List.nil_append] at h1 h2 ⊢
    rw [h1, h2, h, h']
  rw [e _ _ _ _ _ _ _ _ _ h12 h23, e _ _ _ _ _ _ _ _ _ h21 h13]
  ring

end Blocks

end QOU.Molecular.OrderingSelection
