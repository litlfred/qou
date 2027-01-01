import QOU.Transcendental.FluidDynamics.Sphere3.Transport
import QOU.Transcendental.FluidDynamics.HyperbolicSpace3.Transport
import QOU.Transcendental.MathlibExt.GaussLinking.GaussTheorem

/-!
# DeTurck–Gluck, Theorem 1: the linking integrals on the 3-sphere and in hyperbolic 3-space

The statement. Two disjoint closed curves are given, each continuous and differentiable outside a countable set with bounded derivative;
the source takes smooth curves.

**The linking number** is defined without these integrals. Gauss's integral of two disjoint closed curves in `ℝ³` is their linking number:
it is an integer, constant under deformations through disjoint curves, and the signed number of crossings of a projection
(`MathlibExt.GaussLinking.gauss_linking`).
* Hyperbolic space is the upper half-space, an open subset of `ℝ³` with the same orientation, and any two disjoint curves can be moved
  within it to curves in a small ball. So the linking number is that of the curves in `ℝ³` (`H3.link`).
* For `S³` a point `p` off both curves is removed. The stereographic projection `S3.stereo p` maps the rest to `ℝ³`. It is the projection
  `x ↦ Im x / (1 + Re x)` from `-1`, after the left translation that takes `p` to `-1`; it preserves the orientation for which the frame
  `y i, y j, y k` is positive. The linking number is that of the two images (`S3.link p`).
  There is such a point `p`, and the number does not depend on it (`DeTurckGluck.link_eq_link`).
* The source does not state the orientation of `S³` in its first section. The formula with left translation is true only for the
  orientation used here: for the opposite one the linking number and the triple product change sign, and the last term does not.

**The integrands.** Tangent vectors are read in the positive orthonormal frames `y i, y j, y k` of `S³` and `t ∂₁, t ∂₂, t ∂₃` of `H³`. In the
frame of `S³` the differential of the left translation by `y x⁻¹` from `x` to `y` is the identity, since it maps `x a` to `y a`. The
gradient at `y` of `ϕ(d(x, y))` is `ϕ'(d(x, y))` times `gradDist x y`.

-- Ref: [deturck-gluck2008] D. DeTurck, H. Gluck, *The Gauss linking integral on the 3-sphere and in hyperbolic 3-space*, Theorem 1.
-/

set_option autoImplicit false

open MeasureTheory Set Real
open MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace QOU.FluidDynamics

/-- The triple product `(u × v) ⬝ w` in `ℝ³`. -/
def triple (u v w : EuclideanSpace ℝ (Fin 3)) : ℝ :=
  (u 1 * v 2 - u 2 * v 1) * w 0 + (u 2 * v 0 - u 0 * v 2) * w 1 + (u 0 * v 1 - u 1 * v 0) * w 2

namespace S3

/-- A closed curve in `S³`, differentiable outside a countable set, with bounded derivative. -/
structure ClosedCurve (a : ℝ) (γ : ℝ → S3) : Prop where
  nonneg : 0 ≤ a
  cont : ContinuousOn (fun s => (γ s).v) (Icc 0 a)
  closed : γ a = γ 0
  ex : ∃ C : Set ℝ, C.Countable ∧ ∃ B : ℝ, ∀ t ∈ Ioo 0 a \ C,
    DifferentiableAt ℝ (fun s => (γ s).v) t ∧ ‖deriv (fun s => (γ s).v) t‖ ≤ B

/-- The velocity in the frame. -/
noncomputable def vel (γ : ℝ → S3) (s : ℝ) : T3 := comp (γ s).v (deriv (fun r => (γ r).v) s)

/-- **The stereographic projection** from the point `p`. -/
noncomputable def stereo (p x : S3) : Fin 3 → ℝ := fun i => comp (-p.v) x.v i / (1 - inner ℝ p.v x.v)

/-- **The linking number** of two closed curves in `S³` that do not pass through `p`. -/
noncomputable def link (p : S3) (a b : ℝ) (γ η : ℝ → S3) : ℝ := gaussInt a b (fun s => stereo p (γ s)) fun t => stereo p (η t)

