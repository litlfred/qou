import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import Mathlib.Analysis.SpecialFunctions.Complex.Circle
import Mathlib.Analysis.PSeries

/-!
# The two critical values of the figure-eight potential

The potential of the Kashaev summand of `4₁` is `V = Li₂(x⁻¹) − Li₂(x)`, whose critical points are
`x = e^{± iπ/3}` (`QOU.Core.FigureEightCriticalPoints`). On the unit circle both series converge
absolutely and `V(e^{iθ}) = −2i Cl₂(θ)`.

Archimedean step: T2 `potential_on_circle`
-/

set_option autoImplicit false

namespace QOU.Mass.FigureEightConeVolume

open Real ClausenFunctionMathlibFiller

/-- `v` is the value `V(z) = Li₂(e^{−z}) − Li₂(e^{z})` of the potential: both dilogarithm series
`Σ_{n ≥ 1} xⁿ/n²` converge, and `v` is the difference of their sums. -/
def IsPotential (z v : ℂ) : Prop :=
  ∃ a b : ℂ, HasSum (fun k : ℕ => Complex.exp (-z) ^ (k + 1) / ((k : ℂ) + 1) ^ 2) a ∧
    HasSum (fun k : ℕ => Complex.exp z ^ (k + 1) / ((k : ℂ) + 1) ^ 2) b ∧ v = a - b

/-- On the unit circle the potential has exactly one value: `V(iθ) = −2i Cl₂(θ)`. -/
theorem potential_on_circle (θ : ℝ) (v : ℂ) :
    IsPotential (θ * Complex.I) v ↔ v = -(2 * Complex.I) * (Cl_2 θ : ℂ) := by
  have hs : ∀ t : ℝ,
      Summable (fun k : ℕ => Complex.exp (t * Complex.I) ^ (k + 1) / ((k : ℂ) + 1) ^ 2) := by
    intro t
    refine Summable.of_norm_bounded
      ((summable_nat_add_iff 1).mpr (summable_one_div_nat_pow.mpr (by norm_num : 1 < 2)))
      fun k => le_of_eq ?_
    rw [norm_div, norm_pow, norm_pow, Complex.norm_exp_ofReal_mul_I, one_pow]
    congr 2
    exact_mod_cast Complex.norm_natCast (k + 1)
  have hn := hs (-θ)
  rw [show ((-θ : ℝ) : ℂ) * Complex.I = -(θ * Complex.I) by push_cast; ring] at hn
  have key : (∑' k : ℕ, Complex.exp (-(θ * Complex.I)) ^ (k + 1) / ((k : ℂ) + 1) ^ 2)
      - ∑' k : ℕ, Complex.exp (θ * Complex.I) ^ (k + 1) / ((k : ℂ) + 1) ^ 2
      = -(2 * Complex.I) * (Cl_2 θ : ℂ) := by
    unfold Cl_2
    rw [← hn.tsum_sub (hs θ), Complex.ofReal_tsum, ← tsum_mul_left]
    refine tsum_congr fun k => ?_
    rw [← sub_div, ← Complex.exp_nat_mul, ← Complex.exp_nat_mul]
    push_cast
    rw [Complex.sin, show ((k : ℂ) + 1) * -(θ * Complex.I) = -((k + 1) * θ) * Complex.I by ring,
      show ((k : ℂ) + 1) * (θ * Complex.I) = (k + 1) * θ * Complex.I by ring]
    linear_combination ((Complex.exp (-((k + 1) * θ) * Complex.I)
      - Complex.exp ((k + 1) * θ * Complex.I)) / ((k : ℂ) + 1) ^ 2) * Complex.I_sq
  constructor
  · rintro ⟨a, b, ha, hb, rfl⟩
    rw [← key, ha.tsum_eq, hb.tsum_eq]
  · rintro rfl
    exact ⟨_, _, hn.hasSum, (hs θ).hasSum, key.symm⟩

end QOU.Mass.FigureEightConeVolume
