import QOU.Transcendental.BraidsAndKnots.CasimirMonodromy.CasimirKZ
import BraidKnotOctonion.MatrixQuantumModule

/-!
# The quantum integers for `q = e^{2πiκ}`

`sC_pow_unit`: if `q` is not a root of unity, then `q − q⁻¹` and the quantum integers `[r+1]` are not `0`.

Archimedean step: T3 `sC_pow_unit`
-/

set_option autoImplicit false

namespace KZHolonomy

open KZHolonomy.Cabling QOU.Mass.KohnoAssembly QOU.SchurWeyl QOU.Mass.QuantumSl2 QuantumWeight

theorem sC_pow_unit {κ : ℂ} (hκ : GenericParameter.NotRootOfUnity (qC κ)) : IsUnit (sC κ ^ 2 - (sC κ)⁻¹ ^ 2) ∧
    ∀ r, IsUnit (qintOf (sC κ ^ 2) ((sC κ)⁻¹ ^ 2) (r + 1)) := by
  have hqq : qC κ * (qC κ)⁻¹ = 1 := mul_inv_cancel₀ (qC_ne_zero κ)
  have hsi : (sC κ)⁻¹ ^ 2 = (qC κ)⁻¹ := by rw [inv_pow, sC_sq]
  have hpow : ∀ r, 0 < r → IsUnit (qC κ ^ r - 1) := fun r hr => isUnit_iff_ne_zero.2 (sub_ne_zero.2 (hκ r hr))
  rw [sC_sq, hsi]
  refine ⟨isUnit_sub_inv hqq hpow, fun r => ?_⟩
  have := isUnit_qfactOf hqq hpow (r + 1)
  rw [qfactOf_succ] at this
  exact isUnit_of_mul_isUnit_right this

end KZHolonomy
