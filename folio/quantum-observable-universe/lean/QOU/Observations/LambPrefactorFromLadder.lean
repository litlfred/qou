import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.Ring
import Mathlib.Tactic.LinearCombination

/-!
# QOU.Observations.LambPrefactorFromLadder — the Lamb-shift prefactor from the integer square

Owner 2026-12-13: "need QOU derivation" of the Lamb shift; "log coeff → formal group laws".
Preregistration: `docs/audits/hydrogen-spectral-algebra/2026-12-13-lamb-n3-preregistration.md`.

**Proved (sorry-free, no empirical value).** Items 1 and 6 are analytic and live behind the
transcendental boundary, one per module, under
`QOU.Transcendental.Observations.LambPrefactorFromLadder`; the rest is algebra, here.

1. `ladder_hasDerivAt`: on the QOU ladder `E = -κ/n²` with `n = n_r + l + 1`
   (`RydbergContentLadder`, conditional on the Pauli relation), `dE/dl = 2κ/n³`.
2. `invRSq_of_hellmannFeynman`: under the Hellmann–Feynman hypothesis
   `(2l+1)·X/(2μ) = dE/dl`, the radial expectation is `X = 4μκ/((2l+1) n³)`.
   Items 2–4 are stated over a commutative ring with the denominators cleared; over a field they
   are the fractions written here.
3. `contactDensity_of_ladder`: with the Rydberg scale `κ = μ(Zα)²/2` and the S-state cusp
   hypothesis `ρ = (μ/2π)·Zα·X`, the contact density is `ρ = μ³(Zα)³/(π n³)` —
   including the `1/π`.
4. `bethePrefactor`: the Bethe coefficient `(2α/3πm²)·2πZα·ρ` equals
   `4α(Zα)⁴μ³/(3πm²n³)`, the textbook prefactor of the Lamb logarithm.
5. `transverse_trace`: for a unit vector in `d` dimensions, the transverse projector has
   trace `d − 1`; so the polarisation average is `(d−1)/d`, which is `2/3` at `d = 3`, and
   `lamb_log_coefficient`: `2·(d−1)/d = 4/3` at `d = 3` (the factor 2 being the dipole sum rule `Σ|p|²ΔE = 2πZα·ρ` against the `1/π` of `ρ`).
6. `lambLog_additive`: the log bracket is additive in scale steps, `ln(m/E₀) = ln(m/E₁) + ln(E₁/E₀)`
   (the logarithm of the multiplicative group law): the Bethe-log `ln k₀` is a step of this kind.

**Hypotheses, not proved here:** Hellmann–Feynman in `l`, the cusp identity, the dipole
sum rule, and the two-polarisation photon. **Not derived:** the value of `ln k₀` and the
constants `10/9`, `4/15` of the log bracket.
-/

namespace QOU.Observations.LambPrefactorFromLadder

open Finset

variable {R : Type*} [CommRing R]

/-- Hellmann–Feynman, cleared: from `(2l+1)·X·n³ = 2μ·(2κ)` (that is, `(2l+1)X/(2μ) = 2κ/n³`),
`X·((2l+1)n³) = 4μκ`. -/
theorem invRSq_of_hellmannFeynman (μ κ X n l : R)
    (hHF : (2 * l + 1) * X * n ^ 3 = 2 * μ * (2 * κ)) :
    X * ((2 * l + 1) * n ^ 3) = 4 * μ * κ := by
  linear_combination hHF

/-- Contact density, cleared: with `X·n³ = 4μ·(μ·za²)` (twice `X = 4μκ/n³` at `l = 0`,
`κ = μ za²/2`) and the cusp `2p·ρ = μ·za·X`, one gets `p·n³·ρ = μ³·za³` times `4`. -/
theorem contactDensity_of_ladder (μ za X ρ p n : R)
    (hX : 2 * (X * n ^ 3) = 4 * μ * (μ * za ^ 2))
    (hcusp : 2 * p * ρ = μ * za * X) :
    4 * (p * n ^ 3 * ρ) = 4 * (μ ^ 3 * za ^ 3) := by
  linear_combination (2 * n ^ 3) * hcusp + (μ * za) * hX

/-- The Bethe prefactor, cleared: with `p·n³·ρ = μ³·za³`,
`(2α)·(2p·za·ρ)·(p·n³) = 4α·za⁴·μ³·p`, i.e. `(2α/(3πm²))·2πZα·ρ = 4α(Zα)⁴μ³/(3πm²n³)`
after dividing both sides by `3p·m²·p·n³`. -/
theorem bethePrefactor (α μ za ρ p n : R) (hρ : p * n ^ 3 * ρ = μ ^ 3 * za ^ 3) :
    2 * α * (2 * p * za * ρ) * (p * n ^ 3) = 4 * α * za ^ 4 * μ ^ 3 * p := by
  linear_combination (4 * α * p * za) * hρ

theorem transverse_trace (d : ℕ) (k : Fin d → R)
    (hk : ∑ i, k i ^ 2 = 1) : ∑ i, (1 - k i ^ 2) = (d : R) - 1 := by
  rw [Finset.sum_sub_distrib, hk]; simp

theorem lamb_log_coefficient : (2 : ℚ) * ((3 - 1) / 3) = 4 / 3 := by norm_num

end QOU.Observations.LambPrefactorFromLadder
