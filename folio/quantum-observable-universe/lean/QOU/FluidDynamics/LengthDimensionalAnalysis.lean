import MathlibContrib.Algebra.Ring.LengthDimensionalAnalysis
import Mathlib.Algebra.Module.Prod

/-!
# `QOU.FluidDynamics.LengthDimensionalAnalysis` (import shim)

This module moved to `MathlibContrib.Algebra.Ring.LengthDimensionalAnalysis` in the `MathlibContrib` package of
litlfred/mathlib4 (epic qou-tcvs). This module re-exports it, so existing
`import QOU.FluidDynamics.LengthDimensionalAnalysis` lines keep working.
-/

set_option autoImplicit false
namespace QOU.FluidDynamics.LengthDimensionalAnalysis
variable {R : Type*} [CommRing R]
/-- **Every item of the one-length-unit page.** With the dimensions `hbar = M L² T⁻¹`, `c = L T⁻¹`,
`m = M` and `ε = M L² T⁻²`, written as exponents of `(M, L, T)`:
(a) `hbar^a c^b m^d` is a length if and only if it is `hbar/(m c)`;
(b) `hbar^a c^b m^d ε^e` is a length if and only if it is `(hbar/(m c)) (ε/(m c²))^e`;
(c) a function `ℓ(u, q)` with `ℓ(k u, q) = k ℓ(u, q)` is `u ℓ(1, q)`. -/
theorem length_unit_every_item :
    (∀ a b d : ℤ, a • ((1 : ℤ), (2 : ℤ), (-1 : ℤ)) + b • ((0 : ℤ), (1 : ℤ), (-1 : ℤ)) +
        d • ((1 : ℤ), (0 : ℤ), (0 : ℤ)) = (0, 1, 0) ↔ a = 1 ∧ b = -1 ∧ d = -1) ∧
    (∀ a b d e : ℤ, a • ((1 : ℤ), (2 : ℤ), (-1 : ℤ)) + b • ((0 : ℤ), (1 : ℤ), (-1 : ℤ)) +
        d • ((1 : ℤ), (0 : ℤ), (0 : ℤ)) + e • ((1 : ℤ), (2 : ℤ), (-2 : ℤ)) = (0, 1, 0) ↔
        a = 1 ∧ b = -1 + e * -2 ∧ d = -1 + e * -1) ∧
    ∀ {R : Type*} [CommRing R] (len : R → R → R), (∀ k u q, len (k * u) q = k * len u q) →
      ∀ u q, len u q = u * len 1 q := by
  refine ⟨fun a b d => ?_, fun a b d e => ?_, fun len h u q => by simpa using h u 1 q⟩
  · simp only [Prod.smul_mk, Prod.mk_add_mk, Prod.mk.injEq, smul_eq_mul]
    omega
  · simp only [Prod.smul_mk, Prod.mk_add_mk, Prod.mk.injEq, smul_eq_mul]
    omega

end QOU.FluidDynamics.LengthDimensionalAnalysis

