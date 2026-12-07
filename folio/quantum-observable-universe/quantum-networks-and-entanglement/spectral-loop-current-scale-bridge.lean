/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.MassTheory.MTower.SpectralLoopCurrentBridge

/-!
# Content-Block Formalisation: `prop:spectral-loop-current-scale-bridge`

Packages every clause of `prop:spectral-loop-current-scale-bridge` from
`QOU.MassTheory.MTower.SpectralLoopCurrentBridge` (`0 sorry`, `0` `ℝ`/`ℂ` imports, `0 [Coev]`).
The library states the field clauses over a commutative ring with `Ring.inverse`; here they are
read back over a field, where `Ring.inverse = (·)⁻¹`.
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open QOU.MassTheory.MTower.SpectralLoopCurrent

/-- **Byers–Yang holonomy current, activated cubic spectral-pole identity, and Rayleigh
current-rerouting scale bridge (`prop:spectral-loop-current-scale-bridge`).** -/
theorem spectral_loop_current_scale_bridge :
    -- Item 1: holonomy moments, finite-holonomy differences, resolvent identity, trace.
    ((∀ {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
       (D_plus D_minus D_zero : A) (u u_inv z : R),
      u * u_inv = 1 →
      ∀ (Gu Gu_inv : A),
        Gu * (z • (1 : A) - twistedLoopOp D_plus D_minus D_zero u u_inv) = 1 →
        (z • (1 : A) - twistedLoopOp D_plus D_minus D_zero u_inv u) * Gu_inv = 1 →
        twistedLoopDeriv1 D_plus D_minus (1 : R) = loopCurrentOp D_plus D_minus ∧
        twistedLoopLogDeriv2 D_plus D_minus (1 : R) = loopStiffnessOp D_plus D_minus ∧
        twistedLoopOp D_plus D_minus D_zero u u_inv -
            twistedLoopOp D_plus D_minus D_zero u_inv u =
          (u - u_inv) • loopCurrentOp D_plus D_minus ∧
        twistedLoopOp D_plus D_minus D_zero u u_inv -
            (2 : R) • twistedLoopOp D_plus D_minus D_zero (1 : R) (1 : R) +
            twistedLoopOp D_plus D_minus D_zero u_inv u =
          (u + u_inv - 2) • loopStiffnessOp D_plus D_minus ∧
        (u + u_inv - 2) * u = (u - 1) ^ 2 ∧
        Gu - Gu_inv = (u - u_inv) • (Gu * loopCurrentOp D_plus D_minus * Gu_inv)) ∧
      (∀ {R n : Type*} [CommRing R] [Fintype n] [DecidableEq n] (G1 J_loop : Matrix n n R),
        Matrix.trace (G1 * J_loop * G1) = Matrix.trace ((G1 * G1) * J_loop))) ∧
    -- Item 2: vacuum decoupling and activated spectral q-average.
    (∀ {K : Type*} [Field K] (w lam : ℕ → K) (z x lam0 Δ Γ0 : K) (N : ℕ),
      (∑ k ∈ Finset.range (N + 1), w k * (lam k - lam 0) ^ 2 * (z - lam k)⁻¹) =
          ∑ k ∈ Finset.Icc 1 N, w k * (lam k - lam 0) ^ 2 * (z - lam k)⁻¹ ∧
      (∑ k ∈ Finset.Icc 1 N,
          x ^ (k - 1) * ((lam0 + (k : K) * Δ) - lam0) ^ 2 * Γ0⁻¹) =
        (Δ ^ 2 / Γ0) * casimirGeneratingTrunc x N) ∧
    -- Item 3: cubic spectral-pole identity, closed forms, rational enclosures.
    ((∀ {R : Type*} [CommRing R] (x : R) (N : ℕ),
      (1 - x) ^ 3 * casimirGeneratingTrunc x N =
        (1 + x) -
          x ^ N * (((N : R) + 1) ^ 2 - (2 * (N : R) ^ 2 + 2 * (N : R) - 1) * x +
            (N : R) ^ 2 * x ^ 2)) ∧
      (∀ {K : Type*} [Field K] {x : K}, x ≠ 1 → (1 - x) ^ 3 * spectralMultiplierM1 x = 1 + x) ∧
      (∀ {K : Type*} [Field K] {q : K},
        q ≠ 0 → q ≠ 1 → q ≠ -1 → 1 + q ^ 2 ≠ 0 →
        spectralMultiplierM1 q⁻¹ = (1 + q⁻¹) / (1 - q⁻¹) ^ 3 ∧
        q * spectralMultiplierM1 q⁻¹ = (1 + q) / (1 - q⁻¹) ^ 3 ∧
        spectralMultiplierM1 (q ^ 2)⁻¹ = (1 + (q ^ 2)⁻¹) / (1 - (q ^ 2)⁻¹) ^ 3 ∧
        spectralMultiplierM1 q⁻¹ / spectralMultiplierM1 (q ^ 2)⁻¹ =
          (1 + q⁻¹) ^ 4 / (1 + (q ^ 2)⁻¹)) ∧
      (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q : K},
        (110997 / 100000 : K) ≤ q → q ≤ (110998 / 100000 : K) →
        (1954 : K) < spectralMultiplierM1 q⁻¹ ∧ spectralMultiplierM1 q⁻¹ < (1955 : K) ∧
        (2169 : K) < q * spectralMultiplierM1 q⁻¹ ∧ q * spectralMultiplierM1 q⁻¹ < (2170 : K) ∧
        (271 : K) < spectralMultiplierM1 (q ^ 2)⁻¹ ∧
        spectralMultiplierM1 (q ^ 2)⁻¹ < (272 : K))) ∧
    -- Item 4: invariance of dimensionless rerouting ratios.
    (∀ {K : Type*} [Field K] {I0 M_spec R_sepA R_joinA R_sep2 R_join2 : K},
      I0 ≠ 0 → M_spec ≠ 0 → R_sep2 - R_join2 ≠ 0 →
      spectralScaledBinding I0 M_spec R_sepA R_joinA /
          spectralScaledBinding I0 M_spec R_sep2 R_join2 =
        (R_sepA - R_joinA) / (R_sep2 - R_join2)) := by
  refine ⟨⟨fun Dp Dm D0 u ui z hu Gu Gui hGu hGui =>
      flux_twisted_resolvent_deriv_eq_current Dp Dm D0 u ui z hu Gu Gui hGu hGui,
    fun G1 J => trace_resolvent_current_sq G1 J⟩, ?_, ⟨cubic_casimir_generating_series, ?_, ?_, ?_⟩, ?_⟩
  · intro K _ w lam z x lam0 Δ Γ0 N
    have h := activated_spectral_q_average w lam z x lam0 Δ Γ0 N
    simp only [fullSpectralSum, activatedSpectralResolvent, Ring.inverse_eq_inv'] at h
    exact ⟨h.1, by rw [h.2, div_eq_mul_inv]⟩
  · intro K _ x hx
    have hu : IsUnit (1 - x) := (sub_ne_zero.mpr (Ne.symm hx)).isUnit
    exact (spectral_pole_enhances_k1_by_inv_hbar_cubed.1 hu 0).1
  · intro K _ q hq0 hq1 hqm1 hq2
    have hu1 : IsUnit (1 - q) := (sub_ne_zero.mpr (Ne.symm hq1)).isUnit
    have hu2 : IsUnit (1 + q) := by
      refine (show (1 : K) + q ≠ 0 from ?_).isUnit
      intro h; exact hqm1 (by linear_combination h)
    have h := spectral_pole_enhances_k1_by_inv_hbar_cubed.2.1 hq0.isUnit hu1 hu2 hq2.isUnit
    simp only [hbarQ, Ring.inverse_eq_inv'] at h
    refine ⟨by rw [h.1, div_eq_mul_inv], by rw [h.2.1, div_eq_mul_inv], ?_, ?_⟩
    · simp only [spectralMultiplierM1, Ring.inverse_eq_inv', div_eq_mul_inv]
    · rw [div_eq_mul_inv, div_eq_mul_inv]; exact h.2.2
  · intro K _ _ _ q hlo hhi
    have hq1 : (1 : K) < q := lt_of_lt_of_le (by norm_num) hlo
    have hlo' : (110997 : K) ≤ 100000 * q := by linarith
    have hhi' : 100000 * q ≤ (110998 : K) := by linarith
    have hb := spectral_pole_enhances_k1_by_inv_hbar_cubed.2.2 hlo' hhi'
      (ne_of_gt (by linarith : (0 : K) < q)).isUnit
      (ne_of_gt (by linarith : (0 : K) < q - 1)).isUnit
      (ne_of_gt (by linarith : (0 : K) < q + 1)).isUnit
    simpa only [Ring.inverse_eq_inv'] using hb
  · intro K _ I0 M R_sA R_jA R_s2 R_j2 hI hM hR
    have h := spectral_current_rerouting_binding.2.1 (R_sepA := R_sA) (R_joinA := R_jA)
      hI.isUnit hM.isUnit hR.isUnit
    simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using h

end QOU.QuantumNetworks

