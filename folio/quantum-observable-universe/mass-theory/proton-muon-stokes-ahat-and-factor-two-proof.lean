/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.MassTheory.ProtonMuonCarrierAndFactorTwoBridge

set_option autoImplicit false

/-!
# Proof Witness for `prf:proton-muon-stokes-ahat-and-factor-two`

Packages the step-by-step auxiliary lemmas used in the proof of
`prop:proton-muon-stokes-ahat-and-factor-two` from
`QOU.MassTheory.ProtonMuonCarrierAndFactorTwoBridge` with zero transcendental imports:
- Hecke-to-Jackson step factorization and half-step chord identity over `[CommRing R]`;
- Denominator-free `[CommRing R]` divided-power $\widehat{A}$-genus identity through degree $8$;
- Regular-degree site-versus-bond specialization and Borromean octahedral/crossing pairings;
- Classical $q = 1$ specialization $1 / 6$ across all four $H_3(q)$ sign-sector weights.
-/

namespace QOU.MassTheory

open QOU.MassTheory.ProtonMuonCarrierAndFactorTwoBridge

/-- Auxiliary proof-step bundle for `prf:proton-muon-stokes-ahat-and-factor-two`. -/
theorem proton_muon_stokes_ahat_and_factor_two_proof_steps
    {R : Type*} [CommRing R] (qU u : Rˣ) (vTetQuarter : R)
    {γ : ℕ → R} (hγ : IsDividedPowerSeq γ)
    {V : Type*} [Fintype V] [LinearOrder V] (w : V → V → R) (d : R)
    (hloop : ∀ v : V, w v v = 0)
    (hsym : ∀ x y : V, w x y = w y x)
    (hreg : ∀ x : V, (∑ y : V, w x y) = d)
    {F : Type*} [Field F] (h2 : (2 : F) ≠ 0) (h3 : (3 : F) ≠ 0) :
    (heckeStepUnit qU = ((qU : R) + 1) * hbarQUnit qU ∧
      ((u : R) - (↑u⁻¹ : R)) ^ 2 = ((u ^ 2 : Rˣ) : R) * (hbarQUnit (u ^ 2)) ^ 2) ∧
    ((2 * γ 2) * (210 * γ 0) = 210 * (γ 1 * γ 1) ∧
      (2 * γ 2) * (-35 * γ 2) + (2 * γ 4) * (210 * γ 0) = 0 ∧
      (2 * γ 2) * (21 * γ 4) + (2 * γ 4) * (-35 * γ 2) + (2 * γ 6) * (210 * γ 0) = 0 ∧
      (2 * γ 2) * (-25 * γ 6) + (2 * γ 4) * (21 * γ 4) + (2 * γ 6) * (-35 * γ 2) +
        (2 * γ 8) * (210 * γ 0) = 0) ∧
    ((Fintype.card V : R) * d = 2 * unorderedBondSum w ∧
      2 * (4 * vTetQuarter) = 8 * vTetQuarter) ∧
    (plancherelSignIwahori (1 : F) = 1 / 6 ∧
      plancherelSignQuadratic (1 : F) = 1 / 6 ∧
      plancherelSignBalanced (1 : F) = 1 / 6 ∧
      plancherelTrivIwahori (1 : F) = 1 / 6) := by
  exact ⟨⟨heckeStepUnit_eq_q_add_one_mul_hbarQUnit qU,
      half_step_sq_eq_q_mul_hbarQUnit_sq u⟩,
    ahat_divided_power_cleared_denom_order8 hγ,
    ⟨regular_site_load_eq_two_mul_unorderedBondSum w d hloop hsym hreg,
      (borromean_octahedral_and_crossing_pairing vTetQuarter).1⟩,
    plancherelSign_candidates_at_one h2 h3⟩

end QOU.MassTheory
