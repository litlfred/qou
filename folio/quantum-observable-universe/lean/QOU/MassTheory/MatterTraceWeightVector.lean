import Mathlib.LinearAlgebra.Trace
import Mathlib.Tactic.LinearCombination

/-!
# The own-sector weight of the matter term comes from the state being a weight vector

The matter term of the two-term Lagrangian is `ψ* ≫ ψ ≫ 𝒟`. The composite `ψ* ≫ ψ` factors
through the unit object, so on a free finite `R`-module `V` it is the basis-free rank-one
endomorphism `φ.smulRight ψ : Module.End R V` (`v ↦ φ v • ψ`, for `ψ : V` and `φ : Module.Dual R V`).
Take the trace to be the quantum trace `τ(X) = tr(K X)` with a Cartan weight `K : Module.End R V`.

* `qtrace_rank_one`: if `K ψ = w • ψ`, then `tr(K · (φ.smulRight ψ) · M) = w · φ (M ψ)`. So the
  sector weight of the matter term is the `K`-eigenvalue of the state `ψ`, and the rest is the
  single pairing `φ (M ψ)`.
* `matrix_element_eq_of_intertwiner`: if a flip `P` sends the proton state to the neutron state
  (`P ψp = ψn`, `φn ∘ₗ P = φp`) and intertwines the two connections (`P * Mp = Mn * P`), the two
  pairings are equal. So a common `c` for both nucleons follows from the flip intertwining the
  two horizontal connections.

Together these reduce the hypotheses `hHorizP`/`hHorizN` of `TwoTermMatterOwnSector.lean` to
two checkable facts: the nucleon state is a `K`-weight vector of weight `q` (proton) or `q⁻¹`
(neutron), and the flip intertwines the two horizontal connections.
-/

namespace QOU.MassTheory.MatterTraceWeightVector

section CommRing

variable {R V : Type*} [CommRing R] [AddCommGroup V] [Module R V]

/-- An up/down flip intertwining the proton and neutron connections (`P * Mp = Mn * P`, the
relation `P A₁ = B₁ P` of `NucleonWeightSpaceTwoTerm` has this shape) makes the two pairings
equal. -/
theorem matrix_element_eq_of_intertwiner (P Mp Mn : Module.End R V)
    (ψp ψn : V) (φp φn : Module.Dual R V)
    (hψ : P ψp = ψn) (hφ : φn.comp P = φp) (hPM : P * Mp = Mn * P) :
    φn (Mn ψn) = φp (Mp ψp) := by
  calc φn (Mn ψn) = φn (Mn (P ψp)) := by rw [← hψ]
    _ = φn ((Mn * P) ψp) := rfl
    _ = φn ((P * Mp) ψp) := by rw [← hPM]
    _ = (φn.comp P) (Mp ψp) := rfl
    _ = φp (Mp ψp) := by rw [hφ]

variable [Module.Free R V] [Module.Finite R V]

/-- The quantum trace of a rank-one matter term is the weight of the state times one pairing. -/
theorem qtrace_rank_one (K M : Module.End R V) (ψ : V) (φ : Module.Dual R V)
    (w : R) (hK : K ψ = w • ψ) :
    LinearMap.trace R V (K * φ.smulRight ψ * M) = w * φ (M ψ) := by
  have h1 : K * φ.smulRight ψ * M = w • (φ.comp M).smulRight ψ := by
    ext v
    change K (φ (M v) • ψ) = w • (φ (M v) • ψ)
    rw [map_smul, hK, smul_comm]
  rw [h1, map_smul, LinearMap.trace_smulRight, smul_eq_mul, LinearMap.comp_apply]

/-- Both together: proton weight `q`, neutron weight `qi`, common pairing. The
neutron's matter trace is `q⁻²` times the proton's, before the horizontal `q⁻¹`. -/
theorem nucleon_matter_qtraces (K P Mp Mn : Module.End R V)
    (ψp ψn : V) (φp φn : Module.Dual R V) (q qi : R)
    (hKp : K ψp = q • ψp) (hKn : K ψn = qi • ψn)
    (hψ : P ψp = ψn) (hφ : φn.comp P = φp) (hPM : P * Mp = Mn * P) :
    LinearMap.trace R V (K * φp.smulRight ψp * Mp) = q * φp (Mp ψp) ∧
    LinearMap.trace R V (K * φn.smulRight ψn * Mn) = qi * φp (Mp ψp) := by
  refine ⟨qtrace_rank_one K Mp ψp φp q hKp, ?_⟩
  rw [qtrace_rank_one K Mn ψn φn qi hKn,
    matrix_element_eq_of_intertwiner P Mp Mn ψp ψn φp φn hψ hφ hPM]

/-- **The bridge's equal-horizontal-trace hypothesis forces the pairing to vanish.**
`CategoricalLagrangianTwoTermBridge` assumes the proton and neutron horizontal matter traces
are equal (`hHoriz`). If the states are `K`-weight vectors of weights `q` and `q⁻¹` (`q : Rˣ`)
and the flip intertwines the connections, the two traces are `q·m` and `q⁻¹·m`. Over an
integral domain, they are equal only if `m = 0` (for `q² ≠ 1`). -/
theorem matrix_element_zero_of_equal_traces [NoZeroDivisors R]
    (K P Mp Mn : Module.End R V)
    (ψp ψn : V) (φp φn : Module.Dual R V) (q : Rˣ)
    (hq2 : (q : R) ^ 2 ≠ 1)
    (hKp : K ψp = (q : R) • ψp) (hKn : K ψn = (↑q⁻¹ : R) • ψn)
    (hψ : P ψp = ψn) (hφ : φn.comp P = φp) (hPM : P * Mp = Mn * P)
    (hHoriz : LinearMap.trace R V (K * φn.smulRight ψn * Mn) =
      LinearMap.trace R V (K * φp.smulRight ψp * Mp)) :
    φp (Mp ψp) = 0 := by
  obtain ⟨hp, hn⟩ :=
    nucleon_matter_qtraces K P Mp Mn ψp ψn φp φn (q : R) (↑q⁻¹ : R) hKp hKn hψ hφ hPM
  rw [hp, hn] at hHoriz
  have h : ((q : R) ^ 2 - 1) * φp (Mp ψp) = 0 := by
    have := congrArg (fun x => (q : R) * x) hHoriz
    try simp only at this
    linear_combination (-1 : R) * this + (φp (Mp ψp)) * q.mul_inv
  rcases mul_eq_zero.mp h with h1 | h1
  · exact absurd (sub_eq_zero.mp h1) hq2
  · exact h1

end CommRing

end QOU.MassTheory.MatterTraceWeightVector
