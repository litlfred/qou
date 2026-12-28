import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Euclidean Nelson / Cole–Hopf: quantum pressure ⇔ viscosity (bean `qou-la5e`, route C of `qou-0nqs`)

Ref: [garbaczewski1997] Garbaczewski–Kondrat–Olkiewicz, *Phys. Rev. E* 55 (1997) 1401
(Burgers flows as Markovian diffusions; Hopf–Cole). [nelson1966] Nelson's osmotic
velocity `D ∇ log ρ`. Memo: `docs/audits/2026-11-30-qns-nu-q-derivation-options.md` §3 C.

**Statement (1-D, pointwise, jet level).** Let `(ρ, u)` solve
`ρ_t + (ρ u)_x = 0` and `u_t + u u_x = 2A ∂_x(√ρ_xx / √ρ)` with the **Euclidean** sign
`A = −μ²`. Then the shifted velocity `w = u − μ (log ρ)_x` satisfies the viscous Burgers
equation `w_t + w w_x = μ w_xx` exactly, and `ρ_t + (ρ w)_x = −μ ρ_xx`.

The identity is stated on jets. `r₀ … r₃` stand for `ρ, ρ_x, ρ_xx, ρ_xxx` and `u₀ u₁ u₂` for
`u, u_x, u_xx` at one point, after the chain rule has replaced every `t`-derivative by the
equations of motion. This is exactly the content of the PDE identity once the chain rule
is applied. The chain-rule step itself is not formalised here (scope).

`∂_x(√ρ_xx/√ρ) = r₃/(2r₀) − r₁r₂/r₀² + r₁³/(2r₀³)` (`bohmJet`).

With the corpus coefficient `½ℏ_q² = 2μ²` (`nelson_consistency`), `μ = ℏ_q/2 = ν_q`
(probe C3). The real-time sign `A = +μ²` admits no such shift (probe C2; not formalised).
-/

namespace QOU.FluidDynamics.EuclideanColeHopf

variable {K : Type*} [CommRing K]

/-! Over a commutative ring, `a / b` is `a * Ring.inverse b` (the quotient over a field); the
density `r₀` is a unit in `density_of_shift` (over a field: `r₀ ≠ 0`). The Burgers identity
needs only `2` a unit: it holds for every `r₀`, with `r₀⁻¹` read as `Ring.inverse r₀`. -/

/-- `∂_x(√ρ_xx/√ρ)` on the jet `(r₀, r₁, r₂, r₃)`. -/
noncomputable def bohmJet (r₀ r₁ r₂ r₃ : K) : K :=
  r₃ * Ring.inverse (2 * r₀) - r₁ * r₂ * Ring.inverse (r₀ ^ 2) + r₁ ^ 3 * Ring.inverse (2 * r₀ ^ 3)

/-- `u_t` from the Euclidean quantum Euler equation with Bohm coefficient `2A = −2μ²`. -/
noncomputable def uT (μ r₀ r₁ r₂ r₃ u₀ u₁ : K) : K :=
  -(u₀ * u₁) + 2 * (-μ ^ 2) * bohmJet r₀ r₁ r₂ r₃

/-- `∂_x(ρ_t/ρ)` with `ρ_t = −(ρu)_x`. -/
noncomputable def dxLogRhoT (r₀ r₁ r₂ u₀ u₁ u₂ : K) : K :=
  -u₂ - u₁ * r₁ * Ring.inverse r₀ - u₀ * (r₂ * Ring.inverse r₀ - r₁ ^ 2 * Ring.inverse (r₀ ^ 2))

/-- The jets of `w = u − μ (log ρ)_x`. -/
noncomputable def w (μ r₀ r₁ u₀ : K) : K := u₀ - μ * (r₁ * Ring.inverse r₀)
noncomputable def wX (μ r₀ r₁ r₂ u₁ : K) : K := u₁ - μ * (r₂ * Ring.inverse r₀ - r₁ ^ 2 * Ring.inverse (r₀ ^ 2))
noncomputable def wXX (μ r₀ r₁ r₂ r₃ u₂ : K) : K :=
  u₂ - μ * (r₃ * Ring.inverse r₀ - 3 * r₁ * r₂ * Ring.inverse (r₀ ^ 2) + 2 * r₁ ^ 3 * Ring.inverse (r₀ ^ 3))
