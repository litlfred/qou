import QOU.Transcendental.MassTheory.Li2ZetaSixSeries.HasSumSinPiDivThree

/-!
# `Li₂(ζ₆) = π²/36 + i·Vol(4₁)/2`, as a series

Closes a cited step of the complex-volume split (`Fig8MotivicPeriodMap.li2Zeta6Re/Im`). With
`Li₂(z) = Σ_{n≥1} zⁿ/n²` on the unit circle and `ζ₆ = e^{iπ/3}`:

* real part: `Σ cos(nπ/3)/n² = π²/36` (`hasSum_cos_pi_div_three`), from Mathlib's Bernoulli
  Fourier series `hasSum_one_div_nat_pow_mul_cos` at `x = 1/6`, `B₂(1/6) = 1/36`;
* imaginary part: `Σ sin(nπ/3)/n² = Cl₂(π/3) = Vol(4₁)/2` (`hasSum_sin_pi_div_three`), which
  is qou's definition `VOL_4_1 = 2·Cl₂(π/3)`;
* together (`hasSum_li2_zeta6`): `Σ ζ₆ⁿ/n² = π²/36 + i·Vol(4₁)/2`.

The real part is a rational multiple of `π²` (the area/Chern–Simons sector, `D₂ = 0`); the
imaginary part is the volume. Both are now proved, not cited.

The earlier steps of this file are a chain of modules under `Li2ZetaSixSeries/`, one
archimedean step each (issue #12834).

Archimedean step: T2 hasSum_li2_zeta6
-/

namespace QOU.Archimedean.Fig8Motive

open Real Complex

/-- **`Li₂(ζ₆) = π²/36 + i·Vol(4₁)/2`**, with `Li₂(z) = Σ zⁿ/n²` and `ζ₆ = e^{iπ/3}`. -/
theorem hasSum_li2_zeta6 :
    HasSum (fun n : ℕ => Complex.exp (Complex.I * (π / 3)) ^ n / (n : ℂ) ^ 2)
      ((π : ℂ) ^ 2 / 36 + Complex.I * (QOU.Knot.FigureEightVolume.VOL_4_1 / 2 : ℝ)) := by
  have hc := (Complex.hasSum_ofReal.mpr hasSum_cos_pi_div_three)
  have hs := (Complex.hasSum_ofReal.mpr hasSum_sin_pi_div_three).mul_left Complex.I
  convert hc.add hs using 1
  · ext n
    rw [← Complex.exp_nat_mul, show (n : ℂ) * (Complex.I * (π / 3)) = ((n * (π / 3) : ℝ) : ℂ) * Complex.I by
      push_cast; ring, Complex.exp_mul_I, ← Complex.ofReal_cos, ← Complex.ofReal_sin]
    push_cast; ring
  · push_cast; ring

end QOU.Archimedean.Fig8Motive
