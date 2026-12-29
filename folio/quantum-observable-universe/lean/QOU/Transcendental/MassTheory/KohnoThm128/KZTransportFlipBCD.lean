import QOU.Transcendental.MassTheory.KohnoThm128.KZTransportBCD

/-!
# Kohno, Theorem 1.2.8 in types B, C, D: the KZ monodromy from any transport

For a spanning family `X` of `so(N)` or `sp(N)` with trace-dual family `Y`, and any solution `U` of
the transport equation `IsKZTransport`, the operator `P_{j,j+1} U(1)` is the value at `σ_j` of the
monodromy representation `kzVec`. The equation is linear, so it has only one solution.

-- Ref: [kohno1987] T. Kohno, Ann. Inst. Fourier 37 (1987) 139–160, Thm 1.2.8.

Archimedean step: T3 `IsKZTransport.flip_mul_eq`
-/

set_option autoImplicit false

namespace QOU.Mass.KohnoThm128

attribute [local instance 100] LieRing.ofAssociativeRing LieAlgebra.ofAssociativeAlgebra

open Set KZHolonomy KZHolonomy.General QOU.MathlibExt.Braid
open QOU.KohnoBCD QOU.KohnoBCD.BMWTensor QOU.KohnoBCD.RMatrixBraid
open HeckeTemperleyLieb.YangBaxterBraidAction

variable {N n : ℕ}

/-- **Every KZ transport gives the monodromy representation.** -/
theorem IsKZTransport.flip_mul_eq {ε : ℤˣ} {d : ℂˣ → Fin N → ℂˣ} (h : IsVectorFamily ε d) {r : ℕ}
    {X Y : Fin r → Module.End ℂ (Fin N → ℂ)} (hY : ∀ a, Y a ∈ formLie (d 1))
    (hspan : (formLie (d 1)).toSubmodule ≤ Submodule.span ℂ (range X))
    (hdual : ∀ a b, LinearMap.trace ℂ _ (X a * Y b) = if a = b then 1 else 0) {κ : ℂ}
    {j : Fin (n + 1)} {U : ℝ → Op N n} (hU : IsKZTransport X Y κ j U) :
    flipAt N n j * U 1 = (kzVec h n κ (σ j) : Op N n) := by
  let hΩ := (h.isBrauer (n := n) (opA N n)).brauerRes_fourT (2 : ℂ)⁻¹
  have hU' := genFundOf_spec hΩ κ j
  have h1 : U 1 = genFundOf hΩ κ j 1 :=
    linear_eqOn_of_hasDerivWithinAt (continuousOn_genCoeffOf hΩ κ j)
      (fun t ht => by rw [kzFormOf_casimir h hY hspan hdual κ j t]; exact hU.2 t ht) hU'.2
      (hU.1.trans hU'.1.symm) ⟨zero_le_one, le_rfl⟩
  have h2 := kzBraidRepOf_σ (P := permIn (opA N n)) hΩ κ
    ((h.isBrauer (opA N n)).brauerRes_equivariant _) j
  rw [h1, flipAt, ← permIn_adjSwap]
  exact h2.symm

end QOU.Mass.KohnoThm128
