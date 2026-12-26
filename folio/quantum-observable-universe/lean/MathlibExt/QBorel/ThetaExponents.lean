/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import Mathlib.Algebra.Ring.Units
import Mathlib.Algebra.Group.TypeTags.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Module
import QOU.Core.QPochhammerThetaTerm
import QOU.Core.QRothe

/-!
# The exponents in the q-Laplace transform of a q-exponential

The term `n` of the q-Laplace sum of `1/(ξ/q; q)_∞` on the spiral `λ q^ℤ` is a power series in `q^{-n}`
with a Gaussian factor in `n`. For the even power `2m` (the odd power `2m+1`) the substitution
`n = j + m` separates the term into a function of `j` and a function of `m`. These are identities between
Laurent monomials in units of a commutative ring.
-/

set_option autoImplicit false

namespace MathlibExt.QBorel

open QOU.Core.QPochhammerThetaTerm (tri two_mul_tri)

section Additive

variable {A : Type*} [AddCommGroup A] {S Q L X : A}

private theorem even_add (hS : (2 : ℤ) • S = 0) {n m t u v w : ℤ} (ht : 2 * t = n * (n - 1))
    (hu : 2 * u = (n - m) * (n - m + 1)) (hv : 2 * v = m * (m - 1)) (hw : w = m * (2 * m - 1)) :
    t • Q + t • Q + n • (S + L - Q) + n • (L - X)
        + ((2 * m) • S + w • Q + (2 * m) • ((2 : ℤ) • Q - L - n • Q))
      = (n - m) • S + u • (2 : ℤ) • Q + (n - m) • ((2 : ℤ) • L - (3 : ℤ) • Q - X)
        + (m • S + v • (2 : ℤ) • Q + m • ((2 : ℤ) • Q - X)) := by
  linear_combination (norm := module) m • hS + ht • Q - hu • Q - hv • Q + hw • Q

private theorem odd_add (hS : (2 : ℤ) • S = 0) {n m t u v w : ℤ} (ht : 2 * t = n * (n - 1))
    (hu : 2 * u = (n - m) * (n - m + 1)) (hv : 2 * v = m * (m - 1)) (hw : w = m * (2 * m + 1)) :
    t • Q + t • Q + n • (S + L - Q) + n • (L - X)
        + ((2 * m + 1) • S + w • Q + (2 * m + 1) • ((2 : ℤ) • Q - L - n • Q))
      = (n - m) • S + u • (2 : ℤ) • Q + (n - m) • ((2 : ℤ) • L - (4 : ℤ) • Q - X)
        + (S + (2 : ℤ) • Q - L + (m • S + v • (2 : ℤ) • Q + m • ((3 : ℤ) • Q - X))) := by
  linear_combination (norm := module) m • hS + ht • Q - hu • Q - hv • Q + hw • Q

end Additive

theorem two_mul_natTri (m : ℕ) : 2 * (QOU.Core.QRothe.tri m : ℤ) = m * (m - 1) := by
  induction m with
  | zero => simp
  | succ m ih => rw [QOU.Core.QRothe.tri_succ]; push_cast; linear_combination ih

theorem natTri_two_mul (m : ℕ) : (QOU.Core.QRothe.tri (2 * m) : ℤ) = m * (2 * m - 1) := by
  have h := two_mul_natTri (2 * m)
  push_cast at h
  have : (2 : ℤ) * QOU.Core.QRothe.tri (2 * m) = 2 * (m * (2 * m - 1)) := by rw [h]; ring
  omega

theorem natTri_two_mul_add_one (m : ℕ) :
    (QOU.Core.QRothe.tri (2 * m + 1) : ℤ) = m * (2 * m + 1) := by
  rw [QOU.Core.QRothe.tri_succ]
  push_cast
  rw [natTri_two_mul]
  ring

theorem two_mul_tri_sub_one (n : ℤ) : 2 * tri (n - 1) = n * (n - 1) := by
  rw [two_mul_tri]; ring

variable {R : Type*} [CommRing R] (q l x : Rˣ)

