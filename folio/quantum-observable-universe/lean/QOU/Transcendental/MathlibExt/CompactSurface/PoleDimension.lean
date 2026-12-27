import QOU.Transcendental.MathlibExt.CompactSurface.PoleDimension.PoleMapSurjective

/-!
# `ℓ(nP)` in the function field

`ell_eq`: the space of the functions that are holomorphic outside `P` with a pole of order at most
`n` at `P` has the same dimension as `poleSpace P n` in the field of meromorphic functions.

Archimedean step: T3 ell_eq
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch Asymptotics
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {P : X.X} {n : ℕ}

/-- **`ℓ(nP)` in the function field.** -/
theorem ell_eq : ell X P n = Module.finrank ℂ (poleSpace P n) :=
  (LinearEquiv.ofBijective (poleMap P n) ⟨poleMap_injective, poleMap_surjective⟩).finrank_eq

end CompactSurface
