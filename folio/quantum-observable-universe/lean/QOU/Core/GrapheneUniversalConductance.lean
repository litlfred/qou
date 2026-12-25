/-
Copyright (c) 2026 litlfred. All rights reserved.
Released under Apache 2.0 license.
-/
import Mathlib.Algebra.Ring.GeomSum
import Mathlib.Algebra.GroupWithZero.Basic
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Graphene's universal conductance `e²/(4ħ)`: the ring-level part of the Kubo step (`qou-zf1g`, G2)

Route: `docs/audits/2026-12-25-graphene-kubo-route-zf1g.md` (fixed before this file). Interband absorption on each
Dirac cone of the honeycomb lattice, by the Fermi golden rule. This file proves every step that is exact over a
commutative ring, and states the two archimedean steps as explicit hypotheses:

1. `bloch_dirac_linear`: at the Dirac point the honeycomb Bloch entry is **exactly** linear in the displacements,
   `1 + w u₁ + w² u₂ = w (u₁ - 1) + w² (u₂ - 1)` when `1 + w + w² = 0`. (Archimedean step A, not used here:
   `u = e^{iδ} ≈ 1 + iδ`, the cone as the first jet of the band.)
2. `interband_matrix_element`: for `H = a σₓ + b σ_y` with `r² = a² + b²`, the cleared squared current matrix element
   between the bands is `r² - (a² - b²) = 2 b²` (that is, `sin² θ`).
3. `angle_average_half`: the average of `sin² θ = (2 - z² - z⁻²)/4` over the `N`-th roots of unity is exactly `1/2`:
   `∑_{j<N} (2 - ζ^{2j} - ζ^{-2j}) = 2N` whenever `ζᴺ = 1` and `ζ² ≠ 1`, over a domain. No limit is needed.
4. `rate_cleared`: from the golden-rule rate with the cone integral cleared (archimedean step B, the hypothesis
   `hΓ`), `32 ħ² ω Γ = e² E₀²`: the angular `π`, the Fermi velocity `v` and (in step 5) the frequency cancel.
