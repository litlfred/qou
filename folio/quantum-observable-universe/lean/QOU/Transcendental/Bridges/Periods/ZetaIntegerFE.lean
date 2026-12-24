import QOU.Transcendental.Zeta.IntegerFunctionalEquation
import QOU.Transcendental.Zeta.IntegerFunctionalEquation.RiemannZetaTwoMulEqFormalZetaEven
import QOU.Transcendental.Bridges.Periods.Zeta
import QOU.Transcendental.Bridges.Periods.Pi
import QOU.Core.CutAtlas

/-!
# QOU.Transcendental.Bridges.Periods.ZetaIntegerFE — `ζ(1−2m) ↔ ζ(2m)` as an `Agree` statement

The functional equation `s ↦ 1 − s` at the integers pairs a **rational** number with a
**cut**: `ζ(1−2m) = −B_{2m}/(2m) ∈ ℚ` (no analysis on that side), and `ζ(2m)` is the located
cut `PolylogStep.zetaStep (2m)`. The equation, in divided-power form with no fraction,

  `2 · (2m−1)! · ζ(2m) = (−1)^m · 2^{2m} · ζ(1−2m) · π^{2m}`,

is stated here on cuts: the realised stages of the left side `Agree` with the rational
`ζ(1−2m)` times the `2m`-th power of the stages of `OddPowerStep.piStep`
(`zeta_integer_fe_on_cuts`). It is the cut form of
`IntegerFunctionalEquation.riemannZeta_two_mul_eq_formalPeriod`.

What is archimedean: only `π`, through Euler's evaluation (Mathlib's
`riemannZeta_two_mul_nat`, Fourier series of Bernoulli polynomials). Its algebraic shadow,
with an indeterminate period `P` for `2πi`, is `ZetaInvolutionParity.formalZetaEven_eq`.

Archimedean step: T2 zeta_integer_fe_on_cuts

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.ZetaIntegerFE

open QOU.Core.ArchimedeanStep QOU.Core.PolylogStep QOU.Core.OddPowerStep QOU.Core.Atlas
open QOU.Transcendental.Realisation.CutRealisation
open QOU.Transcendental.Zeta.IntegerFunctionalEquation ZetaInvolutionParity
open Complex Nat Filter

/-- **The integer functional equation on cuts.** For `m = n + 1 ≥ 1`: `ζ(1−2m)` is the
rational `zetaOneSubTwoMul m`, and `2·(2m−1)!·ζ(2m) = (−1)^m·2^{2m}·ζ(1−2m)·π^{2m}` holds
between the located cuts of `ζ(2m)` and `π`. -/
theorem zeta_integer_fe_on_cuts (n : ℕ) :
    riemannZeta (1 - 2 * ((n + 1 : ℕ) : ℂ)) = (zetaOneSubTwoMul (n + 1) : ℂ) ∧
      Agree (fun k => 2 * ((2 * n + 1)! : ℚ) * (zetaStep (2 * (n + 1)) (by omega)).realStage k)
        (fun k => (-1) ^ (n + 1) * 2 ^ (2 * (n + 1)) * zetaOneSubTwoMul (n + 1)
          * piStep.realStage k ^ (2 * (n + 1))) := by
  refine ⟨riemannZeta_one_sub_two_mul n, ?_⟩
  set Z := zetaStep (2 * (n + 1)) (by omega)
  have hreal : 2 * ((2 * n + 1)! : ℝ) * value Z =
      (-1) ^ (n + 1) * 2 ^ (2 * (n + 1)) * (zetaOneSubTwoMul (n + 1) : ℝ)
        * value piStep ^ (2 * (n + 1)) := by
    have hb := QOU.Transcendental.Bridges.Periods.Zeta.riemannZeta_eq_value (2 * (n + 1))
      (by omega)
    have hfe := riemannZeta_two_mul_eq_formalPeriod n
    rw [riemannZeta_one_sub_two_mul] at hfe
    have hc : (2 * ((n + 1 : ℕ) : ℂ)) = ((2 * (n + 1) : ℕ) : ℂ) := by push_cast; ring
    rw [hc, hb] at hfe
    rw [← QOU.Transcendental.Bridges.Periods.Pi.pi_eq_value]
    have hI : (2 * (Real.pi : ℂ) * I) ^ (2 * (n + 1)) =
        (-1) ^ (n + 1) * 2 ^ (2 * (n + 1)) * (Real.pi : ℂ) ^ (2 * (n + 1)) := by
      rw [mul_pow, mul_pow, pow_mul I, I_sq]; ring
    rw [hI] at hfe
    have hf : ((2 * n + 1)! : ℂ) ≠ 0 := by exact_mod_cast factorial_ne_zero _
    apply Complex.ofReal_injective
    push_cast
    rw [hfe]
    field_simp
  have hL : Tendsto (fun k => (((2 * ((2 * n + 1)! : ℚ) * Z.realStage k : ℚ)) : ℝ)) atTop
      (nhds (2 * ((2 * n + 1)! : ℝ) * value Z)) := by
    have := (tendsto_realise Z).const_mul (2 * ((2 * n + 1)! : ℝ))
    simpa using this
  have hR : Tendsto (fun k => (((-1) ^ (n + 1) * 2 ^ (2 * (n + 1)) * zetaOneSubTwoMul (n + 1)
      * piStep.realStage k ^ (2 * (n + 1)) : ℚ) : ℝ)) atTop
      (nhds ((-1) ^ (n + 1) * 2 ^ (2 * (n + 1)) * (zetaOneSubTwoMul (n + 1) : ℝ)
        * value piStep ^ (2 * (n + 1)))) := by
    have := ((tendsto_realise piStep).pow (2 * (n + 1))).const_mul
      ((-1) ^ (n + 1) * 2 ^ (2 * (n + 1)) * (zetaOneSubTwoMul (n + 1) : ℝ))
    simpa using this
  rw [← hreal] at hR
  have hd := hL.sub hR
  rw [sub_self, Metric.tendsto_atTop] at hd
  intro ε hε
  obtain ⟨N, hN⟩ := hd ε (by exact_mod_cast hε)
  refine ⟨N, fun k hk => ?_⟩
  have h1 := hN k hk
  rw [Real.dist_eq, sub_zero, ← Rat.cast_sub, ← Rat.cast_abs] at h1
  exact_mod_cast h1.le

end QOU.Transcendental.Bridges.Periods.ZetaIntegerFE
