import QOU.Transcendental.MassTheory.KohnoThm128.KZTransportBCD

/-!
# Kohno, Theorem 1.2.8 in types B, C, D: KZ transports exist

The transport equation of `IsKZTransport` has a solution for every `κ` and `j`. So the statement
`KohnoBCD`, which quantifies over all transports, is not vacuous.

Archimedean step: T3 `exists_isKZTransport`
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoThm128

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open Set KZHolonomy KZHolonomy.General QOU.MathlibExt.Braid
open QOU.KohnoBCD QOU.KohnoBCD.BMWTensor QOU.KohnoBCD.RMatrixBraid

/-- **KZ transports exist** along every half-turn. -/
theorem exists_isKZTransport {N : ℕ} (n : ℕ) {ε : ℤˣ} {d : ℂˣ → Fin N → ℂˣ}
    (h : IsVectorFamily ε d) {r : ℕ} {X Y : Fin r → Module.End ℂ (Fin N → ℂ)}
    (hY : ∀ a, Y a ∈ formLie (d 1))
    (hspan : (formLie (d 1)).toSubmodule ≤ Submodule.span ℂ (range X))
    (hdual : ∀ a b, LinearMap.trace ℂ _ (X a * Y b) = if a = b then 1 else 0) (κ : ℂ)
    (j : Fin (n + 1)) : ∃ U : ℝ → Op N n, IsKZTransport X Y κ j U := by
  have hU := genFundOf_spec ((h.isBrauer (n := n) (opA N n)).brauerRes_fourT (2 : ℂ)⁻¹) κ j
  refine ⟨_, hU.1, fun t ht => ?_⟩
  rw [← kzFormOf_casimir h hY hspan hdual κ j t]
  exact hU.2 t ht

end QOU.Mass.KohnoThm128
