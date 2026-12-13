import Mathlib.Analysis.Calculus.Deriv.Inv
import Mathlib.Analysis.Calculus.Deriv.Pow
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring
import Mathlib.Analysis.SpecialFunctions.Log.Basic

/-!
# QOU.Observations.LambPrefactorFromLadder — the Lamb-shift prefactor from the integer square

Owner 2026-12-13: "need QOU derivation" of the Lamb shift; "log coeff → formal group laws".
Preregistration: `docs/audits/hydrogen-spectral-algebra/2026-12-13-lamb-n3-preregistration.md`.

**Proved (sorry-free, no empirical value).**

1. `ladder_hasDerivAt`: on the QOU ladder `E = -κ/n²` with `n = n_r + l + 1`
   (`RydbergContentLadder`, conditional on the Pauli relation), `dE/dl = 2κ/n³`.
2. `invRSq_of_hellmannFeynman`: under the Hellmann–Feynman hypothesis
   `(2l+1)·X/(2μ) = dE/dl`, the radial expectation is `X = 4μκ/((2l+1) n³)`.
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

/-- The ladder derivative in the orbital label `l`. -/
theorem ladder_hasDerivAt (κ nr l : ℝ) (hn : nr + l + 1 ≠ 0) :
    HasDerivAt (fun l => -κ / (nr + l + 1) ^ 2) (2 * κ / (nr + l + 1) ^ 3) l := by
  have h1 : HasDerivAt (fun x : ℝ => nr + x + 1) 1 l := by
    exact ((hasDerivAt_id' l).const_add nr).add_const 1
  have h2 := (h1.pow 2).inv (pow_ne_zero 2 hn)
  have h3 := h2.const_mul (-κ)
  have hf : (fun x : ℝ => -κ / (nr + x + 1) ^ 2) =
      fun y => -κ * ((fun x : ℝ => nr + x + 1) ^ 2)⁻¹ y := by
    funext x; simp [div_eq_mul_inv]
  rw [hf]
  refine h3.congr_deriv ?_
  simp only [Pi.pow_apply]
  field_simp
  ring

variable {K : Type*} [Field K] [CharZero K]

theorem invRSq_of_hellmannFeynman (μ κ X n l : K) (hμ : μ ≠ 0) (hl : 2 * l + 1 ≠ 0) (hn : n ≠ 0)
    (hHF : (2 * l + 1) * X / (2 * μ) = 2 * κ / n ^ 3) :
    X = 4 * μ * κ / ((2 * l + 1) * n ^ 3) := by
  field_simp at hHF ⊢
  linear_combination hHF

theorem contactDensity_of_ladder (μ za X ρ p n : K) (hμ : μ ≠ 0) (hn : n ≠ 0) (hp : p ≠ 0)
    (hX : X = 4 * μ * (μ * za ^ 2 / 2) / ((2 * 0 + 1) * n ^ 3))
    (hcusp : ρ = μ / (2 * p) * za * X) :
    ρ = μ ^ 3 * za ^ 3 / (p * n ^ 3) := by
  subst hX; subst hcusp; field_simp; ring

theorem bethePrefactor (α m μ za p n : K) (hm : m ≠ 0) (hp : p ≠ 0) (hn : n ≠ 0) :
    2 * α / (3 * p * m ^ 2) * (2 * p * za * (μ ^ 3 * za ^ 3 / (p * n ^ 3))) =
      4 * α * za ^ 4 * μ ^ 3 / (3 * p * m ^ 2 * n ^ 3) := by
  field_simp; ring

theorem transverse_trace {R : Type*} [CommRing R] (d : ℕ) (k : Fin d → R)
    (hk : ∑ i, k i ^ 2 = 1) : ∑ i, (1 - k i ^ 2) = (d : R) - 1 := by
  rw [Finset.sum_sub_distrib, hk]; simp

theorem lamb_log_coefficient : (2 : ℚ) * ((3 - 1) / 3) = 4 / 3 := by norm_num

theorem lambLog_additive (m E₁ E₀ : ℝ) (hm : 0 < m) (h1 : 0 < E₁) (h0 : 0 < E₀) :
    Real.log (m / E₀) = Real.log (m / E₁) + Real.log (E₁ / E₀) := by
  rw [← Real.log_mul (by positivity) (by positivity)]
  congr 1; field_simp

end QOU.Observations.LambPrefactorFromLadder
