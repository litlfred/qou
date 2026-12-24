/-
Copyright (c) 2026 Quantum Observable Universe Authors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Quantum Observable Universe Formalization Team
-/
import MathlibExt.QBorel.ThetaExponents
import QOU.Transcendental.MathlibExt.QBorel.Defs

/-!
# One term of the q-Laplace sum: the even powers

Archimedean step: T2 even_term (the terms of the convergent series over `ℂ`).
-/

set_option autoImplicit false

namespace MathlibExt.QBorel

open Filter Topology Finset MathlibExt.QEulerSeries QOU.Core.QGammaTower QOU.Core.QRothe
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm)

open QOU.Core.QPochhammerThetaTerm in
/-- The even power `2 m` of the Euler series in the term `n` of the q-Laplace sum. -/
theorem even_term {q l x : ℂ} (hq0 : q ≠ 0) (hl : l ≠ 0) (hx : x ≠ 0) (n : ℤ)
    (m : ℕ) :
    q ^ tri (n - 1) * q ^ tri (n - 1) * (-1 * l * q⁻¹) ^ n * (l * x⁻¹) ^ n
        * eulerTerm q (q ^ 2 * l⁻¹ * (q ^ n)⁻¹) (2 * m)
      = jacobiThetaTerm (l ^ 2 * (q ^ 3)⁻¹ * x⁻¹) (q ^ 2) (n - m)
        * phiTerm (q ^ 2) q (q ^ 2 / x) m := by
  have h := congrArg Units.val (even_monomial (Units.mk0 q hq0) (Units.mk0 l hl) (Units.mk0 x hx) n m)
  simp only [Units.val_mul, Units.val_zpow_eq_zpow_val, Units.val_inv_eq_inv_val, Units.val_mk0,
    Units.val_neg, Units.val_one] at h
  have h' : q ^ tri (n - 1) * q ^ tri (n - 1) * (-1 * l * q⁻¹) ^ n * (l * x⁻¹) ^ n
        * ((-1) ^ (2 * m) * q ^ QOU.Core.QRothe.tri (2 * m) * (q ^ 2 * l⁻¹ * (q ^ n)⁻¹) ^ (2 * m))
      = (-1) ^ (n - m) * (q ^ 2) ^ tri (n - m) * (l ^ 2 * (q ^ 3)⁻¹ * x⁻¹) ^ (n - m)
        * ((-1) ^ m * (q ^ 2) ^ QOU.Core.QRothe.tri m * (q ^ 2 * x⁻¹) ^ m) := by
    exact_mod_cast h
  rw [eulerTerm, Ring.inverse_eq_inv', qPoch_two_mul, phiTerm, jacobiThetaTerm, ← mul_assoc, h']
  simp only [div_eq_mul_inv, mul_inv]
  ring

end MathlibExt.QBorel
