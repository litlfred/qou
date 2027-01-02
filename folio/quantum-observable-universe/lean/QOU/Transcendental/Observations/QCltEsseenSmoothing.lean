import Mathlib.Analysis.SpecialFunctions.Gaussian.FourierTransform
import Mathlib.Probability.Distributions.Gaussian.Real
import Mathlib.Probability.Moments.Variance
import QOU.Core.QCltEsseenSmoothingAlgebra

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# A Gaussian smoothing inequality for finitely supported laws

For atoms `λ/σ` (`λ ∈ Λ`) with weights `w_λ ≥ 0`, `Σ w = 1`, `Σ w (λ/σ)² = 1`, write
`F(a) = Σ_{λ/σ ≤ a} w_λ` (`Fd`), `ψ(t) = Σ w_λ e^{itλ/σ}` (`psi`) and `Φ` for the standard
normal distribution function. This file bounds `sup_a |F(a) − Φ(a)|` by `ψ`, with explicit
constants, by smoothing with `𝒩(0, v)` rather than by Esseen's kernel:

* `gaussianPDFReal_eq_fourier`: `g_{y,v}(x) = (2π)⁻¹ ∫ e^{i(y−x)t} e^{−vt²/2} dt`
  (Mathlib's `fourierIntegral_gaussian`).
* `fs_eq_fourier`, `abs_fs_sub_le`: the smoothed density `f_v` satisfies
  `|f_v(x) − g(x)| ≤ (2π)⁻¹ ∫ |ψ(t)e^{−vt²/2} − e^{−t²/2}| dt` for every `x`.
* `integral_smooth_sub_le`: that integral is at most `2C·J(4) + (2/T²)·J(1/v) + (v/2)·J(1)`,
  `J(s) = ∫ t²e^{−t²/(2s)} = s√(2πs)`, when `|ψ(t) − e^{−t²/2}| ≤ C|t|³e^{−t²/4}` on
  `|t| ≤ T`.
* `abs_Fs_sub_Phi_sub_le`, `Fs_ge`, `Fs_le`, the Chebyshev tails `Fd_neg_le`, `one_sub_Fd_le`,
  `Phi_neg_le`, `one_sub_Phi_le`, and `Phi_sub_le` (`Φ` is `1/2`-Lipschitz).
* **`abs_Fd_sub_Phi_le`**: for `0 < δ < L`, if `|f_v − g| ≤ Δ` then
  `|F(a) − Φ(a)| ≤ δ/2 + 2/(L−δ)² + 2v/δ² + 2LΔ` for every `a`.
* **`abs_Fd_sub_Phi_le_of_charFun`**: if `0 < u`, `u³ ≤ 1/2` and
  `|ψ(t) − e^{−t²/2}| ≤ u⁶|t|³e^{−t²/4}` on `|t| ≤ 1/(4u⁶)`, then `|F(a) − Φ(a)| ≤ 59u²`
  (`v = u⁶`, `δ = u²`, `L = 1/u`).

The constant `59` and the exponent are not optimised: Esseen's smoothing inequality would give
the `C₀¹` rate; this route gives `C₀^{1/3}` (see `QCltEsseenKolmogorov`).

No `sorry`, no axiom, no empirical input.

Archimedean step: T3 `gaussianPDFReal_eq_fourier`. The remaining 27 statement(s) of this file are one per module in the `QCltEsseenSmoothing/` chain; import `QOU.Transcendental.Observations.QCltEsseenSmoothing.AbsFdSubPhiLeOfCharFun` for all of them.

-/

namespace QOU.Observations.QCltEsseenSmoothing

open MeasureTheory ProbabilityTheory Real Complex Set

open scoped NNReal


/-! ## 1. Gaussian facts -/


section Gaussian


/-- **Fourier representation of the Gaussian density.**
`g_{y,v}(x) = (2π)⁻¹ ∫ e^{i(y−x)t} e^{−v t²/2} dt`. -/
theorem gaussianPDFReal_eq_fourier (y x : ℝ) {v : ℝ≥0} (hv : v ≠ 0) :
    (gaussianPDFReal y v x : ℂ) = (2 * π : ℂ)⁻¹ *
      ∫ t : ℝ, cexp (((y - x) * t : ℝ) * I) * (Real.exp (-(v / 2) * t ^ 2) : ℂ) := by
  have hv0 : (0 : ℝ) < v := by positivity
  have hb : 0 < ((v / 2 : ℝ) : ℂ).re := by simp; positivity
  have hF := fourierIntegral_gaussian hb ((y - x : ℝ) : ℂ)
  have hint : (fun t : ℝ => cexp (((y - x) * t : ℝ) * I) * (Real.exp (-(v / 2) * t ^ 2) : ℂ))
      = fun t : ℝ => cexp (I * ((y - x : ℝ) : ℂ) * t) * cexp (-((v / 2 : ℝ) : ℂ) * t ^ 2) := by
    funext t; push_cast; ring_nf
  rw [hint, hF]
  set s := √(2 * π * v) with hs
  have hspos : 0 < s := Real.sqrt_pos.2 (by positivity)
  have hssq : s ^ 2 = 2 * π * v := Real.sq_sqrt (by positivity)
  have hsq : √(π / (v / 2)) = 2 * π / s := by
    rw [show π / (v / 2) = (2 * π / s) ^ 2 by rw [div_pow, hssq]; field_simp]
    exact Real.sqrt_sq (by positivity)
  have hcp : ((π : ℂ) / ((v / 2 : ℝ) : ℂ)) ^ (1 / 2 : ℂ) = ((2 * π / s : ℝ) : ℂ) := by
    rw [← hsq, Real.sqrt_eq_rpow, Complex.ofReal_cpow (by positivity)]
    push_cast; ring_nf
  rw [hcp, gaussianPDFReal]
  push_cast
  rw [← hs]
  have hs0 : (s : ℂ) ≠ 0 := by exact_mod_cast hspos.ne'
  have hpi : (π : ℂ) ≠ 0 := by exact_mod_cast Real.pi_ne_zero
  have hv' : (v : ℂ) ≠ 0 := by exact_mod_cast hv0.ne'
  field_simp
  congr 1
  ring_nf

end Gaussian

end QOU.Observations.QCltEsseenSmoothing
