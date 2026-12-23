import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.SCMul
import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.IsKZJimboIff

/-!
# For `c = 1/2` the scalar `e^{−2πiκc}` of a crossing is `s⁻¹`, `s = e^{πiκ}`

Archimedean step: T3 `shiftC_half`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.Mass.KohnoAssembly

theorem shiftC_half (κ : ℂ) : shiftC (⅟2 : ℂ) κ = (sC κ)⁻¹ := by
  rw [shiftC, sC]
  refine congrArg (fun z => (Complex.exp z)⁻¹) ?_
  rw [invOf_eq_inv]; ring

end KZHolonomy.Cabling
