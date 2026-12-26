import QCalculus.RogersPolynomialTransform
import QCalculus.MasbaumHabiroFormula

/-!
# The clasp sum as a sum over Masbaum's coefficients

Notation: `t` is a unit, `a = t²`, `{k} = aᵏ - a⁻ᵏ`, `g k = {1}{2}⋯{k}`, and all brackets are units.
For all `n, M`, with `m = n + M`, the main identity (`clasp_sum`) is

  `t^{n²+3n+2nM+2M} Σ_{j ≤ M} t^{4j(m+1)} g(n+M-j) g(n+j) / (g n · g(M-j) · g j)`
  `  = Σ_{l ≤ M} t^{(n+l)(n+l+3)} g(n+l) g(m+n+1+l) / (g(M-l) · g(2n+l+1) · g l)`.

The left side is the eigenvalue of a clasp of two strands of colour `m + 1` on the summand of spin `n`;
the right side is the expansion of the same eigenvalue in the brackets of Masbaum's formula for twist
knots. It is `rogers_transform` at `Q = t⁴`, `β = Q^{n+1}`, `z = Q^{m+1}`.

-- Ref: [masbaum2003] Masbaum, Algebr. Geom. Topol. 3 (2003) 537–556, §5
-/

set_option autoImplicit false

namespace QCalculus.ClaspSum

open Finset QOU.QBeta.HabiroTailStar QCalculus.MasbaumTwist QCalculus.Rogers QCalculus.MasbaumHabiro

variable {R : Type*} [CommRing R]

/-- `g n = {1}{2}⋯{n}` as a unit, when each bracket `{j+1} = b j` is one. -/
def g (b : ℕ → Rˣ) (n : ℕ) : Rˣ := ∏ j ∈ range n, b j

theorem poch_eq_P (Q : R) (c k : ℕ) : poch Q (Q ^ (c + 1)) k = P Q c k :=
  prod_congr rfl fun t _ => by rw [← pow_add]; congr 2; ring

variable {t : Rˣ} {b : ℕ → Rˣ} (hb : ∀ j, (b j : R) = br (t ^ 2) (j + 1))
include hb

theorem g_eq_brf (n : ℕ) : (g b n : R) = brf (t ^ 2) n := by
  rw [g, Units.coe_prod]; exact prod_congr rfl fun j _ => hb j

/-- `(Q; Q)_n = (-1)ⁿ t^{n(n+1)} g n`, `Q = t⁴`. -/
theorem P0_eq_unit (n : ℕ) :
    P ((t : R) ^ 4) 0 n = (((-1) ^ (n : ℤ) * t ^ ((n : ℤ) * (n + 1)) * g b n : Rˣ) : R) := by
  have h := P0_eq_brf (t ^ 2) n
  rw [← g_eq_brf hb, Units.val_pow_eq_pow_val, ← pow_mul, ← pow_mul] at h
  rw [show (4 : ℕ) = 2 * 2 by rfl, h, two_mul_tri,
    show (n : ℤ) * (n + 1) = ((n ^ 2 + n : ℕ) : ℤ) by push_cast; ring, zpow_natCast, zpow_natCast]
  push_cast; ring

/-- `(Q^{c+1}; Q)_k = (-1)ᵏ t^{(c+k)(c+k+1) - c(c+1)} g(c+k) / g c`. -/
theorem poch_eq_unit (c k : ℕ) :
    poch ((t : R) ^ 4) (((t : R) ^ 4) ^ (c + 1)) k
      = (((-1) ^ (k : ℤ) * t ^ (((c : ℤ) + k) * (c + k + 1) - c * (c + 1)) * (g b (c + k) * (g b c)⁻¹) : Rˣ) : R) := by
  have h := P0_add ((t : R) ^ 4) c k
  rw [P0_eq_unit hb, P0_eq_unit hb] at h
  refine (Units.isUnit ((-1) ^ (c : ℤ) * t ^ ((c : ℤ) * (c + 1)) * g b c)).mul_left_cancel ?_
  rw [poch_eq_P, ← h, ← Units.val_mul]
  congr 1
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_zpow, ofMul_inv]
  push_cast
  module

/-- `[j+l; j] = t^{2jl} g(j+l) / (g j · g l)`. -/
theorem gaussBinom_eq_unit (j l : ℕ) :
    gaussBinom ((t : R) ^ 4) (j + l) j
      = ((t ^ (2 * (j : ℤ) * l) * (g b (j + l) * (g b j)⁻¹ * (g b l)⁻¹) : Rˣ) : R) := by
  have h := gaussBinom_mul_brf (t ^ 2) j l
  rw [← g_eq_brf hb, ← g_eq_brf hb, ← g_eq_brf hb, Units.val_pow_eq_pow_val, ← pow_mul, ← pow_mul] at h
  refine (Units.isUnit (g b j * g b l)).mul_right_cancel ?_
  rw [Units.val_mul, show (4 : ℕ) = 2 * 2 by rfl, h, ← Units.val_mul, ← Units.val_mul,
    ← Units.val_pow_eq_pow_val, ← Units.val_mul]
  congr 1
  apply Additive.ofMul.injective
  simp only [ofMul_mul, ofMul_zpow, ofMul_inv, ← zpow_natCast]
  push_cast
  module

