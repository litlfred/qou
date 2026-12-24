/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.QCalculus.GaroufalidisWheelerPochhammerModuleReal
import QOU.Transcendental.MathlibExt.FaddeevIntegral

/-!
# The cocycle at `S` of Garoufalidis–Wheeler Theorem 1.5 extends to the cut plane

`Ω_S` is the exponential of Faddeev's integral in the symmetric variable `b = √τ`, so it extends from the
upper half plane to every `τ` off the negative real axis.

-- Source: Garoufalidis–Wheeler, *Modular q-holonomic modules*, Theorem 1.5, proof §4.1.

Archimedean step: T1 `omegaSModular_holds`
-/

set_option autoImplicit false

namespace QOU.QCalculus.GaroufalidisWheelerPochhammerModule

/-- **Modularity of `Ω_S`**, with no hypothesis left. -/
theorem omegaSModular_holds : OmegaSModular :=
  Complex.Faddeev.exists_analytic_extension

end QOU.QCalculus.GaroufalidisWheelerPochhammerModule