theorem even_monomial (n : ℤ) (m : ℕ) :
    q ^ tri (n - 1) * q ^ tri (n - 1) * (-1 * l * q⁻¹) ^ n * (l * x⁻¹) ^ n
        * ((-1) ^ (2 * m : ℤ) * q ^ (QOU.Core.QRothe.tri (2 * m) : ℤ)
          * (q ^ (2 : ℤ) * l⁻¹ * (q ^ n)⁻¹) ^ (2 * m : ℤ))
      = (-1) ^ (n - m) * (q ^ (2 : ℤ)) ^ tri (n - m) * (l ^ (2 : ℤ) * (q ^ (3 : ℤ))⁻¹ * x⁻¹) ^ (n - m)
        * ((-1) ^ (m : ℤ) * (q ^ (2 : ℤ)) ^ (QOU.Core.QRothe.tri m : ℤ)
          * (q ^ (2 : ℤ) * x⁻¹) ^ (m : ℤ)) :=
  even_add (A := Additive Rˣ) (S := Additive.ofMul (-1)) (Q := Additive.ofMul q)
    (L := Additive.ofMul l) (X := Additive.ofMul x)
    (show ((-1 : Rˣ)) ^ (2 : ℤ) = 1 from by rw [zpow_ofNat, neg_one_sq]) (two_mul_tri_sub_one n) (two_mul_tri _)
    (two_mul_natTri m) (natTri_two_mul m)

theorem odd_monomial (n : ℤ) (m : ℕ) :
    q ^ tri (n - 1) * q ^ tri (n - 1) * (-1 * l * q⁻¹) ^ n * (l * x⁻¹) ^ n
        * ((-1) ^ (2 * m + 1 : ℤ) * q ^ (QOU.Core.QRothe.tri (2 * m + 1) : ℤ)
          * (q ^ (2 : ℤ) * l⁻¹ * (q ^ n)⁻¹) ^ (2 * m + 1 : ℤ))
      = (-1) ^ (n - m) * (q ^ (2 : ℤ)) ^ tri (n - m) * (l ^ (2 : ℤ) * (q ^ (4 : ℤ))⁻¹ * x⁻¹) ^ (n - m)
        * (-1 * q ^ (2 : ℤ) * l⁻¹ * ((-1) ^ (m : ℤ) * (q ^ (2 : ℤ)) ^ (QOU.Core.QRothe.tri m : ℤ)
          * (q ^ (3 : ℤ) * x⁻¹) ^ (m : ℤ))) :=
  odd_add (A := Additive Rˣ) (S := Additive.ofMul (-1)) (Q := Additive.ofMul q)
    (L := Additive.ofMul l) (X := Additive.ofMul x)
    (show ((-1 : Rˣ)) ^ (2 : ℤ) = 1 from by rw [zpow_ofNat, neg_one_sq]) (two_mul_tri_sub_one n) (two_mul_tri _)
    (two_mul_natTri m) (natTri_two_mul_add_one m)

/-- `(q; q)_{2m} = (q; q²)_m (q²; q²)_m`. -/
theorem qPoch_two_mul (p : R) (m : ℕ) : QOU.Core.QGammaTower.qPoch p (2 * m)
    = QOU.Core.QGammaTower.cPoch (p ^ 2) p m * QOU.Core.QGammaTower.qPoch (p ^ 2) m := by
  induction m with
  | zero => simp [QOU.Core.QGammaTower.qPoch]
  | succ m ih =>
    rw [show 2 * (m + 1) = 2 * m + 1 + 1 by ring, QOU.Core.QRothe.qPoch_succ,
      QOU.Core.QRothe.qPoch_succ, ih, QOU.Core.QGammaTower.cPoch_succ, QOU.Core.QRothe.qPoch_succ]
    ring

/-- `(q; q)_{2m+1} = (1 - q) (q³; q²)_m (q²; q²)_m`. -/
theorem qPoch_two_mul_add_one (p : R) (m : ℕ) : QOU.Core.QGammaTower.qPoch p (2 * m + 1)
    = (1 - p) * QOU.Core.QGammaTower.cPoch (p ^ 2) (p ^ 3) m
      * QOU.Core.QGammaTower.qPoch (p ^ 2) m := by
  induction m with
  | zero => simp [QOU.Core.QGammaTower.qPoch]
  | succ m ih =>
    rw [show 2 * (m + 1) + 1 = 2 * m + 1 + 1 + 1 by ring, QOU.Core.QRothe.qPoch_succ,
      QOU.Core.QRothe.qPoch_succ, ih, QOU.Core.QGammaTower.cPoch_succ, QOU.Core.QRothe.qPoch_succ]
    ring

end MathlibExt.QBorel
