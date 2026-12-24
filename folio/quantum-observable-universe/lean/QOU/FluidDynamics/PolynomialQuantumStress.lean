import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Two-vertex edge Madelung decomposition (root-free)

Stage-`T2` companion to
`QOU.Spacetime.OpenInterfaceClosures.polynomial_quantum_stress_separation`
(the continuum identity `ρ T̃ + J̃² = (Dρ)² - ρ D²ρ`). Here the derivative is
replaced by a single lattice edge `(i, j)` carrying amplitudes `ψᵢ, ψⱼ` and
conjugates `ψ̄ᵢ, ψ̄ⱼ`, all in an arbitrary commutative ring `R`: no square roots,
no divisions, no units, no ordering.

With densities `ρ = ψ̄ψ`, the edge kinetic form
`Ẽ = (ψ̄ᵢ - ψ̄ⱼ)(ψᵢ - ψⱼ)` and the edge current `J̃ = ψ̄ᵢψⱼ - ψ̄ⱼψᵢ` satisfy

  `Ẽ (2(ρᵢ + ρⱼ) - Ẽ) + J̃² = (ρⱼ - ρᵢ)²`,

the discrete analogue of the Madelung split: the edge density jump squared
separates into a kinetic part and a current part. Proof: expand; the cross
terms collapse to `S² - 4 ψ̄ᵢψⱼψ̄ⱼψᵢ` with `S = ρᵢ + ρⱼ`, which is `(ρⱼ - ρᵢ)²`.

The uniaxial `diag(1,1,q²)` drift cancellation is already
`QOU.Spacetime.OpenInterfaceClosures.td_unimodular_cometric_cancels_linear_drift`.
The `O(a²)` mesh limit and the `q²`-vs-`ν_q` reconciliation are not addressed
here (bean `qou-qs4d`).
-/

namespace QOU.FluidDynamics.PolynomialQuantumStress

variable {R : Type*} [CommRing R]

/-- Edge kinetic form `Ẽ = (ψ̄ᵢ - ψ̄ⱼ)(ψᵢ - ψⱼ)`. -/
def edgeKinetic (ψi ψj ψbi ψbj : R) : R := (ψbi - ψbj) * (ψi - ψj)

/-- Edge current `J̃ = ψ̄ᵢψⱼ - ψ̄ⱼψᵢ`. -/
def edgeCurrent (ψi ψj ψbi ψbj : R) : R := ψbi * ψj - ψbj * ψi

/-- Two-vertex edge Madelung identity:
`Ẽ (2(ρᵢ + ρⱼ) - Ẽ) + J̃² = (ρⱼ - ρᵢ)²` with `ρ = ψ̄ψ`. -/
theorem edge_madelung (ψi ψj ψbi ψbj : R) :
    edgeKinetic ψi ψj ψbi ψbj *
        (2 * (ψbi * ψi + ψbj * ψj) - edgeKinetic ψi ψj ψbi ψbj) +
      edgeCurrent ψi ψj ψbi ψbj ^ 2 =
      (ψbj * ψj - ψbi * ψi) ^ 2 := by
  unfold edgeKinetic edgeCurrent
  ring

/-- The edge kinetic form vanishes on a constant amplitude, and then the
identity reduces to `J̃² = (ρⱼ - ρᵢ)²` with both sides zero. -/
theorem edge_madelung_constant (ψ ψb : R) :
    edgeKinetic ψ ψ ψb ψb = 0 ∧ edgeCurrent ψ ψ ψb ψb = 0 := by
  unfold edgeKinetic edgeCurrent
  constructor <;> ring

/-- The identity is not a tautology: with `R = ℤ`, `ψᵢ = ψ̄ᵢ = 1`, `ψⱼ = ψ̄ⱼ = 0`,
both sides equal `1`, while the current alone is `0`. -/
example : edgeCurrent (1 : ℤ) 0 1 0 = 0 ∧ edgeKinetic (1 : ℤ) 0 1 0 = 1 := by
  unfold edgeKinetic edgeCurrent
  norm_num

end QOU.FluidDynamics.PolynomialQuantumStress
