import Mathlib.Algebra.Algebra.Defs
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.LinearAlgebra.LinearIndependent.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import Mathlib.Tactic.Ring

/-!
# Product form of braided gauge crossings, basis-free

Bean `qou-ijqk`. Ring-first, no coordinates and no division.

Let `C` be an algebra over a commutative ring `R` containing two commuting braided Hecke pairs:
flavour crossings `g, h` with parameter `q` that also satisfy the Temperley–Lieb relation (the
flavour strand has rank two), and colour crossings `g', h'` with parameter `p`. A gauge crossing
is `S = a + b g + c g' + d g g'`, an element of `span{1, g} ⊗ span{1, g'}`; its translate one
strand along is `T = a + b h + c h' + d h h'`.

* `braid_defect`: `S T S - T S T` equals an explicit combination of the thirty words
  `{1, g, h, gh, hg} × {1, g', h', g'h', h'g', g'h'g'}`, by rewriting with the Hecke, braid,
  Temperley–Lieb and commutation relations.
* `product_form`: if those thirty words are linearly independent (the flavour algebra acts as
  `TL₃` and the colour algebra as `H₃`, faithfully) and `S T S = T S T`, then `a d = b c`, so
  `S = (α + β g)(γ + δ g')` is a product of a flavour crossing and a colour crossing.
  Genericity: `q q⁻¹ = 1`, `q - q⁻¹ ≠ 0`, `p - p⁻¹ ≠ 0`, and `R` a domain.

Faithfulness is a hypothesis, stated as linear independence; nothing is written in a basis.
-/

namespace QOU.StandardModel.RankTwoColourJunction.ProductForm

variable {R C : Type*} [CommRing R] [Ring C] [Algebra R C]

/-- Two commuting braided Hecke pairs in an `R`-algebra `C`: the flavour crossings `g, h` with
parameter `q` and the Temperley–Lieb relation of a rank-two strand, and the colour crossings
`g', h'` with parameter `p`. Each flavour crossing commutes with each colour crossing. -/
structure TwoHecke (R C : Type*) [CommRing R] [Ring C] [Algebra R C] where
  (q qi p pi : R)
  (g h g' h' : C)
  hecke_g : g * g = (q - qi) • g + 1
  hecke_h : h * h = (q - qi) • h + 1
  hecke_g' : g' * g' = (p - pi) • g' + 1
  hecke_h' : h' * h' = (p - pi) • h' + 1
  braid : h * g * h = g * h * g
  braid' : h' * g' * h' = g' * h' * g'
  tl : g * h * g = q • (g * h) + q • (h * g) - q ^ 2 • g - q ^ 2 • h + q ^ 3 • (1 : C)
  comm_gg : g' * g = g * g'
  comm_gh : g' * h = h * g'
  comm_hg : h' * g = g * h'
  comm_hh : h' * h = h * h'

namespace TwoHecke

variable (X : TwoHecke R C)

/-- The flavour words `1, g, h, gh, hg`. -/
def wA : Fin 5 → C
  | 0 => 1
  | 1 => X.g
  | 2 => X.h
  | 3 => X.g * X.h
  | 4 => X.h * X.g

/-- The colour words `1, g', h', g'h', h'g', g'h'g'`. -/
def wB : Fin 6 → C
  | 0 => 1
  | 1 => X.g'
  | 2 => X.h'
  | 3 => X.g' * X.h'
  | 4 => X.h' * X.g'
  | 5 => X.g' * X.h' * X.g'

/-- A crossing in `span{1, g} ⊗ span{1, g'}`. -/
def S (a b c d : R) : C := a • (1 : C) + b • X.g + c • X.g' + d • (X.g * X.g')

/-- The same crossing one strand along. -/
def T (a b c d : R) : C := a • (1 : C) + b • X.h + c • X.h' + d • (X.h * X.h')

lemma rG (x : C) : X.g * (X.g * x) = (X.q - X.qi) • (X.g * x) + x := by
  rw [← mul_assoc, X.hecke_g, add_mul, smul_mul_assoc, one_mul]
lemma rH (x : C) : X.h * (X.h * x) = (X.q - X.qi) • (X.h * x) + x := by
  rw [← mul_assoc, X.hecke_h, add_mul, smul_mul_assoc, one_mul]
lemma cGG (x : C) : X.g' * (X.g * x) = X.g * (X.g' * x) := by
  rw [← mul_assoc, X.comm_gg, mul_assoc]
