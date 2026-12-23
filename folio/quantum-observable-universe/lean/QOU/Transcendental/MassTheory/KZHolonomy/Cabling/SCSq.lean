import QOU.Transcendental.MassTheory.KZHolonomy.Cabling.SCMul

/-!
# `s = e^{πiκ}` satisfies `s² = q = e^{2πiκ}`

Archimedean step: T3 `sC_sq`
-/

set_option autoImplicit false

namespace KZHolonomy.Cabling

open QOU.Mass.KohnoAssembly

theorem sC_sq (κ : ℂ) : sC κ ^ 2 = qC κ := by
  rw [sC, ← Complex.exp_nat_mul, qC]
  exact congrArg _ (by push_cast; ring)

end KZHolonomy.Cabling
