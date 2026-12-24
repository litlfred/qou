import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.Defs
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.HasDerivAtExpneg
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.IsPowerCurveIntegralEq
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.ExistsIsPowerCurve
import QOU.Transcendental.MathlibExt.TwoPowerCurveArea.IsPowerCurveIntegrableOn

/-!
# The area under the curve `(1 + y^n)/(1 + y) = (1 - t^n)/(1 - t)` is `π²/(4n)`

Bean `qou-3mzf`. For real `n > 1` and `0 < t < 1` let `y(t) > 1` solve
`(1 + y^n)/(1 + y) = (1 - t^n)/(1 - t)`. Then

    ∫₀¹ log y(t) dt/t = π²/(4n)          (`integral_log_div_eq`).

For odd `n`, `X = -y` is the real branch of `[n]_X = [n]_t`; for `n = 5` this is the colour
cubic `X³ + (t+1)X² + (t²+t+1)X + (t³+t²+t+1) = 0`, and the value is `π²/20`.

## Why it holds

Write `a = -log t`, `b = log y`, so the integral is the area `J = ∫₀^∞ b da`. Put
`κ = (1 - t)/(1 + y)`. The curve says exactly that `κ` takes the same value at `(a, b)` and at
`(na, nb)`. The one-form

    θ = (a + κ b) dκ/(κ(1-κ)) = a dlog(1-t) + b dlog(1+y) - (a+b) dlog(t+y)

is linear in `(a, b)` for fixed `κ`, so along the curve its value at `(na, nb)` is `n` times its
value at `(a, b)`. On the other hand `θ = dG + b da` with
`G(a,b) = P(a) - E(b) + E(a+b) - ab`, `P' = a/(e^a - 1)`, `E' = c/(e^c + 1)` (inside `IsPowerCurve.hasDerivAt_pot`), and
`b da` scales by `n²`. So `n G(a,b) - G(na,nb)` is a primitive of `(n² - n) b`
(`IsPowerCurve.hasDerivAt_pot`). Between the two ends of the curve `G` grows by
`π²/6 + π²/12 = π²/4` at both points, hence `(n² - n) J = (n - 1) π²/4`.

The curve exists (`exists_isPowerCurve`) and the integrand is integrable
(`IsPowerCurve.integrableOn`), so the statement is not vacuous.

## Scope

A statement about real integrals. It settles the side identity recorded numerically on the bean;
it says nothing about the connection on the exceptional divisors, which is the bean's subject.
A similar identity for curves `f^a - f^b = x^a - x^b`, with value `π²/(3ab)`, is known from
partitions without sequences (Holroyd, Liggett, Romik 2004). The sources checked do not contain
the one here.

Archimedean step: improper integral of a real function over `(0, ∞)`, with `Li₂(1) = π²/6`.
-/

namespace TwoPowerCurve

open Filter Set Real MeasureTheory
open scoped Topology
open _root_.QPochhammer

/-- **The same in the variables `t` and `y`**: if `y(t) > 1` solves
`(1 + y^n)/(1 + y) = (1 - t^n)/(1 - t)` for `0 < t < 1`, then `∫₀¹ log y(t) dt/t = π²/(4n)`. -/
theorem integral_log_div_eq {n : ℝ} (hn : 1 < n) {y : ℝ → ℝ}
    (h : ∀ t, 0 < t → t < 1 → 1 < y t ∧
      (1 + y t ^ n) * (1 - t) = (1 - t ^ n) * (1 + y t)) :
    ∫ t in Ioo (0 : ℝ) 1, Real.log (y t) / t = π ^ 2 / (4 * n) := by
  have hc : IsPowerCurve n fun a => Real.log (y (exp (-a))) := by
    intro a ha
    obtain ⟨h1, h2⟩ := h (exp (-a)) (exp_pos _) (by simpa using ha)
    have hy : 0 < y (exp (-a)) := zero_lt_one.trans h1
    refine ⟨Real.log_pos h1, ?_⟩
    rw [mul_comm n (Real.log _), Real.exp_mul, Real.exp_log hy,
      show -(n * a) = -a * n by ring, Real.exp_mul]
    exact h2
  rw [← hc.integral_eq hn]
  have himg : (fun a : ℝ => exp (-a)) '' Ioi 0 = Ioo 0 1 := by
    ext t
    constructor
    · rintro ⟨a, ha, rfl⟩
      exact ⟨exp_pos _, by simpa using ha⟩
    · rintro ⟨h0, h1⟩
      exact ⟨-Real.log t, by simpa using Real.log_neg h0 h1, by simp [Real.exp_log h0]⟩
  rw [← himg, integral_image_eq_integral_abs_deriv_smul measurableSet_Ioi
    (fun a _ => (hasDerivAt_expneg a).hasDerivWithinAt)
    (fun a _ b _ hab => by simpa using hab)]
  refine setIntegral_congr_fun measurableSet_Ioi fun a _ => ?_
  have := exp_pos (-a)
  simp only [abs_neg, abs_of_pos this, smul_eq_mul]
  field_simp

end TwoPowerCurve
