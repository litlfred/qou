import Mathlib.Analysis.SpecialFunctions.Trigonometric.Inverse
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Trigonometric.Bounds

/-!
# The longitude length of the figure-eight cone path, as a ratio of two sines

On the A-polynomial curve of `4₁` take `M = e^{iθ/2}`, the meridian holonomy of a cone structure of
angle `θ`. The two solutions are `L = −e^{± ℓ(θ)}` with `cosh ℓ(θ) = 1 + cos θ − cos 2θ`.
`coneLength θ` is this `ℓ(θ) = log |L|`, written with `log` and `√`.

`coneAngle θ` is `ψ` with `cos ψ = cos θ − 1/2`, the critical point of the summand of the coloured
Jones polynomial at `M² = e^{iθ}` (Murakami, arXiv math/0308002, Theorem 1.2). The product
`2 sin((ψ+θ)/2) · 2 sin((ψ−θ)/2) = 2 cos θ − 2 cos ψ` is then `1`, and `e^{ℓ}` is the quotient of
the same two sines.

Archimedean step: T3 `coneLength_eq_log_sub_log`
-/

set_option autoImplicit false

namespace QOU.Mass.FigureEightConeVolume

open Real

/-- `ℓ(θ) = log |L|` on the curve at `M = e^{iθ/2}`: `cosh ℓ(θ) = 1 + cos θ − cos 2θ`, `ℓ ≥ 0`. -/
noncomputable def coneLength (θ : ℝ) : ℝ :=
  log (1 + cos θ - cos (2 * θ) + √((1 + cos θ - cos (2 * θ)) ^ 2 - 1))

/-- The critical angle `ψ`, with `cos ψ = cos θ − 1/2`. -/
noncomputable def coneAngle (θ : ℝ) : ℝ := arccos (cos θ - 1 / 2)

/-- For `0 < θ < 2π/3`: `θ < ψ < π`, the two sines are positive, their product with the factors `2`
is `1`, and `ℓ(θ)` is the difference of their logarithms. -/
theorem coneLength_eq_log_sub_log {θ : ℝ} (h0 : 0 < θ) (h1 : θ < 2 * π / 3) :
    cos (coneAngle θ) = cos θ - 1 / 2 ∧ θ < coneAngle θ ∧ coneAngle θ < π ∧
      log (2 * sin ((coneAngle θ + θ) / 2)) + log (2 * sin ((coneAngle θ - θ) / 2)) = 0 ∧
      coneLength θ
        = log (2 * sin ((coneAngle θ + θ) / 2)) - log (2 * sin ((coneAngle θ - θ) / 2)) := by
  have hπ := pi_pos
  have hlow : -(1 / 2 : ℝ) < cos θ := by
    have h := cos_lt_cos_of_nonneg_of_le_pi h0.le (by linarith : 2 * π / 3 ≤ π) h1
    have h' : cos (2 * π / 3) = -(1 / 2) := by
      rw [show 2 * π / 3 = π - π / 3 by ring, cos_pi_sub, cos_pi_div_three]
    linarith
  have hle : cos θ ≤ 1 := cos_le_one θ
  have hcos : cos (coneAngle θ) = cos θ - 1 / 2 :=
    cos_arccos (by linarith) (by linarith)
  have hθπ : θ < π := by linarith
  have hψ0 : 0 ≤ coneAngle θ := arccos_nonneg _
  have hψ1 : coneAngle θ < π := by
    refine lt_of_le_of_ne (arccos_le_pi _) fun h => ?_
    rw [h, cos_pi] at hcos
    linarith
  have hlt : θ < coneAngle θ := by
    by_contra h
    have := cos_le_cos_of_nonneg_of_le_pi hψ0 hθπ.le (not_lt.mp h)
    linarith
  generalize coneAngle θ = ψ at *
  have hA : 0 < sin ((ψ + θ) / 2) := sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hB : 0 < sin ((ψ - θ) / 2) := sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
  have hdiff : sin ((ψ + θ) / 2) - sin ((ψ - θ) / 2) = 2 * sin (θ / 2) * cos (ψ / 2) := by
    rw [sin_sub_sin]; congr 2 <;> ring_nf
  have hord : sin ((ψ - θ) / 2) ≤ sin ((ψ + θ) / 2) := by
    have h2 : 0 < sin (θ / 2) := sin_pos_of_pos_of_lt_pi (by linarith) (by linarith)
    have h3 : 0 < cos (ψ / 2) := cos_pos_of_mem_Ioo ⟨by linarith, by linarith⟩
    nlinarith [mul_pos h2 h3]
  have hprod : 2 * sin ((ψ + θ) / 2) * (2 * sin ((ψ - θ) / 2)) = 1 := by
    have h := cos_sub_cos ψ θ
    linarith
  have hsq : sin ((ψ + θ) / 2) ^ 2 + sin ((ψ - θ) / 2) ^ 2 = 1 - cos ψ * cos θ := by
    have ha := cos_sq ((ψ + θ) / 2)
    have hb := cos_sq ((ψ - θ) / 2)
    rw [show 2 * ((ψ + θ) / 2) = ψ + θ by ring, cos_add] at ha
    rw [show 2 * ((ψ - θ) / 2) = ψ - θ by ring, cos_sub] at hb
    linarith [sin_sq_add_cos_sq ((ψ + θ) / 2), sin_sq_add_cos_sq ((ψ - θ) / 2)]
  refine ⟨hcos, hlt, hψ1, ?_, ?_⟩
  · rw [← log_mul (by positivity) (by positivity), hprod, log_one]
  · rw [← log_div (by positivity) (by positivity)]
    have hq : 2 * sin ((ψ + θ) / 2) / (2 * sin ((ψ - θ) / 2)) = 4 * sin ((ψ + θ) / 2) ^ 2 := by
      rw [div_eq_iff (by positivity)]
      linear_combination (-2 * sin ((ψ + θ) / 2)) * hprod
    rw [hq]
    generalize sin ((ψ + θ) / 2) = a at *
    generalize sin ((ψ - θ) / 2) = b at *
    have hc : 1 + cos θ - cos (2 * θ) = 2 * (a ^ 2 + b ^ 2) := by
      rw [cos_two_mul, hsq, hcos]; ring
    have hr : (1 + cos θ - cos (2 * θ)) ^ 2 - 1 = (2 * (a ^ 2 - b ^ 2)) ^ 2 := by
      rw [hc]; linear_combination (4 * a * b + 1) * hprod
    unfold coneLength
    rw [hr, sqrt_sq (by nlinarith), hc]
    congr 1; ring

end QOU.Mass.FigureEightConeVolume
