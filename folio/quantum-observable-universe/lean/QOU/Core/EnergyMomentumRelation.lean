import Mathlib.Algebra.Ring.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Energy–momentum relation on the causal cone, over a commutative ring

Ring-level form of `prop:energy-momentum-relation`. No square root, no division,
no order:

* `energy_momentum_relation`: for `c v γ m` in a commutative ring `R` with
  `γ² (c² − v²) = c²`, the energy `E = γ m c²` and momentum `p = γ m v` satisfy
  `E² − p² c² = (m c²)²`;
* `energy_rest`: at `γ = 1` the energy is the rest energy `m c²`;
* `rest_energy_mul_sq`: when `c (q − 1) = 1` (the causal-cone speed
  `c_q = 1/(q − 1)` of `def:information-speed-of-light`, written without
  division) the rest energy satisfies `(q − 1)² · m c² = m`.

The archimedean form over `ℝ`, with `γ = c_q / √(c_q² − v²)` and `|v| < c_q`, is
`prop:mass-energy`; its mass-shell clause is this identity at that `γ`.

## References
- [leitner2026] `prop:energy-momentum-relation`, `prop:mass-energy`
- [landau1975] §9, the energy–momentum relation `E² − p²c² = m²c⁴`
-/

set_option autoImplicit false

namespace QOU.Core.EnergyMomentumRelation

variable {R : Type*} [CommRing R]

/-- Energy `E = γ m c²` of a worldline with inertia `m`, Lorentz factor `γ` and cone speed `c`. -/
def energy (γ m c : R) : R :=
  γ * m * c ^ 2

/-- Momentum `p = γ m v` of a worldline with inertia `m`, Lorentz factor `γ` and velocity `v`. -/
def momentum (γ m v : R) : R :=
  γ * m * v

/-- **Energy–momentum relation.** If `γ² (c² − v²) = c²` then `E² − p² c² = (m c²)²`. -/
theorem energy_momentum_relation (c v γ m : R) (hγ : γ ^ 2 * (c ^ 2 - v ^ 2) = c ^ 2) :
    energy γ m c ^ 2 - momentum γ m v ^ 2 * c ^ 2 = (m * c ^ 2) ^ 2 := by
  unfold energy momentum
  linear_combination (m ^ 2 * c ^ 2) * hγ

/-- **Rest energy.** At `γ = 1` the energy is `m c²`. -/
theorem energy_rest (m c : R) : energy 1 m c = m * c ^ 2 := by
  unfold energy
  ring

/-- `γ = 1` solves the cone condition at `v = 0`, so the hypothesis of
`energy_momentum_relation` is satisfiable in every commutative ring. -/
theorem lorentz_condition_rest (c : R) : (1 : R) ^ 2 * (c ^ 2 - 0 ^ 2) = c ^ 2 := by
  ring

/-- **Rest energy in the aether deformation parameter.** If `c (q − 1) = 1` then `(q − 1)² · m c² = m`. -/
theorem rest_energy_mul_sq (q c m : R) (hc : c * (q - 1) = 1) :
    (q - 1) ^ 2 * (m * c ^ 2) = m := by
  linear_combination (m * (c * (q - 1) + 1)) * hc

/-- **`prop:energy-momentum-relation`.** On the causal cone `c (q − 1) = 1`, for `γ² (c² − v²) = c²`:
`E² − p² c² = (m c²)²`, the rest energy is `E|_{γ=1} = m c²`, and `(q − 1)² · m c² = m`. -/
theorem causal_cone_energy_momentum (q c v γ m : R) (hc : c * (q - 1) = 1)
    (hγ : γ ^ 2 * (c ^ 2 - v ^ 2) = c ^ 2) :
    energy γ m c ^ 2 - momentum γ m v ^ 2 * c ^ 2 = (m * c ^ 2) ^ 2 ∧
      energy 1 m c = m * c ^ 2 ∧
      (q - 1) ^ 2 * (m * c ^ 2) = m :=
  ⟨energy_momentum_relation c v γ m hγ, energy_rest m c, rest_energy_mul_sq q c m hc⟩

end QOU.Core.EnergyMomentumRelation
