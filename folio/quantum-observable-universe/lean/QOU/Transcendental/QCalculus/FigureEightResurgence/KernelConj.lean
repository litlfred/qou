import QOU.Transcendental.QCalculus.FigureEightResurgence.KernelEqExp

/-!
# The integrand under complex conjugation

One step of the chain in `FigureEightResurgence.lean`.

The exponent is an integral of `sinh θs` against a real function, and `θ` depends on `w` with real coefficients.

Archimedean step: T3 kernel_conj
-/

set_option autoImplicit false

namespace QOU.QCalculus.FigureEightResurgence

open Complex Set Filter Topology MeasureTheory
open QOU.QCalculus.GaroufalidisWheelerSlash QOU.QCalculus.GaroufalidisWheelerFigureEight

/-- For real `b` the integrand at `ζ = 0` commutes with complex conjugation. -/
theorem kernel_conj {b : ℝ} (hb : 0 < b) {w : ℂ} (h0 : 0 < w.re) (h1 : w.re < b + b⁻¹) :
    (starRingEnd ℂ) (nrm b * Complex.Faddeev.stateKernel b 0 w) =
      nrm b * Complex.Faddeev.stateKernel b 0 ((starRingEnd ℂ) w) := by
  rw [kernel_eq_exp hb h0 h1, kernel_eq_exp hb (by rwa [conj_re]) (by rwa [conj_re]), ← exp_conj, map_neg,
    ← integral_conj]
  congr 2
  refine integral_congr_ae (Eventually.of_forall fun s => ?_)
  simp only [expo, map_sub, map_div₀, map_mul, map_pow, conj_ofReal, ← sinh_conj, map_one, map_ofNat]

end QOU.QCalculus.FigureEightResurgence
