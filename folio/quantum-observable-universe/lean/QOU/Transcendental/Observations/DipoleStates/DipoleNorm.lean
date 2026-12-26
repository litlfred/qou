import QOU.Transcendental.Observations.DipoleStates.DipL2Norm

/-!
# DipoleStates: `dipole_norm`

One archimedean statement of `QOU.Transcendental.Observations.DipoleStates`.

Archimedean step: T3 dipole_norm
No measured value enters.
-/

set_option autoImplicit false

namespace QOU.Transcendental.Observations.DipoleStates

open MeasureTheory Set Polynomial InnerProductSpace Filter Topology
open QOU.Observations.CoulombDipoleResolvent QOU.Observations.BetheLogSeries
open QOU.Observations.CoulombFormAlgebra
open QOU.Transcendental.Observations.CoulombFormDomain
open QOU.Transcendental.Observations.FormResolution
open QOU.Transcendental.Observations.CoulombLevels
open QOU.Transcendental.Observations.CoulombGap
open QOU.Transcendental.Observations.CoulombSpectrum
open QOU.Transcendental.Observations.DipoleWeakResolvent
open QOU.Transcendental.Observations.LogMomentIntegrable
open QOU.Transcendental.Observations.CoulombRadialIntegralReal

local notation "⟪" x ", " y "⟫" => inner ℂ x y

variable {p : ℝ}

/-- **The energy form of the dipole**: `⟨v, (H + p²) v⟩ = 1/p`. -/
theorem dipole_norm (hp : 0 < p) : ‖dipole hp‖ ^ 2 = 1 / p := by
  have hpair : ‖dipole hp‖ ^ 2 = ‖(gradPair 0 (p / 2) (kapForm p) hp 1).fst‖ ^ 2
      + ‖(gradPair 0 (p / 2) (kapForm p) hp 1).snd‖ ^ 2 := by
    rw [Submodule.coe_norm]; exact WithLp.prod_norm_sq_eq_of_L2 _
  have h1 : (gradPair 0 (p / 2) (kapForm p) hp 1).fst = expL2 hp (C (-(p / 2)) * X - 1) := by
    rw [gradPair_fst]; congr 1
    simp only [lowPoly, derivative_one, C_sub, C_neg, pow_zero]
    have : (C p : ℝ[X]) = C (p / 2) + C (p / 2) := by rw [← C_add]; congr 1; ring
    rw [this]; ring
  have h2 : (gradPair 0 (p / 2) (kapForm p) hp 1).snd = (kapForm p : ℂ) • dipL2 hp := by
    rw [gradPair_snd, dipL2]; simp
  have hB := expInt_boundary (add_pos hp hp)
  have h3 : (C (-(p / 2)) * X - 1) * (C (-(p / 2)) * X - 1)
      = C (p ^ 2 / 4) * X ^ 2 + (C p * X ^ 1 + X ^ 0) := by
    have a : (C (p ^ 2 / 4) : ℝ[X]) = C (p / 2) * C (p / 2) := by rw [← C_mul]; congr 1; ring
    have b : (C p : ℝ[X]) = C (p / 2) + C (p / 2) := by rw [← C_add]; congr 1; ring
    rw [a, b, C_neg]; ring
  have hC : ∀ (s : ℝ) (Q : ℝ[X]), expInt (add_pos hp hp) (C s * Q) = s * expInt (add_pos hp hp) Q :=
    (isRadialIntegral_real (a := 0) (by norm_num) (add_pos hp hp)).map_C_mul
  have h4 : kapForm p ^ 2 = 3 * p ^ 2 / 4 := Real.sq_sqrt (by positivity)
  rw [hpair, h1, h2, norm_expL2_sq, h3, map_add, map_add, hC, hC, expInt_X_pow, expInt_X_pow, expInt_X_pow, norm_smul,
    mul_pow, dipL2_norm, Complex.norm_real, Real.norm_eq_abs, sq_abs, h4]
  simp [Nat.factorial]; field_simp; ring

end QOU.Transcendental.Observations.DipoleStates
