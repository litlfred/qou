/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.TetrahedronPlaquetteAndSpectralBindingBridge

/-!
# Content-Block Formalisation: `thm:tetrahedron-plaquette-hinge-spectral-bridge`

Packages the three parts of `thm:tetrahedron-plaquette-hinge-spectral-bridge` from
`QOU.Nuclear.TetrahedronPlaquetteAndSpectralBindingBridge` and
`QOU.MassTheory.MTower.SpectralLoopCurrentBridge` (`0 sorry`, `0` `ℝ`/`ℂ` imports).
-/

set_option autoImplicit false

namespace QOU.QuantumNetworks

open Matrix
open QOU.Nuclear.TetrahedronPlaquetteAndSpectralBinding
open QOU.MassTheory.MTower.SpectralLoopCurrent

/-- **Simplicial facet–cycle dichotomy, non-abelian Stokes hinge folding, and spectral
loop-current scaling (`thm:tetrahedron-plaquette-hinge-spectral-bridge`).** -/
theorem tetrahedron_plaquette_hinge_spectral_bridge.{u} :
    ((simplexVertices 2 = 2 ∧ simplexEdges 2 = 1 ∧ simplexTriangles 2 = 0 ∧ cycleRank1 2 = 0) ∧
     (simplexVertices 3 = 3 ∧ simplexEdges 3 = 3 ∧ simplexTriangles 3 = 1 ∧ cycleRank1 3 = 1) ∧
     (simplexVertices 4 = 4 ∧ simplexEdges 4 = 6 ∧ simplexTriangles 4 = 4 ∧ cycleRank1 4 = 3) ∧
     simplexVertices 4 + simplexTriangles 4 = simplexEdges 4 + 2) ∧
    (∀ {K : Type u} [Field K] [CharZero K] {c : K}, c ≠ 0 →
      ((simplexTriangles 3 : K) / (cycleRank1 3 : K) = 1 ∧
       (simplexTriangles 4 : K) / (cycleRank1 4 : K) = 4 / 3) ∧
      ((c * c) / (3 * c) = c / 3 ∧
       parallelFrustrationWeight c (c / 3) = (1 / 4 : K) * c ∧
       3 * parallelFrustrationWeight (1 : K) ((1 : K) / 3) = 3 / 4 ∧
       parallelFrustrationWeight c c = (1 / 2 : K) * c ∧
       k4EdgeConductance c = 2 * c ∧
       hingeFold122WingConductance c = (8 / 3 : K) * c ∧
       hingeFold122WingConductance c / k4EdgeConductance c =
         (simplexTriangles 4 : K) / (cycleRank1 4 : K))) ∧
    (∀ {R : Type u} [CommRing R] {n : ℕ}
       (U10 U01 U20 U02 U30 U03 U21 U12 U31 U13 U32 U23 : Matrix (Fin n) (Fin n) R),
      U10 * U01 = 1 → U01 * U10 = 1 → U20 * U02 = 1 → U02 * U20 = 1 →
      U30 * U03 = 1 → U03 * U30 = 1 → U21 * U12 = 1 → U12 * U21 = 1 →
      U31 * U13 = 1 → U13 * U31 = 1 → U32 * U23 = 1 → U23 * U32 = 1 →
      (U13 * U32 * U21) * (U12 * U23 * U31) = 1 ∧
      (U13 * U30 * U01) * (U10 * U03 * U31) = 1 ∧
      (U10 * U02 * U21) =
        (U10 * U03 * U31) * (U13 * (U30 * U02 * U23) * U31) * (U13 * U32 * U21) ∧
      (U10 * U02 * U21) * (U12 * U23 * U31) =
        (U10 * U03 * U31) * (U13 * (U30 * U02 * U23) * U31)) ∧
    (∀ {F : Type u} [Field F] [LinearOrder F] [IsStrictOrderedRing F] {n : ℕ}
       {KL KR_v1 : Matrix (Fin n) (Fin n) F},
      KL * KLᵀ = 1 →
      (1 / 4 : F) * frobSq (1 - KLᵀ * KR_v1) ≤
        (1 / 2 : F) * (frobSq (1 - KL) + frobSq (1 - KR_v1))) ∧
    (∀ {R A : Type u} [CommRing R] [Ring A] [Algebra R A]
       (D_plus D_minus D_zero : A) (u u_inv z : R),
      u * u_inv = 1 →
      ∀ (Gu Gu_inv : A),
        Gu * (z • (1 : A) - twistedLoopOp D_plus D_minus D_zero u u_inv) = 1 →
        (z • (1 : A) - twistedLoopOp D_plus D_minus D_zero u_inv u) * Gu_inv = 1 →
        twistedLoopOp D_plus D_minus D_zero u u_inv -
            twistedLoopOp D_plus D_minus D_zero u_inv u =
          (u - u_inv) • loopCurrentOp D_plus D_minus ∧
        twistedLoopOp D_plus D_minus D_zero u u_inv -
            (2 : R) • twistedLoopOp D_plus D_minus D_zero (1 : R) (1 : R) +
            twistedLoopOp D_plus D_minus D_zero u_inv u =
          (u + u_inv - 2) • loopStiffnessOp D_plus D_minus ∧
        Gu - Gu_inv = (u - u_inv) • (Gu * loopCurrentOp D_plus D_minus * Gu_inv)) ∧
    (∀ {R : Type u} [CommRing R] (x : R) (N : ℕ),
      (1 - x) ^ 3 * casimirGeneratingTrunc x N =
        (1 + x) - x ^ N * (((N : R) + 1) ^ 2 - (2 * (N : R) ^ 2 + 2 * (N : R) - 1) * x +
          (N : R) ^ 2 * x ^ 2)) ∧
    (∀ {F : Type u} [Field F] {q : F},
      q ≠ 0 → q ≠ 1 → q ≠ -1 → 1 + q ^ 2 ≠ 0 →
      spectralMultiplierM1 q⁻¹ = (1 + q⁻¹) / (1 - q⁻¹) ^ 3 ∧
      q * spectralMultiplierM1 q⁻¹ = (1 + q) / (1 - q⁻¹) ^ 3) ∧
    (∀ {R : Type u} [CommRing R] (I I0 M_spec R_sep R_joined : R),
      I ^ 2 = I0 ^ 2 * M_spec →
      rayleighCurrentBinding I R_sep R_joined =
        M_spec * rayleighCurrentBinding I0 R_sep R_joined) ∧
    (∀ {F : Type u} [Field F] {I0 M_spec R_sepA R_joinA R_sep2 R_join2 : F},
      I0 ≠ 0 → M_spec ≠ 0 → R_sep2 - R_join2 ≠ 0 →
      spectralScaledBinding I0 M_spec R_sepA R_joinA /
          spectralScaledBinding I0 M_spec R_sep2 R_join2 =
        (R_sepA - R_joinA) / (R_sep2 - R_join2)) ∧
    (∀ {F : Type u} [Field F] [LinearOrder F] [IsStrictOrderedRing F] {q : F},
      (110997 / 100000 : F) ≤ q → q ≤ (110998 / 100000 : F) →
      (1954 : F) < spectralMultiplierM1 q⁻¹ ∧
      spectralMultiplierM1 q⁻¹ < (1955 : F) ∧
      (2169 : F) < q * spectralMultiplierM1 q⁻¹ ∧
      q * spectralMultiplierM1 q⁻¹ < (2170 : F) ∧
      (271 : F) < spectralMultiplierM1 ((q ^ 2)⁻¹) ∧
      spectralMultiplierM1 ((q ^ 2)⁻¹) < (272 : F)) := by
  refine ⟨simplex_counts_A2_A3_A4, ?_, ?_, ?_, ?_, cubic_casimir_generating_series, ?_,
    fun I I0 M R_s R_j hI => spectral_current_rerouting_binding.1 I I0 M R_s R_j hI, ?_, ?_⟩
  · intro K _ _ c hc
    exact ⟨k3_vs_k4_facet_cycle_dichotomy, kron_and_hinge_fold_identities hc⟩
  · intro R _ n U10 U01 U20 U02 U30 U03 U21 U12 U31 U13 U32 U23
      h10 h01 h20 h02 h30 h03 h21 h12 h31 h13 h32 h23
    exact yekutieli_hinge_stokes_factorization
      U10 U01 U20 U02 U30 U03 U21 U12 U31 U13 U32 U23
      h10 h01 h20 h02 h30 h03 h21 h12 h31 h13 h32 h23
  · intro F _ _ _ n KL KR_v1 hKL
    exact hinge_frob_frustration_lower_bound hKL
  · intro R A _ _ _ Dp Dm D0 u ui z hu Gu Gui hGu hGui
    have h := flux_twisted_resolvent_deriv_eq_current Dp Dm D0 u ui z hu Gu Gui hGu hGui
    exact ⟨h.2.2.1, h.2.2.2.1, h.2.2.2.2.2⟩
  · intro F _ q hq0 hq1 hqm1 hq2
    have hu1 : IsUnit (1 - q) := (sub_ne_zero.mpr (Ne.symm hq1)).isUnit
    have hu2 : IsUnit (1 + q) := by
      refine (show (1 : F) + q ≠ 0 from ?_).isUnit
      intro h; exact hqm1 (by linear_combination h)
    have h := spectral_pole_enhances_k1_by_inv_hbar_cubed.2.1 hq0.isUnit hu1 hu2 hq2.isUnit
    simp only [hbarQ, Ring.inverse_eq_inv'] at h
    exact ⟨by rw [h.1, div_eq_mul_inv], by rw [h.2.1, div_eq_mul_inv]⟩
  · intro F _ I0 M R_sA R_jA R_s2 R_j2 hI hM hR
    have h := spectral_current_rerouting_binding.2.1 (R_sepA := R_sA) (R_joinA := R_jA)
      hI.isUnit hM.isUnit hR.isUnit
    simpa only [Ring.inverse_eq_inv', div_eq_mul_inv] using h
  · intro F _ _ _ q hlo hhi
    have hlo' : (110997 : F) ≤ 100000 * q := by linarith
    have hhi' : 100000 * q ≤ (110998 : F) := by linarith
    have hq1 : (1 : F) < q := by linarith
    have hb := spectral_pole_enhances_k1_by_inv_hbar_cubed.2.2 hlo' hhi'
      (ne_of_gt (by linarith : (0 : F) < q)).isUnit
      (ne_of_gt (by linarith : (0 : F) < q - 1)).isUnit
      (ne_of_gt (by linarith : (0 : F) < q + 1)).isUnit
    simpa only [Ring.inverse_eq_inv'] using hb

end QOU.QuantumNetworks

