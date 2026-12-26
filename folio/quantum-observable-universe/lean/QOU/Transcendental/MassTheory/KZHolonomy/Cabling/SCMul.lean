import QOU.Transcendental.MassTheory.KohnoAssemblyGL

/-!
# The parameter `s = e^{πiκ}`, a square root of `q = e^{2πiκ}`, is a unit

Archimedean step: T3 `sC_mul`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.Mass.KohnoAssembly

/-- `s = e^{πiκ}`. -/
noncomputable def sC (κ : ℂ) : ℂ := Complex.exp (κ * (Real.pi * Complex.I))

theorem sC_mul (κ : ℂ) : sC κ * (sC κ)⁻¹ = 1 := mul_inv_cancel₀ (Complex.exp_ne_zero _)

end KZHolonomy.Cabling
