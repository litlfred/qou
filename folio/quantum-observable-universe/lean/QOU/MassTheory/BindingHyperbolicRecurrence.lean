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
`n ↦ u^n` over any commutative ring with `u` and `2` units (zero `Real.*` imports; §7c)
and adds the `det = +1` transfer factorisation and `τ = 2 · qCosh u` trace identity.
-/

namespace QOU.Mass.BindingHyperbolicRecurrence

open QOU.QBeta

variable {K : Type*} [CommRing K]

/-- **The binding transfer kernel factors into a `det = +1` hyperbolic eigenvalue pair.**
`R(q,x) = x² − (lam + lam⁻¹)x + 1 = (x − lam)(x − lam⁻¹)` for a unit `lam`. -/
theorem binding_kernel_factors (lam : Kˣ) (x : K) :
    x ^ 2 - ((lam : K) + ↑lam⁻¹) * x + 1 = (x - lam) * (x - ↑lam⁻¹) := by
  have h : (lam : K) * ↑lam⁻¹ = 1 := lam.mul_inv
  linear_combination -h

/-- **`qCosh (u ^ n)` is the EVEN solution of the depth-2 binding recurrence** with `τ = 2 · qCosh u`:
`qCosh (u ^ (n + 2)) = 2 * qCosh u * qCosh (u ^ (n + 1)) - qCosh (u ^ n)` (`u`, `2` units). -/
theorem cosh_satisfies_binding_recurrence (u : Kˣ) (h2 : IsUnit (2 : K)) (n : ℕ) :
    qCosh ((u : K) ^ (n + 2))
      = 2 * qCosh (u : K) * qCosh ((u : K) ^ (n + 1)) - qCosh ((u : K) ^ n) := by
  have h := reeb_tower_cosh_step ((u : K) ^ (n + 1)) (u : K) ((u.isUnit).pow (n + 1)) u.isUnit h2
  rw [Ring.inverse_unit] at h
  have h1 : (u : K) ^ (n + 1) * u = (u : K) ^ (n + 2) := by ring
  have h2' : (u : K) ^ (n + 1) * ↑u⁻¹ = (u : K) ^ n := by
    rw [pow_succ, mul_assoc, u.mul_inv, mul_one]
  rwa [h1, h2'] at h

/-- **`qSinh (u ^ n)` is the ODD solution of the depth-2 binding recurrence** with `τ = 2 · qCosh u`:
`qSinh (u ^ (n + 2)) = 2 * qCosh u * qSinh (u ^ (n + 1)) - qSinh (u ^ n)` (`u`, `2` units). -/
theorem sinh_satisfies_binding_recurrence (u : Kˣ) (h2 : IsUnit (2 : K)) (n : ℕ) :
    qSinh ((u : K) ^ (n + 2))
      = 2 * qCosh (u : K) * qSinh ((u : K) ^ (n + 1)) - qSinh ((u : K) ^ n) := by
  have h := reeb_tower_sinh_step ((u : K) ^ (n + 1)) (u : K) ((u.isUnit).pow (n + 1))
    u.isUnit h2
  rw [Ring.inverse_unit] at h
  have h1 : (u : K) ^ (n + 1) * u = (u : K) ^ (n + 2) := by ring
  have h2' : (u : K) ^ (n + 1) * ↑u⁻¹ = (u : K) ^ n := by
    rw [pow_succ, mul_assoc, u.mul_inv, mul_one]
  rwa [h1, h2'] at h

/-- **The binding trace is `2 · qCosh u` for any reciprocal eigenvalue pair `(u, u⁻¹)`**
(`u`, `2` units). -/
theorem binding_trace_two_cosh (u : Kˣ) (h2 : IsUnit (2 : K)) :
    (u : K) + ↑u⁻¹ = 2 * qCosh (u : K) := by
  rw [qCosh, Ring.inverse_unit, mul_comm, mul_assoc, Ring.inverse_mul_cancel _ h2, mul_one]

/-- **Eigenvalue root identity of the binding transfer kernel (`qou-4mrb`).**
For any unit eigenvalue `lam`, `lam ^ 2 - (lam + lam⁻¹) * lam + 1 = 0`. -/
theorem binding_kernel_eval_root (lam : Kˣ) :
    (lam : K) ^ 2 - ((lam : K) + ↑lam⁻¹) * lam + 1 = 0 := by
  rw [binding_kernel_factors lam (lam : K)]
  ring

end QOU.Mass.BindingHyperbolicRecurrence
