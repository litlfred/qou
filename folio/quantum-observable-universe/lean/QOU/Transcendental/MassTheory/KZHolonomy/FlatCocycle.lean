import QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle.BallSubset

/-!
# A flat connection on an open set is a local cocycle

Let `D ⊆ E` be open and `ω` a flat connection form on `D` (`IsFlatOn`).  For `x ∈ D` pick a ball
`B x ⊆ D` around `x` and let `Φ_x = radialTransport ω x` (transport along straight segments out
of `x`).  On `B x`, transport only depends on endpoints (`flat_transport_eq`), so for
`y, z ∈ B x`

    Φ_y(z) · Φ_x(y) = Φ_x(z).

Transport composes on the left (`U' = X U`), so the cocycle takes values in the opposite group
of units, `Aˣᵐᵒᵖ`.  `flatCocycle` packages this as a `LocalCocycle` on the subtype `D`, and
`LocalCocycle.transport` then extends the transport of `ω` to every continuous path in `D`,
homotopy invariantly (`QOU.MathlibExt.LocalCocycleTransport`).

The earlier steps of this file are a chain of modules under `FlatCocycle/`, one
archimedean step each (issue #12834).

Archimedean step: T1 flatCocycle_P
This file is split into a chain under `FlatCocycle/` (strangler ratchet
`transcendental-per-theorem`): each chain module carries one archimedean step. This root
holds the declarations other ratchets count and the ones on their dependency paths; the steps after it import it, so import `QOU.Transcendental.MassTheory.KZHolonomy.FlatCocycle.FlatCocycleP` for the whole file.

Archimedean step: T2 radialUnit_val
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
namespace KZHolonomy
open Set Metric _root_.MathlibExt
variable {E A : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedRing A] [NormedAlgebra ℝ A] [CompleteSpace A]
variable {ω : E → E →L[ℝ] A} {ω' : E → E →L[ℝ] E →L[ℝ] A} {D : Set E}

/-- Radial transport as an element of `Aˣᵐᵒᵖ` (and `1` where it is not a unit). -/
noncomputable def radialUnit (ω : E → E →L[ℝ] A) (x y : E) : Aˣᵐᵒᵖ := by
  classical
  exact if h : IsUnit (radialTransport ω x y) then MulOpposite.op h.unit else 1

theorem radialUnit_val {ω : E → E →L[ℝ] A} {x y : E} (h : IsUnit (radialTransport ω x y)) :
    ((radialUnit ω x y).unop : A) = radialTransport ω x y := by
  rw [radialUnit, dif_pos h]; rfl

/-- **The local cocycle of a flat connection** on an open set `D`. -/
noncomputable def flatCocycle (hD : IsOpen D) (hfl : IsFlatOn ω ω' D) : LocalCocycle D Aˣᵐᵒᵖ where
  P x y := radialUnit ω x.1 y.1
  U x := Subtype.val ⁻¹' ball x.1 (ballRadius hD x)
  isOpen_U x := isOpen_ball.preimage continuous_subtype_val
  mem_U x := mem_ball_self (ballRadius_pos hD x)
  cocycle x y hy z hz := by
    have hB := hfl.mono' (ball_subset hD x)
    have hc := convex_ball x.1 (ballRadius hD x)
    have hx : x.1 ∈ ball x.1 (ballRadius hD x) := mem_ball_self (ballRadius_pos hD x)
    apply MulOpposite.unop_injective
    apply Units.ext
    rw [MulOpposite.unop_mul, Units.val_mul,
      radialUnit_val (isUnit_radialTransport_of_convex hc hB hy hz),
      radialUnit_val (isUnit_radialTransport_of_convex hc hB hx hy),
      radialUnit_val (isUnit_radialTransport_of_convex hc hB hx hz)]
    exact radialTransport_comp isOpen_ball hc hB hx hy hz

end KZHolonomy
