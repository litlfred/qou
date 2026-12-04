import QOU.Nuclear.ReebTowerJacobiAnger
import Mathlib.Tactic.FieldSimp

/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
-/

set_option autoImplicit false

/-!
# QOU.Mass.BindingHyperbolicRecurrence — Layer 1: the algebraic Laurent hyperbolic recurrence

**The n ≤ 4 effective layer of the binding prolongation `a_D^(n)`.** Sibling PR #2795 settled
that the *global* `a_D^(n)` is super-exponential (`lw`/#1765, a q-Bessel-class object — see the
companion `BindingQBesselKernel`), while the **depth-2 SL₂ recurrence**

  `a_D^(n+2) = τ · a_D^(n+1) − a_D^(n)`,    `det = 1`   (`sl2-prolongation-recurrence`)

is the **geometric** effective reading fit to the three binding anchors `n = 2, 3, 4`
(deuteron `n=2`, ⁴He magic-shell `n=4`). `NaStokesKeystone.tau_in_stokes_eigenvalue_gap` proved
`τ = 3(3[2]²+2)/(4([2]+2))`, a **bar-even** number ≥ 2.

## The binding Layer-1 tower **is** the Reeb Laurent growth tower

The Laurent hyperbolic recurrence is formalised generally in `QOU.QBeta.ReebTowerJacobiAnger`
(`reeb_tower_cosh_step` / `reeb_tower_sinh_step` on `qCosh u = (u + u⁻¹)/2` and
`qSinh u = (u - u⁻¹)/2`). This file specialises that machinery to the binding index tower
`n ↦ u^n` over any characteristic-zero field `[Field K] [CharZero K]` (zero `Real.*` imports)
and adds the `det = +1` transfer factorisation and `τ = 2 · qCosh u` trace identity.
-/

namespace QOU.Mass.BindingHyperbolicRecurrence

open QOU.QBeta

variable {K : Type*} [Field K] [CharZero K]

/-- **The binding transfer kernel factors into a `det = +1` hyperbolic eigenvalue pair.**
`R(q,x) = x² − (lam + lam⁻¹)x + 1 = (x − lam)(x − lam⁻¹)` for `lam ≠ 0`. -/
theorem binding_kernel_factors (lam x : K) (hlam : lam ≠ 0) :
    x ^ 2 - (lam + lam⁻¹) * x + 1 = (x - lam) * (x - lam⁻¹) := by
  field_simp
  ring

/-- **`qCosh (u ^ n)` is the EVEN solution of the depth-2 binding recurrence** with `τ = 2 · qCosh u`:
`qCosh (u ^ (n + 2)) = 2 * qCosh u * qCosh (u ^ (n + 1)) - qCosh (u ^ n)`. -/
theorem cosh_satisfies_binding_recurrence (u : K) (hu : u ≠ 0) (n : ℕ) :
    qCosh (u ^ (n + 2))
      = 2 * qCosh u * qCosh (u ^ (n + 1)) - qCosh (u ^ n) := by
  have hun1 : u ^ (n + 1) ≠ 0 := pow_ne_zero (n + 1) hu
  have h := reeb_tower_cosh_step (u ^ (n + 1)) u (isUnit_iff_ne_zero.mpr hun1)
    (isUnit_iff_ne_zero.mpr hu) (isUnit_iff_ne_zero.mpr (by norm_num : (2 : K) ≠ 0))
  rw [Ring.inverse_eq_inv'] at h
  have h1 : u ^ (n + 1) * u = u ^ (n + 2) := by ring
  have h2 : u ^ (n + 1) * u⁻¹ = u ^ n := by
    rw [pow_succ, mul_assoc, mul_inv_cancel₀ hu, mul_one]
  rwa [h1, h2] at h

/-- **`qSinh (u ^ n)` is the ODD solution of the depth-2 binding recurrence** with `τ = 2 · qCosh u`:
`qSinh (u ^ (n + 2)) = 2 * qCosh u * qSinh (u ^ (n + 1)) - qSinh (u ^ n)`. -/
theorem sinh_satisfies_binding_recurrence (u : K) (hu : u ≠ 0) (n : ℕ) :
    qSinh (u ^ (n + 2))
      = 2 * qCosh u * qSinh (u ^ (n + 1)) - qSinh (u ^ n) := by
  have hun1 : u ^ (n + 1) ≠ 0 := pow_ne_zero (n + 1) hu
  have h := reeb_tower_sinh_step (u ^ (n + 1)) u (isUnit_iff_ne_zero.mpr hun1)
    (isUnit_iff_ne_zero.mpr hu) (isUnit_iff_ne_zero.mpr (by norm_num : (2 : K) ≠ 0))
  rw [Ring.inverse_eq_inv'] at h
  have h1 : u ^ (n + 1) * u = u ^ (n + 2) := by ring
  have h2 : u ^ (n + 1) * u⁻¹ = u ^ n := by
    rw [pow_succ, mul_assoc, mul_inv_cancel₀ hu, mul_one]
  rwa [h1, h2] at h

/-- **The binding trace is `2 · qCosh u` for any reciprocal eigenvalue pair `(u, u⁻¹)`.** -/
theorem binding_trace_two_cosh (u : K) :
    u + u⁻¹ = 2 * qCosh u := by
  simp only [qCosh, Ring.inverse_eq_inv', ← div_eq_mul_inv]
  exact (mul_div_cancel₀ (u + u⁻¹) (by norm_num : (2 : K) ≠ 0)).symm

/-- **Eigenvalue root identity of the binding transfer kernel (`qou-4mrb`).**
For any nonzero eigenvalue `lam : K`, `lam ^ 2 - (lam + lam⁻¹) * lam + 1 = 0`. -/
theorem binding_kernel_eval_root (lam : K) (hlam : lam ≠ 0) :
    lam ^ 2 - (lam + lam⁻¹) * lam + 1 = 0 := by
  rw [binding_kernel_factors lam lam hlam]
  ring

end QOU.Mass.BindingHyperbolicRecurrence
