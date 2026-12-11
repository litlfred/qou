import Mathlib.Tactic

/-!
# QOU.Observations.RydbergPressureGreen — the degrees of the Rydberg balance from one Laplacian

Owner card 2026-12-11 (*"Yes: named hypothesis + Lean"*). The scale balance
`prop:rydberg-scale-balance` takes two degrees as inputs: `−2` for the kinetic term and `−1` for
the Coulomb term. `RydbergScaleDegrees` shows that only their ratio matters and that Pauli's
reciprocal law forces the ratio `2`. This file reads both degrees off one graph Laplacian.

1. *Pressure is degree `−2`* (`laplacian_smul`, `pressure_cleared_smul`): the discrete quantum
   pressure `Q_A(a) = −(Δa)_A / a_A` of `prop:discrete-quantum-pressure` is linear in the edge
   weights, so on a lattice of spacing `h` with weights `κ = h⁻²` it carries the factor `h⁻²`.
2. *Coulomb is degree `2 − d`* (`greenPotential_scale`): if the Coulomb potential is the Green
   function of the same Laplacian, with weights `h⁻²` and a unit charge spread over `h^d` sites,
   it carries the factor `h² · h⁻ᵈ`; rescaling `h ↦ μ h` divides it by `μ^(d−2)`.
3. *The named hypothesis* `PressureGreenCoulomb`: the kinetic term is the pressure (degree `2`)
   and the potential is its Green function in dimension `d` (degree `d − 2`).
4. *Ratio two iff three dimensions* (`doubled_degree_iff_dim_three`): under the hypothesis the
   kinetic degree is twice the potential degree exactly when `d = 3`, which is `dim su(2)`, the
   dimension of the group manifold `S³` that carries the self-square `End(V_j)`.

The lattice asymptotics of the Green function (decay `n^(2−d)`, Watson, Joyce) are cited, not
proved here. No measured value enters.
-/

namespace QOU.Observations.RydbergPressureGreen

section Pressure

variable {K V : Type*} [CommRing K] [Fintype V]

/-- The graph Laplacian `(Δ a)_A = ∑_B κ_{AB} (a_B − a_A)`. -/
def laplacian (κ : V → V → K) (a : V → K) (A : V) : K :=
  ∑ B, κ A B * (a B - a A)

/-- The Laplacian is linear in the edge weights. -/
theorem laplacian_smul (c : K) (κ : V → V → K) (a : V → K) (A : V) :
    laplacian (fun X Y => c * κ X Y) a A = c * laplacian κ a A := by
  simp only [laplacian, Finset.mul_sum]
  refine Finset.sum_congr rfl fun B _ => ?_
  ring

/-- **Pressure is degree `−2`.** Cleared of the amplitude, `a_A · Q_A = −(Δa)_A`; with weights
`h⁻² · κ` (`hi` plays `h⁻¹`) the cleared pressure is `hi²` times the one for `κ`. -/
theorem pressure_cleared_smul (hi : K) (κ : V → V → K) (a : V → K) (A : V) :
    -laplacian (fun X Y => hi ^ 2 * κ X Y) a A = hi ^ 2 * (-laplacian κ a A) := by
  rw [laplacian_smul]
  ring

end Pressure

section Green

variable {K : Type*} [CommRing K]

/-- The Coulomb potential read as the Green function of the pressure Laplacian: weights `h⁻²`
give the factor `h²` (`BraidDispersion.greenFunction_uniform_weight`), and a unit charge over
`h^d` sites the factor `h⁻ᵈ`. `G` is the dimensionless lattice Green value at the given
separation in lattice steps. -/
def greenPotential (d : ℕ) (h hi G : K) : K := h ^ 2 * hi ^ d * G

/-- **Coulomb is degree `2 − d`.** Rescaling the spacing `h ↦ μ h` (so `h⁻¹ ↦ μ⁻¹ h⁻¹`, `mi`
plays `μ⁻¹`) at fixed separation in steps multiplies the potential by `mi^(d−2)`. -/
theorem greenPotential_scale (d : ℕ) (hd : 2 ≤ d) (h hi G μ mi : K) (hμ : μ * mi = 1) :
    greenPotential d (μ * h) (mi * hi) G = mi ^ (d - 2) * greenPotential d h hi G := by
  obtain ⟨e, rfl⟩ : ∃ e, d = e + 2 := ⟨d - 2, by omega⟩
  simp only [greenPotential, Nat.add_sub_cancel]
  have : (μ * h) ^ 2 * (mi * hi) ^ (e + 2) = (μ * mi) ^ 2 * mi ^ e * (h ^ 2 * hi ^ (e + 2)) := by
    ring
  rw [this, hμ]
  ring

end Green

/-- **Named hypothesis** (owner card 2026-12-11): the degree `−2` term of the Rydberg balance is
the aether quantum pressure, and the degree `−b` term is the Green function of the same
Laplacian in lattice dimension `dim`. So the kinetic degree is `2` and the potential degree is
`dim − 2`. Carried as data; no instance is asserted. -/
structure PressureGreenCoulomb where
  /-- lattice dimension of the aether at the scale of the orbit -/
  dim : ℕ
  /-- degree of the kinetic (pressure) term -/
  kineticDeg : ℕ
  /-- degree of the Coulomb (Green) term -/
  potentialDeg : ℕ
  two_le_dim : 2 ≤ dim
  kinetic_eq : kineticDeg = 2
  potential_eq : potentialDeg + 2 = dim

/-- **Ratio two iff three dimensions.** Under the named hypothesis the kinetic degree is twice
the potential degree, the ratio that Pauli's reciprocal law forces
(`RydbergScaleDegrees.reciprocal_forces_doubled_degree`), exactly when the dimension is `3`. -/
theorem doubled_degree_iff_dim_three (H : PressureGreenCoulomb) :
    H.kineticDeg = 2 * H.potentialDeg ↔ H.dim = 3 := by
  have h1 := H.kinetic_eq
  have h2 := H.potential_eq
  omega

/-- In dimension `3` the hypothesis gives the degrees `(2, 1)` of `rydberg_scale_balance`. -/
theorem degrees_of_dim_three (H : PressureGreenCoulomb) (h3 : H.dim = 3) :
    H.kineticDeg = 2 ∧ H.potentialDeg = 1 := by
  have h1 := H.kinetic_eq
  have h2 := H.potential_eq
  omega

end QOU.Observations.RydbergPressureGreen
