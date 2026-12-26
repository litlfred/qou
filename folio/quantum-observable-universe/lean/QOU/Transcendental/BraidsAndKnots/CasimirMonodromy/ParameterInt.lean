import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.ParameterUnits
import BraidKnotOctonion.QuantumWeylModule

/-!
# The quantum integers for negative and positive integers

`qU κ` is the number `q = e^{2πiκ}` as a unit, and `qU_int`: if `q` is not a root of unity, then `[r] ≠ 0` for every integer `r ≠ 0`.

Archimedean step: T3 `qU_int`
-/

set_option autoImplicit false

namespace KZHolonomy

open KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl QOU.Mass.QuantumSl2 QuantumWeight

/-- `q = e^{2πiκ}` as a unit. -/
noncomputable def qU (κ : ℂ) : ℂˣ := Units.mk0 (qC κ) (qC_ne_zero κ)

theorem qU_int {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) (r : ℤ) (hr : r ≠ 0) : IsUnit (qIntZ (A := ℂ) (qU κ) r) := by
  refine isUnit_iff_ne_zero.2 fun h0 => ?_
  have h1 := sub_mul_qIntZ (qU κ) r
  rw [h0, mul_zero, zpow_neg, eq_comm, sub_eq_zero] at h1
  have h2 : (qU κ) ^ r = ((qU κ) ^ r)⁻¹ := Units.ext h1
  have h3 : (qU κ) ^ (2 * r) = 1 := by rw [two_mul, zpow_add]; nth_rw 2 [h2]; exact mul_inv_cancel _
  have h4 : (qU κ) ^ (2 * r).natAbs = 1 := by
    rcases Int.natAbs_eq (2 * r) with e | e
    · rw [e, zpow_natCast] at h3; exact h3
    · rw [e, zpow_neg, zpow_natCast, inv_eq_one] at h3; exact h3
  exact hκ (2 * r).natAbs (by omega) (by have := congrArg Units.val h4; rwa [Units.val_pow_eq_pow_val] at this)

end KZHolonomy