noncomputable def wT (μ r₀ r₁ r₂ r₃ u₀ u₁ u₂ : K) : K :=
  uT μ r₀ r₁ r₂ r₃ u₀ u₁ - μ * dxLogRhoT r₀ r₁ r₂ u₀ u₁ u₂

/-- **Euclidean Cole–Hopf.** The shifted velocity solves viscous Burgers with `ν = μ`. -/
theorem burgers_of_euclidean_madelung (μ r₀ r₁ r₂ r₃ u₀ u₁ u₂ : K) (h₂ : IsUnit (2 : K)) :
    wT μ r₀ r₁ r₂ r₃ u₀ u₁ u₂ + w μ r₀ r₁ u₀ * wX μ r₀ r₁ r₂ u₁
      - μ * wXX μ r₀ r₁ r₂ r₃ u₂ = 0 := by
  have h2 : (2 : K) * Ring.inverse 2 = 1 := Ring.mul_inverse_cancel _ h₂
  unfold wT uT bohmJet dxLogRhoT w wX wXX
  simp only [Ring.mul_inverse_rev, ← Ring.inverse_pow]
  linear_combination (-r₁^3*(Ring.inverse r₀)^3*μ^2 - r₃*(Ring.inverse r₀)*μ^2) * h2

/-- The density in the shifted velocity: `ρ_t + (ρ w)_x = −μ ρ_xx` (backward diffusion,
the Bernstein two-time structure). Jet form: `ρ_t = −(r₁u₀ + r₀u₁)`. -/
theorem density_of_shift (μ r₀ r₁ r₂ u₀ u₁ : K) (h₀ : IsUnit r₀) :
    -(r₁ * u₀ + r₀ * u₁)
      + (r₁ * w μ r₀ r₁ u₀ + r₀ * wX μ r₀ r₁ r₂ u₁) = -μ * r₂ := by
  have h0 : r₀ * Ring.inverse r₀ = 1 := Ring.mul_inverse_cancel _ h₀
  unfold w wX
  simp only [← Ring.inverse_pow]
  linear_combination (r₁^2*(Ring.inverse r₀)*μ - r₂*μ) * h0

/-- **Every item of the Euclidean Cole–Hopf page.** Let `2` and the density `r₀` be units, let the
jets of `ρ` and `u` be `r₀ … r₃` and `u₀ u₁ u₂`, and let `w = u − μ ρ_x/ρ`. With
`ρ_t = −(ρu)_x` and `u_t + u u_x = −2μ² ∂_x((√ρ)_xx/√ρ)`, the shifted velocity satisfies the viscous
Burgers equation `w_t + w w_x = μ w_xx`, and the density satisfies `ρ_t + (ρw)_x = −μ ρ_xx`. -/
theorem cole_hopf_every_item (μ r₀ r₁ r₂ r₃ u₀ u₁ u₂ : K) (h₂ : IsUnit (2 : K)) (h₀ : IsUnit r₀) :
    uT μ r₀ r₁ r₂ r₃ u₀ u₁ + u₀ * u₁ = -2 * μ ^ 2 *
      (r₃ * Ring.inverse (2 * r₀) - r₁ * r₂ * Ring.inverse (r₀ ^ 2)
        + r₁ ^ 3 * Ring.inverse (2 * r₀ ^ 3)) ∧
    wT μ r₀ r₁ r₂ r₃ u₀ u₁ u₂ + w μ r₀ r₁ u₀ * wX μ r₀ r₁ r₂ u₁ = μ * wXX μ r₀ r₁ r₂ r₃ u₂ ∧
    -(r₁ * u₀ + r₀ * u₁) + (r₁ * w μ r₀ r₁ u₀ + r₀ * wX μ r₀ r₁ r₂ u₁) = -μ * r₂ :=
  ⟨by unfold uT bohmJet; ring, sub_eq_zero.mp (burgers_of_euclidean_madelung μ r₀ r₁ r₂ r₃ u₀ u₁ u₂ h₂),
    density_of_shift μ r₀ r₁ r₂ u₀ u₁ h₀⟩

end QOU.FluidDynamics.EuclideanColeHopf
