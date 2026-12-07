/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.MassTheory.MTower.SpectralLoopCurrentBridge

/-!
# Content-Block Formalisation: `prop:spectral-loop-current-scale-bridge`

Packages the four parts of `prop:spectral-loop-current-scale-bridge` from
`QOU.MassTheory.MTower.SpectralLoopCurrentBridge` over arbitrary commutative rings, fields, and
strict ordered fields (`0 sorry`, `0` `ℝ`/`ℂ` imports, `0 [Coev]`).
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open QOU.MassTheory.MTower.SpectralLoopCurrent

/-- **Byers–Yang holonomy current, activated cubic spectral-pole identity, and Rayleigh
current-rerouting scale bridge (`prop:spectral-loop-current-scale-bridge`).** -/
theorem spectral_loop_current_scale_bridge :
    (∀ {R A : Type*} [CommRing R] [Ring A] [Algebra R A]
       (D_plus D_minus D_zero : A) (u u_inv z : R),
      u * u_inv = 1 →
      ∀ (Gu Gu_inv : A),
        Gu * (z • (1 : A) - twistedLoopOp D_plus D_minus D_zero u u_inv) = 1 →
        (z • (1 : A) - twistedLoopOp D_plus D_minus D_zero u_inv u) * Gu_inv = 1 →
        twistedLoopDeriv1 D_plus D_minus (1 : R) = loopCurrentOp D_plus D_minus ∧
        twistedLoopLogDeriv2 D_plus D_minus (1 : R) = loopStiffnessOp D_plus D_minus ∧
        Gu - Gu_inv = (u - u_inv) • (Gu * loopCurrentOp D_plus D_minus * Gu_inv)) ∧
    (∀ {K : Type*} [Field K] (w lam : ℕ → K) (z x lam0 Δ Γ0 : K) (N : ℕ),
      fullSpectralSum w lam z N = activatedSpectralResolvent w lam z N ∧
      (∑ k ∈ Finset.Icc 1 N,
          x ^ (k - 1) * ((lam0 + (k : K) * Δ) - lam0) ^ 2 * Γ0⁻¹) =
        (Δ ^ 2 / Γ0) * casimirGeneratingTrunc x N) ∧
    (∀ {R : Type*} [CommRing R] (x : R) (N : ℕ),
      (1 - x) ^ 3 * casimirGeneratingTrunc x N =
        (1 + x) -
          x ^ N * (((N : R) + 1) ^ 2 - (2 * (N : R) ^ 2 + 2 * (N : R) - 1) * x +
            (N : R) ^ 2 * x ^ 2)) ∧
    (∀ {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {q : K},
      (110997 / 100000 : K) ≤ q → q ≤ (110998 / 100000 : K) →
      spectralMultiplierM1 q⁻¹ = (1 + q⁻¹) / (hbarQ q) ^ 3 ∧
      q * spectralMultiplierM1 q⁻¹ = (1 + q) / (hbarQ q) ^ 3 ∧
      (1954 : K) < spectralMultiplierM1 q⁻¹ ∧ spectralMultiplierM1 q⁻¹ < (1955 : K) ∧
      (2169 : K) < q * spectralMultiplierM1 q⁻¹ ∧ q * spectralMultiplierM1 q⁻¹ < (2170 : K) ∧
      (271 : K) < spectralMultiplierM1 ((q ^ 2)⁻¹) ∧
      spectralMultiplierM1 ((q ^ 2)⁻¹) < (272 : K)) ∧
    (∀ {K : Type*} [Field K] {I0 M_spec R_sepA R_joinA R_sep2 R_join2 : K},
      I0 ≠ 0 → M_spec ≠ 0 → R_sep2 - R_join2 ≠ 0 →
      spectralScaledBinding I0 M_spec R_sepA R_joinA /
          spectralScaledBinding I0 M_spec R_sep2 R_join2 =
        (R_sepA - R_joinA) / (R_sep2 - R_join2)) := by
  refine ⟨?_, activated_spectral_q_average, cubic_casimir_generating_series, ?_, ?_⟩
  · intro R A _ _ _ Dp Dm D0 u ui z hu Gu Gui hGu hGui
    have h := flux_twisted_resolvent_deriv_eq_current Dp Dm D0 u ui z hu Gu Gui hGu hGui
    exact ⟨h.1, h.2.1, h.2.2.2.2.2⟩
  · intro K _ _ _ q hlo hhi
    have hq1 : (1 : K) < q := lt_of_lt_of_le (by norm_num) hlo
    have hq0 : q ≠ 0 := by linarith
    have hqne1 : q ≠ 1 := ne_of_gt hq1
    have hqm1 : q ≠ -1 := by linarith
    have hq2i : 1 + q ^ 2 ≠ 0 := ne_of_gt (by positivity)
    have hf := spectral_pole_enhances_k1_by_inv_hbar_cubed.2.1 hq0 hqne1 hqm1 hq2i
    have hb := spectral_pole_enhances_k1_by_inv_hbar_cubed.2.2 hlo hhi
    exact ⟨hf.1, hf.2.1, hb.1, hb.2.1, hb.2.2.1, hb.2.2.2.1, hb.2.2.2.2.1, hb.2.2.2.2.2⟩
  · intro K _ I0 M_spec R_sepA R_joinA R_sep2 R_join2 hI0 hM hR2
    exact spectral_current_rerouting_binding.2.1 hI0 hM hR2

end QOU.QuantumNetworks