/-- The integral of `L(dx/ds) × dy/dt ⬝ ∇_y ϕ`, with left translation. -/
noncomputable def leftInt (ϕ : ℝ → ℝ) (a b : ℝ) (γ η : ℝ → S3) : ℝ :=
  ∫ p in Ioc 0 a ×ˢ Ioc 0 b,
    triple (vel γ p.1) (vel η p.2) (deriv ϕ (dist (γ p.1) (η p.2)) • gradDist (γ p.1) (η p.2))

/-- The integral of `L(dx/ds) ⬝ dy/dt`, with left translation. -/
noncomputable def leftDot (a b : ℝ) (γ η : ℝ → S3) : ℝ :=
  ∫ p in Ioc 0 a ×ˢ Ioc 0 b, inner ℝ (vel γ p.1) (vel η p.2)

/-- The integral of `P(dx/ds) × dy/dt ⬝ ∇_y ϕ`, with parallel transport. -/
noncomputable def parInt (ϕ : ℝ → ℝ) (a b : ℝ) (γ η : ℝ → S3) : ℝ :=
  ∫ p in Ioc 0 a ×ˢ Ioc 0 b,
    triple (transport (η p.2) (γ p.1) (vel γ p.1)) (vel η p.2)
      (deriv ϕ (dist (γ p.1) (η p.2)) • gradDist (γ p.1) (η p.2))

end S3

namespace H3

/-- The coordinates of a point of the upper half-space in `ℝ³`. -/
def coord (x : H3) : Fin 3 → ℝ := ![x.z.re, x.z.im, x.t]

/-- **The linking number** of two closed curves in `H³`. -/
noncomputable def link (a b : ℝ) (γ η : ℝ → H3) : ℝ := gaussInt a b (fun s => coord (γ s)) fun t => coord (η t)

/-- The velocity in the frame. -/
noncomputable def vel (γ : ℝ → H3) (s : ℝ) : T3 := (γ s).t⁻¹ • deriv (fun r => pos' (γ r)) s

/-- The integral of `P(dx/ds) × dy/dt ⬝ ∇_y ϕ`, with parallel transport. -/
noncomputable def parInt (ϕ : ℝ → ℝ) (a b : ℝ) (γ η : ℝ → H3) : ℝ :=
  ∫ p in Ioc 0 a ×ˢ Ioc 0 b,
    triple (transport (η p.2) (γ p.1) (vel γ p.1)) (vel η p.2)
      (deriv ϕ (dist (γ p.1) (η p.2)) • gradDist (γ p.1) (η p.2))

end H3

namespace DeTurckGluck

/-- **DeTurck–Gluck, Theorem 1**: the linking integrals on `S³`, with left translation and with parallel transport, and on `H³`.
Proved in `DeTurckGluck.linkingIntegrals`. -/
def LinkingIntegrals : Prop :=
  (∀ (a b : ℝ) (γ η : ℝ → S3), S3.ClosedCurve a γ → S3.ClosedCurve b η → (∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) →
    ∀ p : S3, (∀ s ∈ Icc 0 a, γ s ≠ p) → (∀ t ∈ Icc 0 b, η t ≠ p) →
      S3.link p a b γ η = 1 / (4 * π ^ 2) * S3.leftInt (fun α => (π - α) * cot α) a b γ η - 1 / (4 * π ^ 2) * S3.leftDot a b γ η ∧
      S3.link p a b γ η = 1 / (4 * π ^ 2) * S3.parInt (fun α => (π - α) * (sin α)⁻¹) a b γ η) ∧
  ∀ (a b : ℝ) (γ η : ℝ → H3), MathlibExt.GaussLinking.ClosedCurve a (fun s => H3.coord (γ s)) →
    MathlibExt.GaussLinking.ClosedCurve b (fun t => H3.coord (η t)) → (∀ s ∈ Icc 0 a, ∀ t ∈ Icc 0 b, γ s ≠ η t) →
      H3.link a b γ η = 1 / (4 * π) * H3.parInt (fun α => (sinh α)⁻¹) a b γ η

end DeTurckGluck

end QOU.FluidDynamics
