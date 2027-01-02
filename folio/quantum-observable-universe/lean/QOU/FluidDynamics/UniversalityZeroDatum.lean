import Mathlib.Algebra.Group.Prod
import Mathlib.Algebra.Group.Hom.Instances
import Mathlib.Algebra.Order.Ring.Defs

/-!
# The zero datum refutes data-independence of the critical exponent as stated

Bean `qou-wcxu` (conj:universality); milestone b9cj, lot `qou-f7lt`.

`conj:universality` says the exponent `α > 0` of a power-law divergence
`Ω_max(q) ~ (q - 1)^{-α}` of the enstrophy supremum does not depend on the
initial datum. The zero datum is a counterexample to the statement as written:

* `zero_state_is_stationary`: for a vector field of the q-Navier--Stokes
  (Madelung) shape — continuity `-B ρ v` additive in `v`, advection `-A v v`
  biadditive, pressure and quantum-potential force `-Q ρ`, viscous term
  `N (Δ v)` — the constant state `(ρ₀, 0)` is a stationary solution whenever
  the force vanishes at the constant density, `Q ρ₀ = 0`. (For the Madelung
  fluid, `Q` is the gradient of the pressure and of the quantum potential,
  both constant at constant density.)
* `zero_datum_enstrophy_bounded`: along that solution an enstrophy that
  vanishes at `v = 0` is `0` at every time and for every parameter value, so
  the supremum is bounded (by `0`) near `q = 1` and cannot diverge.

So no exponent `α > 0` is attached to the zero datum, and "α does not depend
on `v₀`" fails as stated. The strongest statement left open is universality
restricted to data whose enstrophy supremum diverges as `q → 1⁺`.

Ring-first: additive groups for the states, an ordered semiring only for the
enstrophy values; no analysis.
-/

namespace QOU.FluidDynamics.UniversalityZeroDatum

section Stationary

variable {P V G : Type*} [AddCommGroup P] [AddCommGroup V]

/-- The q-Navier--Stokes vector field in Madelung shape. -/
def qnsField (B : P → V →+ P) (A : V →+ V →+ V) (Q : P → V) (N Δ : V →+ V) :
    P × V → P × V :=
  fun m => (-(B m.1 m.2), -(A m.2 m.2) - Q m.1 + N (Δ m.2))

/-- The constant zero-velocity state is stationary when the force vanishes at
the constant density. -/
theorem qnsField_zero_velocity (B : P → V →+ P) (A : V →+ V →+ V) (Q : P → V)
    (N Δ : V →+ V) (ρ₀ : P) (hQ : Q ρ₀ = 0) :
    qnsField B A Q N Δ (ρ₀, 0) = 0 := by
  simp [qnsField, hQ]

/-- For any time derivative `D` that kills constant trajectories, the constant
state `(ρ₀, 0)` solves `D x = F x` for the q-Navier--Stokes field `F`. -/
theorem zero_state_is_stationary (B : P → V →+ P) (A : V →+ V →+ V) (Q : P → V)
    (N Δ : V →+ V) (ρ₀ : P) (hQ : Q ρ₀ = 0)
    (D : (G → P × V) → G → P × V) (hD : ∀ c : P × V, ∀ t, D (fun _ => c) t = 0) :
    ∀ t, D (fun _ => ((ρ₀, 0) : P × V)) t = qnsField B A Q N Δ (ρ₀, 0) := by
  intro t
  rw [hD, qnsField_zero_velocity B A Q N Δ ρ₀ hQ]

end Stationary

section Enstrophy

variable {V K T Q' : Type*} [Zero V] [Semiring K] [PartialOrder K]

/-- Along the zero-velocity solution the enstrophy is `0` at every time `t`
and every parameter value `q`, so every value is bounded above by `0`: the
supremum over time cannot diverge as `q → 1⁺`. -/
theorem zero_datum_enstrophy_bounded (Ω : Q' → V → K) (hΩ : ∀ q, Ω q 0 = 0)
    (v : Q' → T → V) (hv : ∀ q t, v q t = 0) :
    ∀ q t, Ω q (v q t) ≤ 0 := by
  intro q t
  rw [hv, hΩ]

/-- Hence the zero datum admits no divergence: there is no parameter value at
which the enstrophy exceeds `0`. -/
theorem zero_datum_not_divergent (Ω : Q' → V → K) (hΩ : ∀ q, Ω q 0 = 0)
    (v : Q' → T → V) (hv : ∀ q t, v q t = 0) :
    ¬ ∃ q t, 0 < Ω q (v q t) := by
  rintro ⟨q, t, h⟩
  rw [hv, hΩ] at h
  exact lt_irrefl _ h

end Enstrophy

end QOU.FluidDynamics.UniversalityZeroDatum
