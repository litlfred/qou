import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KronConstClosed
import QOU.Transcendental.QCalculus.GaroufalidisWheelerHypergeometricConnection.KronConstShift

/-!
# `GaroufalidisWheelerHypergeometricConnection`, step 38 of 61: `kron_const`

One archimedean step per module; the overview is in
`GaroufalidisWheelerHypergeometricConnection.lean`.

Archimedean step: T2 kron_const
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection

open Finset Filter Topology
open MathlibExt.QEulerSeries QOU.QCalculus.QPartialFractions
open MathlibExt.QPochhammerTheta (jacobiTheta jacobiThetaTerm jacobiTheta_div_q jacobiTheta_one qPochInf)
open QOU.Core.QGammaTower (cPoch)
open QOU.Core.QPochhammerThetaTerm (tri tri_sub_one)
open QOU.QCalculus.GaroufalidisWheelerSlash (e e_add e_ne_zero)
open QOU.QCalculus.GaroufalidisWheelerConnection (differentiable_e pochInf_eq_zero theta_diff
  theta_product theta_shift)
open QOU.QCalculus.GaroufalidisWheelerHypergeometric

variable {q : ℂ}

/-- **The constant of the Kronecker series**, for every `A` off the pole set. -/
theorem kron_const (hq0 : q ≠ 0) (hq : ‖q‖ < 1) {A : ℂ} (hA0 : A ≠ 0) (hA : ∀ s : ℤ, 1 - A * q ^ s ≠ 0) :
    kroneckerCoeff q A 0 * jacobiTheta A q = -(pochInf q q) ^ 3 := by
  have hs : ∀ n : ℤ, kroneckerCoeff q (q ^ n * A) 0 * jacobiTheta (q ^ n * A) q = kroneckerCoeff q A 0 * jacobiTheta A q := by
    have hd : ∀ n s : ℤ, 1 - q ^ n * A * q ^ s ≠ 0 := by
      intro n s; have := hA (n + s); rwa [zpow_add₀ hq0, ← mul_assoc, mul_comm A] at this
    have step : ∀ n : ℤ, kroneckerCoeff q (q ^ (n + 1) * A) 0 * jacobiTheta (q ^ (n + 1) * A) q =
        kroneckerCoeff q (q ^ n * A) 0 * jacobiTheta (q ^ n * A) q := by
      intro n
      rw [← kron_const_shift hq0 hq (mul_ne_zero (zpow_ne_zero n hq0) hA0) (hd n), zpow_add_one₀ hq0, mul_comm (q ^ n) q, mul_assoc]
    intro n
    induction n using Int.induction_on with
    | zero => simp
    | succ n ih => rw [step, ih]
    | pred n ih => rw [← ih, ← step, sub_add_cancel]
  have hq' : 0 < ‖q‖ := norm_pos_iff.2 hq0
  obtain ⟨n, h1, h2⟩ := exists_mem_Ioc_zpow (norm_pos_iff.2 hA0) (one_lt_inv₀ hq' |>.2 hq)
  rw [← hs (n + 1)]
  have e : ‖q ^ (n + 1) * A‖ = ‖q‖ ^ (n + 1) * ‖A‖ := by rw [norm_mul, norm_zpow]
  rw [inv_zpow] at h1 h2
  have hp : 0 < ‖q‖ ^ (n + 1) := zpow_pos hq' _
  refine kron_const_closed hq0 hq ?_ ?_ ?_
  · rw [e]
    calc ‖q‖ = ‖q‖ ^ (n + 1) * (‖q‖ ^ n)⁻¹ := by
          rw [zpow_add_one₀ hq'.ne', mul_comm (‖q‖ ^ n), mul_inv_cancel_right₀ (zpow_ne_zero _ hq'.ne')]
      _ < _ := mul_lt_mul_of_pos_left h1 hp
  · rw [e]
    calc _ ≤ ‖q‖ ^ (n + 1) * (‖q‖ ^ (n + 1))⁻¹ := mul_le_mul_of_nonneg_left h2 hp.le
      _ = 1 := mul_inv_cancel₀ hp.ne'
  · intro h; apply hA (n + 1); rw [mul_comm, h, sub_self]

end QOU.QCalculus.GaroufalidisWheelerHypergeometricConnection
