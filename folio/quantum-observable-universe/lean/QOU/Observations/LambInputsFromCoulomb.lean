import QOU.Observations.CoulombContact
import QOU.Observations.LambPrefactorFromLadder

/-!
# QOU.Observations.LambInputsFromCoulomb — three premises of the Lamb prefactor, proved

`LambPrefactorFromLadder` lists as hypotheses the Hellmann–Feynman relation in the orbital number,
the cusp identity for the density at the origin, and the dipole sum rule. Here each is derived for
the bound states of the radial Coulomb equation, and the prefactor is assembled from them.

Notation: `μ` the mass, `za` the coupling, `b = μ za`, `p (n_r + ν) = b`, and a normalised state,
`⟨1⟩ = J (X² P²) = 1`. `X = ⟨1/r²⟩ = J (P²)`; `ϖ` stands for `π`, with `4 ϖ ρ = P(0)²` the
definition of the density `ρ = |ψ(0)|²` of an S state.

Not derived here: completeness of the eigenstates in the dipole sum rule (see `CoulombContact`), the
two-polarisation photon, the Bethe logarithm and the constants of the log bracket.
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Observations.LambInputsFromCoulomb

open Polynomial QOU.Observations.CoulombRadialLadder QOU.Observations.LambPrefactorFromLadder

variable {R : Type*} [CommRing R]

/-- The premise `hHF` of `invRSq_of_hellmannFeynman`, proved: `ν = ℓ + 1`, `N = n_r + ℓ + 1`,
`2κ = μ za²`. -/
theorem hellmannFeynman {μ za κ p l : R} (n : ℕ) (hκ : 2 * κ = μ * za ^ 2)
    (hb : p * (n + (l + 1)) = μ * za) (hp : 2 * p ∈ nonZeroDivisors R) {J : R[X] →ₗ[R] R}
    (hJ : IsRadialIntegral (2 * (l + 1) - 2) (2 * p) J)
    (h1 : J (X ^ 2 * lag (l + 1) p n ^ 2) = 1) :
    (2 * l + 1) * J (lag (l + 1) p n ^ 2) * (n + (l + 1)) ^ 3 = 2 * μ * (2 * κ) := by
  have h := inverse_square_value n hp hJ
  rw [h1] at h
  linear_combination (n + (l + 1)) ^ 2 * h + 2 * (p * (n + (l + 1)) + μ * za) * hb - 2 * μ * hκ

/-- `⟨1/r²⟩ · (2ℓ + 1) N³ = 4μκ`, with no hypothesis beyond the radial equation. -/
theorem invRSq {μ za κ p l : R} (n : ℕ) (hκ : 2 * κ = μ * za ^ 2)
    (hb : p * (n + (l + 1)) = μ * za) (hp : 2 * p ∈ nonZeroDivisors R) {J : R[X] →ₗ[R] R}
    (hJ : IsRadialIntegral (2 * (l + 1) - 2) (2 * p) J)
    (h1 : J (X ^ 2 * lag (l + 1) p n ^ 2) = 1) :
    J (lag (l + 1) p n ^ 2) * ((2 * l + 1) * (n + (l + 1)) ^ 3) = 4 * μ * κ :=
  invRSq_of_hellmannFeynman μ κ _ _ l (hellmannFeynman n hκ hb hp hJ h1)

/-- The premise `hcusp` of `contactDensity_of_ladder`, proved up to the factor `2` that clears
`4ϖ ρ = P(0)²`. -/
theorem cusp {μ za p ϖ ρ : R} {P : R[X]} (h : RadialCoulomb 1 p (μ * za) P)
    (hρ : 4 * ϖ * ρ = P.coeff 0 ^ 2) {J : R[X] →ₗ[R] R} (hJ : IsBoundaryIntegral (2 * p) J) :
    2 * (2 * ϖ * ρ) = 2 * (μ * za * J (P ^ 2)) := by
  linear_combination hρ + contact h hJ

/-- **The contact density**, `4 ϖ N³ ρ = 4 (μ za)³` with `N = n + 1`: `ρ = (μ za)³ / (π N³)`. -/
theorem contactDensity {μ za p ϖ ρ : R} (n : ℕ) (hb : p * (n + 1) = μ * za)
    (hp : 2 * p ∈ nonZeroDivisors R) (hρ : 4 * ϖ * ρ = (lag 1 p n).coeff 0 ^ 2)
    {J : R[X] →ₗ[R] R} (hJ : IsBoundaryIntegral (2 * p) J)
    (h1 : J (X ^ 2 * lag 1 p n ^ 2) = 1) :
    4 * (ϖ * (n + 1) ^ 3 * ρ) = 4 * (μ ^ 3 * za ^ 3) := by
  have h := contact_value n hp hJ
  rw [h1] at h
  linear_combination (n + 1) ^ 3 * (hρ + h)
    + 4 * ((p * (n + 1)) ^ 2 + p * (n + 1) * (μ * za) + (μ * za) ^ 2) * hb

/-- **The dipole relation**: with `D = ⟨∇ψ, (H − E)∇ψ⟩`, `2μ D` the radial average of
`dipole_sum`, one has `4μ D = 4μ · 2ϖ za ρ`, that is `D = 2π Zα ρ`. -/
theorem dipole {μ za p ϖ ρ D : R} (P : R[X]) (hρ : 4 * ϖ * ρ = P.coeff 0 ^ 2)
    {J : R[X] →ₗ[R] R} (hJ : IsBoundaryIntegral (2 * p) J)
    (hD : 2 * μ * D = J ((derivative P - C p * P) * (-(2 * C (μ * za)) * P))) :
    4 * μ * D = 4 * μ * (2 * ϖ * za * ρ) := by
  linear_combination 2 * hD + dipole_sum (b := μ * za) P hJ - 2 * μ * za * hρ

/-- **The Bethe prefactor from the radial equation**: `(2α · D) · (ϖ N³) = 4α za⁴ μ³ ϖ`, cleared by
`4μ`. The premise that remains is that `D` is the dipole sum over states. -/
theorem prefactor {α μ za p ϖ ρ D : R} (n : ℕ) (hb : p * (n + 1) = μ * za)
    (hp : 2 * p ∈ nonZeroDivisors R) (hρ : 4 * ϖ * ρ = (lag 1 p n).coeff 0 ^ 2)
    {J : R[X] →ₗ[R] R} (hJ : IsBoundaryIntegral (2 * p) J)
    (h1 : J (X ^ 2 * lag 1 p n ^ 2) = 1)
    (hD : 2 * μ * D
      = J ((derivative (lag 1 p n) - C p * lag 1 p n) * (-(2 * C (μ * za)) * lag 1 p n))) :
    4 * μ * (2 * α * D * (ϖ * (n + 1) ^ 3)) = 4 * μ * (4 * α * za ^ 4 * μ ^ 3 * ϖ) := by
  linear_combination 2 * α * ϖ * (n + 1) ^ 3 * dipole (lag 1 p n) hρ hJ hD
    + 4 * μ * α * ϖ * za * contactDensity n hb hp hρ hJ h1

end QOU.Observations.LambInputsFromCoulomb