5. `conductance_per_cone`, `conductance_four_cones`: `16 ħ σ₁ = e²` per cone, and `4 ħ σ = e²` for four cones
   (2 spins × valleys K, K').

The absorbance `πα` then follows from `σ/(ε₀ c) = e²/(4ħ ε₀ c)`, the `π` entering only through
`α = e²/(4π ε₀ ħ c)`; that unit conversion is not formalised here. No measured value enters this file.

Inputs, taken and not derived: the golden-rule / Kubo formula (encoded in `hΓ`, `hσ`), minimal coupling, and the
flavour factor 4 = 2 spins × 2 valleys (spin is an input; the valleys are the two zeros of
`QOU.Core.HoneycombGaplessAlgebra`).
-/

namespace QOU.Core.GrapheneUniversalConductance

section Ring
variable {R : Type*} [CommRing R]

/-- Step 1: at the Dirac point the Bloch entry is exactly linear in the displacements `uᵢ - 1`. -/
theorem bloch_dirac_linear {w : R} (h : 1 + w + w ^ 2 = 0) (u₁ u₂ : R) :
    1 + w * u₁ + w ^ 2 * u₂ = w * (u₁ - 1) + w ^ 2 * (u₂ - 1) := by
  linear_combination h

/-- Step 2: the cleared interband matrix element of `σₓ` for `H = a σₓ + b σ_y`, `r² = a² + b²`. -/
theorem interband_matrix_element {a b r : R} (hr : r ^ 2 = a ^ 2 + b ^ 2) :
    r ^ 2 - (a ^ 2 - b ^ 2) = 2 * b ^ 2 := by
  linear_combination hr

/-- Step 4: the golden-rule rate on one cone, cleared. `hΓ` is the cone integral (archimedean step B):
`Γ = (2p/ħ) (e v E₀ / (2ω))² (2p)⁻² · p · ω/(4ħv²)`, with `p` standing for `π`. -/
theorem rate_cleared [IsDomain R] {Γ ħ ω p v e E₀ : R}
    (h2 : (2 : R) ≠ 0) (hp : p ≠ 0) (hv : v ≠ 0) (hω : ω ≠ 0)
    (hΓ : Γ * (ħ * (2 * ω) ^ 2 * (2 * p) ^ 2 * (4 * ħ * v ^ 2)) = 2 * p * (e * v * E₀) ^ 2 * p * ω) :
    32 * ħ ^ 2 * ω * Γ = e ^ 2 * E₀ ^ 2 := by
  have hc : (2 * p ^ 2 * v ^ 2 * ω) ≠ 0 := by
    apply mul_ne_zero (mul_ne_zero (mul_ne_zero h2 (pow_ne_zero _ hp)) (pow_ne_zero _ hv)) hω
  apply mul_left_cancel₀ hc
  linear_combination hΓ

/-- Step 5: per-cone conductance `16 ħ σ₁ = e²`, from `σ₁ E₀² = 2 ħ ω Γ` (absorbed power over field). -/
theorem conductance_per_cone [IsDomain R] {Γ ħ ω p v e E₀ σ₁ : R}
    (h2 : (2 : R) ≠ 0) (hp : p ≠ 0) (hv : v ≠ 0) (hω : ω ≠ 0) (hE : E₀ ≠ 0)
    (hΓ : Γ * (ħ * (2 * ω) ^ 2 * (2 * p) ^ 2 * (4 * ħ * v ^ 2)) = 2 * p * (e * v * E₀) ^ 2 * p * ω)
    (hσ : σ₁ * E₀ ^ 2 = 2 * ħ * ω * Γ) :
    16 * ħ * σ₁ = e ^ 2 := by
  have hr := rate_cleared h2 hp hv hω hΓ
  apply mul_right_cancel₀ (pow_ne_zero 2 hE)
  linear_combination 16 * ħ * hσ + hr

/-- Four cones (two spins, valleys K and K'): `4 ħ σ = e²`, i.e. `σ = e²/(4ħ)`. -/
theorem conductance_four_cones [IsDomain R] {Γ ħ ω p v e E₀ σ₁ : R}
    (h2 : (2 : R) ≠ 0) (hp : p ≠ 0) (hv : v ≠ 0) (hω : ω ≠ 0) (hE : E₀ ≠ 0)
    (hΓ : Γ * (ħ * (2 * ω) ^ 2 * (2 * p) ^ 2 * (4 * ħ * v ^ 2)) = 2 * p * (e * v * E₀) ^ 2 * p * ω)
    (hσ : σ₁ * E₀ ^ 2 = 2 * ħ * ω * Γ) :
    4 * ħ * (4 * σ₁) = e ^ 2 := by
  linear_combination conductance_per_cone h2 hp hv hω hE hΓ hσ

end Ring

section Domain
variable {R : Type*} [CommRing R] [IsDomain R]

/-- A root of unity other than `1` has vanishing power sum over a full period. -/
theorem geom_sum_root_of_unity_eq_zero {x : R} {N : ℕ} (hN : x ^ N = 1) (hx : x ≠ 1) :
    ∑ j ∈ Finset.range N, x ^ j = 0 := by
  have h := mul_geom_sum x N
  rw [hN, sub_self] at h
  exact (mul_eq_zero.mp h).resolve_left (sub_ne_zero.mpr hx)

/-- Step 3: the `N`-point average of `4 sin² θ = 2 - z² - z⁻²` over the powers of a unit `ζ` with `ζᴺ = 1`,
`ζ² ≠ 1`, is exactly `2`: the sum is `2N`. -/
theorem angle_average_half (ζ : Rˣ) {N : ℕ} (hN : (ζ : R) ^ N = 1) (h2 : (ζ : R) ^ 2 ≠ 1) :
    ∑ j ∈ Finset.range N, ((2 : R) - ((ζ : R) ^ 2) ^ j - (((ζ⁻¹ : Rˣ) : R) ^ 2) ^ j) = 2 * (N : R) := by
  have hu : ((ζ⁻¹ : Rˣ) : R) * (ζ : R) = 1 := by
    rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
  have hNu : ((ζ⁻¹ : Rˣ) : R) ^ N = 1 := by
    have h' := congrArg (· ^ N) hu
    simp only [mul_pow, hN, mul_one, one_pow] at h'
    exact h'
  have hNi : (((ζ⁻¹ : Rˣ) : R) ^ 2) ^ N = 1 := by
    rw [← pow_mul, mul_comm, pow_mul, hNu, one_pow]
  have h2i : ((ζ⁻¹ : Rˣ) : R) ^ 2 ≠ 1 := by
    intro h
    apply h2
    calc (ζ : R) ^ 2 = (ζ : R) ^ 2 * ((ζ⁻¹ : Rˣ) : R) ^ 2 := by rw [h, mul_one]
      _ = (((ζ⁻¹ : Rˣ) : R) * (ζ : R)) ^ 2 := by ring
      _ = 1 := by rw [hu, one_pow]
  have hNz : ((ζ : R) ^ 2) ^ N = 1 := by rw [← pow_mul, mul_comm, pow_mul, hN, one_pow]
  rw [Finset.sum_sub_distrib, Finset.sum_sub_distrib, geom_sum_root_of_unity_eq_zero hNz h2,
    geom_sum_root_of_unity_eq_zero hNi h2i]
  simp [mul_comm]

end Domain

end QOU.Core.GrapheneUniversalConductance
