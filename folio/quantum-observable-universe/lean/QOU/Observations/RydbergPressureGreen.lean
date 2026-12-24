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

5. *Why the Green function* (`complete_square`): if a source `J` couples linearly to a field
   `φ` whose energy is `φᵀLφ` (the total quantum pressure, by part (c) of
   `prop:discrete-quantum-pressure`), then the energy is `(φ − GJ)ᵀL(φ − GJ) − JᵀGJ` with
   `G` the inverse kernel: the stationary field is `GJ` and the pair energy is the Green function. So the
   hypothesis reduces to: charge couples linearly to a field whose energy is its total pressure.
6. *The tetrahedral lattice is isotropic in three dimensions* (`fcc_first_moment`,
   `fcc_second_moment`): the twelve nearest-neighbour vectors of the FCC lattice (the roots of
   `A₃`, the edges of the tetrahedral–octahedral honeycomb) have first moment `0` and second
   moment `8 I₃`, so its Laplacian is `4Δ` at long wavelength.

The lattice asymptotics of the Green function (decay `n^(2−d)`) are proved in
`QOU/Transcendental/MathlibExt/LatticeGreen/Decay`. Why the aether is the `A₃` lattice is not
derived. No measured value enters.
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

/-- **Named hypothesis** (owner cards 2026-12-11): the degree `−2` term of the Rydberg balance is
the aether quantum pressure, and charge couples linearly to a field whose energy is its total
quantum pressure, so (by `complete_square`) the degree `−b` term is the Green function of the
same Laplacian in lattice dimension `dim`. So the kinetic degree is `2` and the potential degree is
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

section Derivation

open Finset

variable {K : Type*} [CommRing K] {n : Type*} [Fintype n] [DecidableEq n]

/-- Apply the kernel `L` to `φ`. -/
def apply (L : n → n → K) (φ : n → K) (i : n) : K := ∑ j, L i j * φ j
/-- The pairing `∑ u_i v_i`. -/
def pair (u v : n → K) : K := ∑ i, u i * v i

/-- **Completing the square.** For a symmetric kernel `L` with right inverse `G`
(`∑_j L_ij G_jk = δ_ik`), the energy `⟨φ, Lφ⟩ − 2⟨J, φ⟩` of a field `φ` with a linearly coupled
source `J` is `⟨φ − GJ, L(φ − GJ)⟩ − ⟨J, GJ⟩` (cleared of the factor `½`). The stationary field is
`GJ`, and the interaction energy is `−⟨J, GJ⟩`: the pair energy between two sources is the Green
function of `L`. Stated with finite sums over a commutative ring (no matrices). -/
theorem complete_square (L G : n → n → K) (hL : ∀ i j, L i j = L j i)
    (hLG : ∀ i k, ∑ j, L i j * G j k = if i = k then 1 else 0) (φ J : n → K) :
    pair φ (apply L φ) - 2 * pair J φ
      = pair (φ - apply G J) (apply L (φ - apply G J)) - pair J (apply G J) := by
  set u := apply G J with hu
  have hLu : apply L u = J := by
    funext i
    simp only [hu, apply, mul_sum]
    rw [sum_comm]
    simp_rw [← mul_assoc, ← sum_mul, hLG, ite_mul, one_mul, zero_mul, sum_ite_eq, mem_univ, if_true]
  have hlin : apply L (φ - u) = apply L φ - J := by
    funext i; rw [← hLu]; simp only [apply, Pi.sub_apply, mul_sub, sum_sub_distrib]
  have hsym : pair u (apply L φ) = pair J φ := by
    rw [← hLu]; simp only [pair, apply, mul_sum, sum_mul]
    rw [sum_comm]
    refine sum_congr rfl fun i _ => sum_congr rfl fun j _ => ?_
    rw [hL]; ring
  have hcomm : ∀ v w : n → K, pair v w = pair w v := by
    intro v w; simp only [pair]; exact sum_congr rfl fun _ _ => mul_comm _ _
  have hsubl : ∀ a b c : n → K, pair (a - b) c = pair a c - pair b c := by
    intro a b c; simp only [pair, Pi.sub_apply, sub_mul, sum_sub_distrib]
  have hsubr : ∀ a b c : n → K, pair a (b - c) = pair a b - pair a c := by
    intro a b c; simp only [pair, Pi.sub_apply, mul_sub, sum_sub_distrib]
  rw [hlin, hsubl, hsubr, hsubr, hsym, hcomm φ J, hcomm u J]
  ring

end Derivation

section Tetrahedral

/-- The twelve nearest-neighbour vectors of the FCC lattice: the roots of `A₃`, the edges of the
tetrahedral–octahedral honeycomb. -/
def fccNbrs : List (Fin 3 → ℤ) :=
  [![1, 1, 0], ![1, -1, 0], ![-1, 1, 0], ![-1, -1, 0],
   ![1, 0, 1], ![1, 0, -1], ![-1, 0, 1], ![-1, 0, -1],
   ![0, 1, 1], ![0, 1, -1], ![0, -1, 1], ![0, -1, -1]]

/-- The FCC neighbour vectors have no drift. -/
theorem fcc_first_moment (i : Fin 3) : (fccNbrs.map fun e => e i).sum = 0 := by
  fin_cases i <;> decide

/-- **Isotropy in three dimensions.** The second moment of the FCC neighbour vectors is `8 I₃`,
so the twelve-neighbour Laplacian is `4Δ` at long wavelength. -/
theorem fcc_second_moment (i j : Fin 3) :
    (fccNbrs.map fun e => e i * e j).sum = if i = j then 8 else 0 := by
  fin_cases i <;> fin_cases j <;> decide

end Tetrahedral

end QOU.Observations.RydbergPressureGreen