lemma cGH (x : C) : X.g' * (X.h * x) = X.h * (X.g' * x) := by
  rw [← mul_assoc, X.comm_gh, mul_assoc]
lemma cHG (x : C) : X.h' * (X.g * x) = X.g * (X.h' * x) := by
  rw [← mul_assoc, X.comm_hg, mul_assoc]
lemma cHH (x : C) : X.h' * (X.h * x) = X.h * (X.h' * x) := by
  rw [← mul_assoc, X.comm_hh, mul_assoc]
lemma rB (x : C) : X.h * (X.g * (X.h * x)) = X.g * (X.h * (X.g * x)) := by
  rw [← mul_assoc, ← mul_assoc, X.braid, mul_assoc, mul_assoc]
lemma rTL (x : C) : X.g * (X.h * (X.g * x)) = X.q • (X.g * (X.h * x)) + X.q • (X.h * (X.g * x))
    - X.q ^ 2 • (X.g * x) - X.q ^ 2 • (X.h * x) + X.q ^ 3 • x := by
  rw [← mul_assoc, ← mul_assoc, X.tl]
  simp only [add_mul, sub_mul, smul_mul_assoc, mul_assoc, one_mul]
lemma rG1 : X.g * X.g = (X.q - X.qi) • X.g + 1 := X.hecke_g
lemma rH1 : X.h * X.h = (X.q - X.qi) • X.h + 1 := X.hecke_h
lemma rG'1 : X.g' * X.g' = (X.p - X.pi) • X.g' + 1 := X.hecke_g'
lemma rH'1 : X.h' * X.h' = (X.p - X.pi) • X.h' + 1 := X.hecke_h'
lemma rB1 : X.h * (X.g * X.h) = X.g * (X.h * X.g) := by
  simpa [mul_assoc] using X.rB 1
