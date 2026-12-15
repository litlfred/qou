/-
  The angular integral of the polarised Compton difference gives PHV Eq. 12.

  For tree Compton scattering γe → γe off an electron at rest (mass 1, charge e = 1) with a
  Pauli coupling κ₀, the κ₀-derivative at κ₀ = 0 of σ_{3/2} − σ_{1/2} has the lab-frame
  angular density (1/(16π²))·f(x, c), with x = ω/M, c = cos θ and
  f(x, c) = x(1 − c)(2c²x − 2cx − 3c + 1)/(1 + x(1 − c))³ (the squared amplitude, computed in
  the probe `computations/probes/anomalous_moment_dgdh/dgdh_stage2_symbolic.py`, times the
  flux factor (ω'/ω)² = y⁻²). This file proves
    ∫_{-1}^{1} f(x, c) dc = g(x)/x,
  with g the bracket of Pascalutsa, Holstein and Vanderhaeghen (2004), Eq. 12, as defined in
  `AnomalousMomentIntegral.g`; so Δσ₁ = 2π·(1/(16π²))·g/x = (2πα²/x)·g with α = 1/(4π).
  The squared amplitude itself is not proved here (a Cl(1,3) trace identity, to follow).
  No measured value appears.

  Archimedean step: T3 angular_integral
-/
import QOU.Transcendental.StandardModel.ComptonHelicityAngular.Deriv
import QOU.Transcendental.StandardModel.AnomalousMomentIntegral.Deriv

open Real

namespace QOU.Transcendental.StandardModel.ComptonHelicityAngular

theorem angular_integral {x : ℝ} (hx : 0 < x) :
    ∫ c in (-1 : ℝ)..1, f x c = AnomalousMomentIntegral.g x / x := by
  have hpos : ∀ c ∈ Set.uIcc (-1 : ℝ) 1, 0 < y x c := by
    intro c hc
    rw [Set.uIcc_of_le (by norm_num)] at hc
    unfold y; nlinarith [hc.2]
  rw [intervalIntegral.integral_eq_sub_of_hasDerivAt (fun c hc => hasDerivAt_G hx (hpos c hc))]
  · have h1 : y x 1 = 1 := by unfold y; ring
    have h2 : y x (-1) = 1 + 2 * x := by unfold y; ring
    unfold G AnomalousMomentIntegral.g
    rw [h1, h2, Real.log_one]
    have hx0 : x ≠ 0 := hx.ne'
    have hu : 1 + 2 * x ≠ 0 := by linarith
    field_simp
    ring
  · apply ContinuousOn.intervalIntegrable
    intro c hc
    apply ContinuousAt.continuousWithinAt
    have hy := hpos c hc
    unfold f
    have : (1 + x * (1 - c)) ^ 3 ≠ 0 := by
      have : (1 + x * (1 - c)) = y x c := rfl
      rw [this]; positivity
    fun_prop (disch := exact this)

end QOU.Transcendental.StandardModel.ComptonHelicityAngular