omit hb in
theorem pow_choose_two (n : ℕ) : ((t : R) ^ 4) ^ n.choose 2 = ((t ^ (2 * (n : ℤ) * (n - 1)) : Rˣ) : R) := by
  have h : 4 * n.choose 2 + 2 * n = 2 * n * n := by
    induction n with
    | zero => rfl
    | succ n ih => rw [choose_two_succ]; nlinarith
  rw [← pow_mul, ← Units.val_pow_eq_pow_val, ← zpow_natCast]
  congr 2
  have h' : (4 : ℤ) * n.choose 2 + 2 * n = 2 * n * n := by exact_mod_cast h
  push_cast; linarith

/-- **The clasp sum in Masbaum's brackets.** -/
theorem clasp_sum (n M : ℕ) :
    ((t ^ ((n : ℤ) ^ 2 + 3 * n + 2 * n * M + 2 * M) : Rˣ) : R) * ∑ j ∈ range (M + 1),
        ((t ^ (4 * (j : ℤ) * (n + M + 1)) * (g b (n + (M - j)) * g b (n + j) * (g b n)⁻¹ * (g b (M - j))⁻¹
          * (g b j)⁻¹) : Rˣ) : R)
      = ∑ l ∈ range (M + 1),
        ((t ^ (((n : ℤ) + l) * (n + l + 3)) * (g b (n + l) * g b (2 * n + M + 1 + l) * (g b (M - l))⁻¹
          * (g b (2 * n + l + 1))⁻¹ * (g b l)⁻¹) : Rˣ) : R) := by
  have h := rogers_transform ((t : R) ^ 4) (((t : R) ^ 4) ^ (n + 1)) (((t : R) ^ 4) ^ (n + M + 1)) M
  -- the common factor between the terms of `rogers_transform` and those of the statement
  let U : Rˣ := (-1) ^ (M : ℤ) * t ^ (3 * (M : ℤ) ^ 2 + M + 4 * n * M - n ^ 2 - 3 * n) * (g b M * (g b n)⁻¹)
  have hsq : (2 : ℤ) • Additive.ofMul (-1 : Rˣ) = 0 := by
    rw [← ofMul_zpow, show ((-1 : Rˣ)) ^ (2 : ℤ) = 1 from Even.neg_one_zpow even_two, ofMul_one]
  refine (Units.isUnit U).mul_left_cancel ?_
  rw [mul_sum] at h
  rw [mul_sum, mul_sum, mul_sum]
  refine (sum_congr rfl fun j hj => ?_).trans (h.trans (sum_congr rfl fun l hl => ?_).symm)
  · obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hj))
    rw [show j + k - j = k by omega, gaussBinom_eq_unit hb, poch_eq_unit hb, poch_eq_unit hb, pow_choose_two,
      ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val,
      ← Units.val_pow_eq_pow_val, ← Units.val_pow_eq_pow_val]
    simp only [← Units.val_mul]
    congr 1
    apply Additive.ofMul.injective
    simp only [U, ofMul_mul, ofMul_zpow, ofMul_inv, ← zpow_natCast]
    push_cast
    module
  · obtain ⟨d, rfl⟩ := Nat.exists_eq_add_of_le (Nat.lt_succ_iff.1 (mem_range.1 hl))
    rw [show l + d - l = d by omega, gaussBinom_eq_unit hb, poch_eq_unit hb,
      show ((t : R) ^ 4) ^ (n + 1) * ((t : R) ^ 4) ^ (n + (l + d) + 1)
        = ((t : R) ^ 4) ^ (2 * n + (l + d) + 1 + 1) by ring,
      show ((t : R) ^ 4) ^ (n + 1) * ((t : R) ^ 4) ^ (n + 1) * ((t : R) ^ 4) ^ l
        = ((t : R) ^ 4) ^ (2 * n + l + 1 + 1) by ring, poch_eq_unit hb, poch_eq_unit hb, pow_choose_two,
      show 2 * n + l + 1 + d = 2 * n + (l + d) + 1 by ring,
      show ((-1 : R)) ^ l = (((-1) ^ (l : ℤ) : Rˣ) : R) by rw [zpow_natCast]; push_cast; rfl]
    simp only [← Units.val_mul]
    congr 1
    apply Additive.ofMul.injective
    simp only [U, ofMul_mul, ofMul_zpow, ofMul_inv]
    push_cast
    linear_combination (norm := module) (-(l : ℤ)) • hsq

end QCalculus.ClaspSum