lemma rB'1 : X.h' * (X.g' * X.h') = X.g' * (X.h' * X.g') := by
  rw [← mul_assoc, X.braid', mul_assoc]
lemma rTL1 : X.g * (X.h * X.g) = X.q • (X.g * X.h) + X.q • (X.h * X.g)
    - X.q ^ 2 • X.g - X.q ^ 2 • X.h + X.q ^ 3 • (1 : C) := by
  simpa [mul_assoc] using X.rTL 1
/-- The coefficient of `wA i * wB j` in `S T S - T S T`. -/
def cf (a b c d : R) : Fin 5 → Fin 6 → R
  | 0, 1 => a^2*c + 2*a*b*d + a*c^2*X.p - a*c^2*X.pi + a*d^2*X.p - a*d^2*X.pi - b^2*c + b^2*d*X.q^3 + b*d^2*X.p*X.q^3 - b*d^2*X.pi*X.q^3
  | 0, 2 => -a^2*c - 2*a*b*d - a*c^2*X.p + a*c^2*X.pi - a*d^2*X.p + a*d^2*X.pi + b^2*c - b^2*d*X.q^3 - b*d^2*X.p*X.q^3 + b*d^2*X.pi*X.q^3
  | 1, 0 => a^2*b + a*b^2*X.q - a*b^2*X.qi + 2*a*c*d + a*d^2*X.q - a*d^2*X.qi - b*c^2
  | 1, 1 => a^2*d + 2*a*b*c + 2*a*b*d*X.q - 2*a*b*d*X.qi + 2*a*c*d*X.p - 2*a*c*d*X.pi + a*d^2*X.p*X.q - a*d^2*X.p*X.qi - a*d^2*X.pi*X.q + a*d^2*X.pi*X.qi - b^2*d*X.q^2 - b*d^2*X.p*X.q^2 + b*d^2*X.pi*X.q^2
  | 1, 2 => b^2*c*X.q - b^2*c*X.qi + b^2*d*X.q^2 - b*c^2*X.p + b*c^2*X.pi + b*d^2*X.p*X.q^2 - b*d^2*X.pi*X.q^2
  | 1, 3 => b*c^2 + b*c*d*X.q - b*c*d*X.qi
  | 1, 4 => b*c^2 + b*c*d*X.q - b*c*d*X.qi
  | 1, 5 => c^2*d + c*d^2*X.q - c*d^2*X.qi
  | 2, 0 => -a^2*b - a*b^2*X.q + a*b^2*X.qi - 2*a*c*d - a*d^2*X.q + a*d^2*X.qi + b*c^2
  | 2, 1 => -b^2*c*X.q + b^2*c*X.qi - b^2*d*X.q^2 + b*c^2*X.p - b*c^2*X.pi - b*d^2*X.p*X.q^2 + b*d^2*X.pi*X.q^2
  | 2, 2 => -a^2*d - 2*a*b*c - 2*a*b*d*X.q + 2*a*b*d*X.qi - 2*a*c*d*X.p + 2*a*c*d*X.pi - a*d^2*X.p*X.q + a*d^2*X.p*X.qi + a*d^2*X.pi*X.q - a*d^2*X.pi*X.qi + b^2*d*X.q^2 + b*d^2*X.p*X.q^2 - b*d^2*X.pi*X.q^2
  | 2, 3 => -b*c^2 - b*c*d*X.q + b*c*d*X.qi
  | 2, 4 => -b*c^2 - b*c*d*X.q + b*c*d*X.qi
  | 2, 5 => -c^2*d - c*d^2*X.q + c*d^2*X.qi
  | 3, 1 => b^2*c + b^2*d*X.q + b*c*d*X.p - b*c*d*X.pi + b*d^2*X.p*X.q - b*d^2*X.pi*X.q
  | 3, 2 => -b^2*c - b^2*d*X.q - b*c*d*X.p + b*c*d*X.pi - b*d^2*X.p*X.q + b*d^2*X.pi*X.q
  | 4, 1 => b^2*c + b^2*d*X.q + b*c*d*X.p - b*c*d*X.pi + b*d^2*X.p*X.q - b*d^2*X.pi*X.q
  | 4, 2 => -b^2*c - b^2*d*X.q - b*c*d*X.p + b*c*d*X.pi - b*d^2*X.p*X.q + b*d^2*X.pi*X.q
  | _, _ => 0

set_option maxHeartbeats 4000000 in
theorem braid_defect (a b c d : R) :
    X.S a b c d * X.T a b c d * X.S a b c d - X.T a b c d * X.S a b c d * X.T a b c d =
      ∑ i, ∑ j, X.cf a b c d i j • (X.wA i * X.wB j) := by
  simp only [Fin.sum_univ_five, Fin.sum_univ_six, cf, wA, wB, zero_smul, add_zero, zero_add]
  simp only [S, T, mul_add, add_mul, smul_mul_assoc, mul_smul_comm, smul_add, smul_smul,
    one_mul, mul_one, mul_assoc, X.rG, X.rH, X.cGG, X.cGH, X.cHG, X.cHH, X.rB,
     X.rTL, X.rG1, X.rH1, X.rG'1, X.rH'1, X.rB1, X.rB'1, X.rTL1,
    X.comm_gg, X.comm_gh, X.comm_hg, X.comm_hh, mul_sub, sub_mul, smul_sub]
  module

/-- **Product form.** In a pair of commuting braided Hecke algebras, the flavour one satisfying the
Temperley–Lieb relation, suppose the thirty words `wA i * wB j` are linearly independent (the two
algebras act faithfully). A crossing `S = a + b g + c g' + d g g'` that satisfies the braid
relation with its translate `T` is a product of a flavour and a colour crossing: `a d = b c`. -/
theorem product_form [IsDomain R] (hq : X.q * X.qi = 1) (hτ : X.q - X.qi ≠ 0)
    (hπ : X.p - X.pi ≠ 0)
    (hind : LinearIndependent R (fun ij : Fin 5 × Fin 6 => X.wA ij.1 * X.wB ij.2))
    {a b c d : R}
    (hbr : X.S a b c d * X.T a b c d * X.S a b c d = X.T a b c d * X.S a b c d * X.T a b c d) :
    a * d = b * c := by
  have h0 : ∀ i j, X.cf a b c d i j = 0 := by
    have hs : ∑ ij : Fin 5 × Fin 6, X.cf a b c d ij.1 ij.2 • (X.wA ij.1 * X.wB ij.2) = 0 := by
      rw [Fintype.sum_prod_type, ← X.braid_defect, hbr, sub_self]
    intro i j
    exact Fintype.linearIndependent_iff.mp hind (fun ij => X.cf a b c d ij.1 ij.2) hs (i, j)
  have e10 := h0 1 0
  have e11 := h0 1 1
  have e01 := h0 0 1
  have e13 := h0 1 3
  have e15 := h0 1 5
  have e31 := h0 3 1
  simp only [cf] at e10 e11 e01 e13 e15 e31
  have hq0 : X.q ≠ 0 := left_ne_zero_of_mul_eq_one hq
  have hqi0 : X.qi ≠ 0 := right_ne_zero_of_mul_eq_one hq
  by_cases hb : b = 0
  · subst hb
    rw [zero_mul]
    have h1 : a * d * (2 * c + d * (X.q - X.qi)) = 0 := by linear_combination e10
    have h2 : c * d * (c + d * (X.q - X.qi)) = 0 := by linear_combination e15
    rcases mul_eq_zero.1 h1 with h | h
    · exact h
    have h3 : c ^ 2 * d = 0 := by linear_combination c * d * h - h2
    rcases mul_eq_zero.1 h3 with h4 | h4
    · have hc : c = 0 := pow_eq_zero_iff two_ne_zero |>.1 h4
      subst hc
      have : d * (X.q - X.qi) = 0 := by linear_combination h
      rw [(mul_eq_zero.1 this).resolve_right hτ, mul_zero]
    · rw [h4, mul_zero]
  have hc' : c * (c + d * (X.q - X.qi)) = 0 :=
    (mul_eq_zero.1 (by linear_combination e13 : b * (c * (c + d * (X.q - X.qi))) = 0)).resolve_left hb
  have h31 : (c + d * X.q) * (b + d * (X.p - X.pi)) = 0 :=
    (mul_eq_zero.1 (by linear_combination e31 :
      b * ((c + d * X.q) * (b + d * (X.p - X.pi))) = 0)).resolve_left hb
  rcases mul_eq_zero.1 hc' with hc | hc
  · subst hc
    rw [mul_zero]
    have : d * (X.q * (b + d * (X.p - X.pi))) = 0 := by linear_combination h31
    rcases mul_eq_zero.1 this with hd | h
    · rw [hd, mul_zero]
    have hB : b + d * (X.p - X.pi) = 0 := (mul_eq_zero.1 h).resolve_left hq0
    have : a * d * (d * (X.p - X.pi)) = 0 := by
      linear_combination -e01 - (-2 * a * d - b * d * X.q ^ 3) * hB
    rcases mul_eq_zero.1 this with h | h
    · exact h
    · rw [(mul_eq_zero.1 h).resolve_right hπ, mul_zero]
  · have : d * (X.qi * (b + d * (X.p - X.pi))) = 0 := by
      linear_combination h31 - (b + d * (X.p - X.pi)) * hc
    rcases mul_eq_zero.1 this with hd | h
    · subst hd
      have : c = 0 := by linear_combination hc
      rw [this, mul_zero, mul_zero]
    have hB : b + d * (X.p - X.pi) = 0 := (mul_eq_zero.1 h).resolve_left hqi0
    have hK : a * (d * (a - d * (X.p - X.pi) * (X.q - X.qi))) = 0 := by
      linear_combination e11 - (2 * a * c + 2 * a * d * X.q - 2 * a * d * X.qi
        - b * d * X.q ^ 2) * hB
    have hL : -d * (a - d * (X.p - X.pi) * (X.q - X.qi)) *
        ((X.p - X.pi) * a + d * (X.q - X.qi)) = 0 := by
      linear_combination e10 - (a ^ 2 + a * b * X.q - a * b * X.qi - a * d * X.p * X.q
        + a * d * X.p * X.qi + a * d * X.pi * X.q - a * d * X.pi * X.qi - c ^ 2) * hB
        - (-d * (-2 * a - c * X.p + c * X.pi + d * X.p * X.q - d * X.p * X.qi - d * X.pi * X.q
          + d * X.pi * X.qi)) * hc
    have hK' : d * (a - d * (X.p - X.pi) * (X.q - X.qi)) = 0 := by
      rcases mul_eq_zero.1 hK with ha | h
      · subst ha
        have : d ^ 3 * ((X.p - X.pi) * (X.q - X.qi) ^ 2) = 0 := by linear_combination hL
        rcases mul_eq_zero.1 this with h | h
        · rw [pow_eq_zero_iff three_ne_zero |>.1 h, zero_mul]
        · exact absurd h (mul_ne_zero hπ (pow_ne_zero 2 hτ))
      · exact h
    linear_combination hK' + (d * (X.q - X.qi) - (c + d * (X.q - X.qi))) * hB
      + d * (X.p - X.pi) * hc
end TwoHecke
end QOU.StandardModel.RankTwoColourJunction.ProductForm
