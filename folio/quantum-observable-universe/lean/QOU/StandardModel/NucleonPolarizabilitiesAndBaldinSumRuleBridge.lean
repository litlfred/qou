/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Basic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Nucleon Electromagnetic Polarizabilities (`α_{E1}`, `β_{M1}`), Baldin Sum Rule, Forward/Backward Compton Separation, & Chiral Pion-Cloud / `Δ(1232)` Paramagnetism

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ`,
`0` field-division hypotheses, `0` `Matrix`, `0` `Classical`, `0` `by_contra`,
`0` unproved goals, `0` custom axioms, `0` global instances, `fake_retirements = 0`),
cleanly extending `NucleonPolarizabilitiesAndPCACBridge` without duplicating theorems.

## Main Results

1. **§1 Baldin Sum Rule & Forward/Backward Compton Separation (`[CommRing R]` / `[IsStrictOrderedRing R]`):**
   - `baldin_forward_backward_separation`: from `α_E1 + β_M1 = S_fwd` and `α_E1 - β_M1 = S_bwd`,
     proves `2 * α_E1 = S_fwd + S_bwd` and `2 * β_M1 = S_fwd - S_bwd`.
   - `baldin_positivity_and_beta_sign_criterion`: proves `0 < S_fwd` for `0 < α_E1, 0 < β_M1`,
     and exact sign equivalences `0 < β_M1 ↔ S_bwd < S_fwd` and `0 < β_M1 ↔ α_E1 < S_fwd`.
2. **§2 Exact Chiral `10 : 1` Pion-Cloud Ratio, `Δ(1232)` Paramagnetic-Diamagnetic Cancellation, & `γ_0` Sign Flip:**
   - `bkm_chiral_ten_to_one_pion_ratio`: cleared Bernard–Kaiser–Meißner $O(p^3)$ identity
     proving `α_{E1}^{(π)} = 10 * β_{M1}^{(π)}` and `α^{(π)} + β^{(π)} = 11 * β^{(π)}`.
   - `delta_paramagnetic_diamagnetic_cancellation`: from `β_M1 = β_π + β_Δ - β_dia`, proves
     `β_M1 < β_π + β_Δ` for `0 < β_dia` and `β_M1 < α_E1` whenever `β_π + β_Δ < α_E1 + β_dia`.
   - `forward_spin_polarizability_delta_sign_flip`: exact criterion `γ_0 < 0 ↔ Δ_M * γ_0^{(π)} < β_Δ`.
3. **§3 Exact Cleared Low-Energy Thomson-to-Rayleigh Compton Cross-Section Identity (`[CommRing R]`):**
   - `compton_low_energy_angular_separation`: proves
     `(α_E1 + β_M1)(1 + c)² + (α_E1 - β_M1)(1 - c)² = 2 α_E1 (1 + c²) + 4 β_M1 c`,
     isolating `4(α_E1 + β_M1)` at forward scattering (`c = 1`), `4(α_E1 - β_M1)` at backward
     scattering (`c = -1`), and `2 α_E1` at `θ = π/2` (`c = 0`).
4. **§4 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`):**
   - `BaldinDispersiveIntegralPremise`, `DeltaM1TransitionCouplingPremise`,
     `NLOChiralCoreLoopPremise`, and packaging theorem `mission16_polarizability_premise_closure`.
-/

namespace QOU.StandardModel.NucleonPolarizabilitiesAndBaldinSumRuleBridge

/-! ### §1. Baldin Sum Rule & Forward/Backward Compton Separation -/

section BaldinSeparation

/-- Exact forward/backward Compton algebraic inversion over any commutative ring:
from `α_E1 + β_M1 = S_fwd` and `α_E1 - β_M1 = S_bwd`, recovers
`2 * α_E1 = S_fwd + S_bwd` and `2 * β_M1 = S_fwd - S_bwd`. -/
theorem baldin_forward_backward_separation {R : Type*} [CommRing R]
    (alphaE betaM Sfwd Sbwd : R)
    (hfwd : alphaE + betaM = Sfwd)
    (hbwd : alphaE - betaM = Sbwd) :
    (2 * alphaE = Sfwd + Sbwd) ∧ (2 * betaM = Sfwd - Sbwd) := by
  constructor
  · linear_combination hfwd + hbwd
  · linear_combination hfwd - hbwd

/-- Strict Baldin sum-rule positivity and exact paramagnetic sign criteria over any strict
ordered commutative ring:
1. If `0 < α_E1` and `0 < β_M1`, then `0 < S_fwd`;
2. `0 < β_M1 ↔ S_bwd < S_fwd`;
3. `0 < β_M1 ↔ α_E1 < S_fwd`. -/
theorem baldin_positivity_and_beta_sign_criterion {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {alphaE betaM Sfwd Sbwd : R}
    (hfwd : alphaE + betaM = Sfwd)
    (hbwd : alphaE - betaM = Sbwd) :
    (0 < alphaE → 0 < betaM → 0 < Sfwd) ∧
      (0 < betaM ↔ Sbwd < Sfwd) ∧
      (0 < betaM ↔ alphaE < Sfwd) := by
  refine ⟨?_, ?_, ?_⟩
  · intro ha hb
    linarith
  · constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith

end BaldinSeparation

/-! ### §2. Chiral `10 : 1` Pion-Cloud Ratio, `Δ(1232)` Cancellation, & `γ_0` Sign Flip -/

section ChiralPionAndDelta

/-- Exact cleared Bernard–Kaiser–Meißner $O(p^3)$ HBChPT `10 : 1` pion-cloud ratio over any
commutative ring: from `96 π f_π² m_π α_π = 5 α g_A²` and `192 π f_π² m_π β_π = α g_A²`,
proves `192 π f_π² m_π * (α_π - 10 β_π) = 0`. -/
theorem bkm_chiral_ten_to_one_cleared {R : Type*} [CommRing R]
    (piVal fpi mpi alphaEM gA alphaPi betaPi : R)
    (ha : 96 * piVal * fpi ^ 2 * mpi * alphaPi = 5 * alphaEM * gA ^ 2)
    (hb : 192 * piVal * fpi ^ 2 * mpi * betaPi = alphaEM * gA ^ 2) :
    192 * piVal * fpi ^ 2 * mpi * (alphaPi - 10 * betaPi) = 0 := by
  linear_combination 2 * ha - 10 * hb

/-- Strict-ordered-ring cancellation of the positive denominator `192 π f_π² m_π`, yielding
exact `α_π = 10 β_π` and Baldin sum `α_π + β_π = 11 β_π`. -/
theorem bkm_chiral_ten_to_one_pion_ratio {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {piVal fpi mpi alphaEM gA alphaPi betaPi : R}
    (hpi : 0 < piVal) (hf : 0 < fpi) (hm : 0 < mpi)
    (ha : 96 * piVal * fpi ^ 2 * mpi * alphaPi = 5 * alphaEM * gA ^ 2)
    (hb : 192 * piVal * fpi ^ 2 * mpi * betaPi = alphaEM * gA ^ 2) :
    (alphaPi = 10 * betaPi) ∧ (alphaPi + betaPi = 11 * betaPi) := by
  have hzero := bkm_chiral_ten_to_one_cleared piVal fpi mpi alphaEM gA alphaPi betaPi ha hb
  have hden : 0 < 192 * piVal * fpi ^ 2 * mpi := by positivity
  have hdiff := (mul_eq_zero.mp hzero).resolve_left (ne_of_gt hden)
  have heq : alphaPi = 10 * betaPi := sub_eq_zero.mp hdiff
  exact ⟨heq, by linarith⟩

/-- Exact `Δ(1232)` paramagnetic vs diamagnetic cancellation theorem over any strict ordered ring:
for `β_M1 = β_π + β_Δ - β_dia`, positive diamagnetism `0 < β_dia` strictly suppresses `β_M1`
below `β_π + β_Δ`, and yields `β_M1 < α_E1` whenever `β_π + β_Δ < α_E1 + β_dia`. -/
theorem delta_paramagnetic_diamagnetic_cancellation {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {alphaE betaM betaPi betaDelta betaDia : R}
    (hbeta : betaM = betaPi + betaDelta - betaDia)
    (hdia : 0 < betaDia) :
    (betaM < betaPi + betaDelta) ∧
      (betaPi + betaDelta < alphaE + betaDia → betaM < alphaE) := by
  constructor
  · linarith
  · intro hlt
    linarith

/-- Exact forward spin polarizability `γ_0` sign-flip criterion from `Δ(1232)` M1 pole over
any strict ordered ring: given `Δ_M * γ_0^{(Δ)} = -β_Δ` and `γ_0 = γ_0^{(π)} + γ_0^{(Δ)}`
with `0 < Δ_M`, proves `γ_0 < 0 ↔ Δ_M * γ_0^{(π)} < β_Δ`. -/
theorem forward_spin_polarizability_delta_sign_flip {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {DeltaM betaDelta gamma0Pi gamma0Delta gamma0 : R}
    (hD : 0 < DeltaM)
    (hpol : DeltaM * gamma0Delta = -betaDelta)
    (hsum : gamma0 = gamma0Pi + gamma0Delta) :
    (DeltaM * (gamma0 - gamma0Pi) = -betaDelta) ∧
      (gamma0 < 0 ↔ DeltaM * gamma0Pi < betaDelta) := by
  have hcl : DeltaM * (gamma0 - gamma0Pi) = -betaDelta := by
    linear_combination DeltaM * hsum + hpol
  refine ⟨hcl, ?_⟩
  have hprod : DeltaM * gamma0 = DeltaM * gamma0Pi - betaDelta := by
    linear_combination hcl
  constructor
  · intro hneg
    have hmul : DeltaM * gamma0 < DeltaM * 0 := mul_lt_mul_of_pos_left hneg hD
    rw [mul_zero] at hmul
    linarith
  · intro hlt
    have hneg_prod : DeltaM * gamma0 < DeltaM * 0 := by
      rw [mul_zero]
      linarith
    exact (mul_lt_mul_iff_right₀ hD).mp hneg_prod

end ChiralPionAndDelta

/-! ### §3. Exact Cleared Low-Energy Thomson-to-Rayleigh Compton Angular Separation -/

section ComptonCrossSection

/-- Exact cleared low-energy Compton scattering interference identity over any commutative ring:
with `c = cos θ`, the Rayleigh–Thomson interference polynomial
`I(c) = (α_E1 + β_M1)(1 + c)² + (α_E1 - β_M1)(1 - c)²` satisfies:
1. `I(c) = 2 α_E1 (1 + c²) + 4 β_M1 c` identically for all `c`,
2. Forward (`c = 1`): `I(1) = 4 (α_E1 + β_M1)` (isolates Baldin sum!),
3. Backward (`c = -1`): `I(-1) = 4 (α_E1 - β_M1)` (isolates backward difference!),
4. Orthogonal (`c = 0`): `I(0) = 2 α_E1` (isolates pure electric polarizability!). -/
theorem compton_low_energy_angular_separation {R : Type*} [CommRing R]
    (alphaE betaM c : R) :
    let I := fun x : R => (alphaE + betaM) * (1 + x) ^ 2 + (alphaE - betaM) * (1 - x) ^ 2
    (I c = 2 * alphaE * (1 + c ^ 2) + 4 * betaM * c) ∧
      (I 1 = 4 * (alphaE + betaM)) ∧
      (I (-1) = 4 * (alphaE - betaM)) ∧
      (I 0 = 2 * alphaE) := by
  refine ⟨by ring, by ring, by ring, by ring⟩

end ComptonCrossSection

/-! ### §4. Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) -/

/-- Explicit zero-global-instance premise quarantining Tier-2 dispersive Baldin photoabsorption
integral `I_Baldin = (1/(2π²)) ∫ σ_tot(ω)/ω² dω` from exact forward/backward Compton algebra. -/
class BaldinDispersiveIntegralPremise (R : Type*) [CommRing R] where
  alphaE : R
  betaM : R
  Sfwd : R
  Sbwd : R
  hfwd : alphaE + betaM = Sfwd
  hbwd : alphaE - betaM = Sbwd

/-- Explicit zero-global-instance premise quarantining Tier-2 `Δ(1232)` M1 transition coupling
`μ_{NΔ} / b_1` from exact paramagnetic-pole and spin-polarizability algebra. -/
class DeltaM1TransitionCouplingPremise (R : Type*) [CommRing R] where
  DeltaM : R
  betaDelta : R
  gamma0Pi : R
  gamma0Delta : R
  gamma0 : R
  hpol : DeltaM * gamma0Delta = -betaDelta
  hsum : gamma0 = gamma0Pi + gamma0Delta

/-- Explicit zero-global-instance premise quarantining Tier-2 NLO chiral core loops (`O(p^4)`
and `πΔ` loops) from leading-order `10 : 1` BKM pion-cloud algebra. -/
class NLOChiralCoreLoopPremise (R : Type*) [CommRing R] where
  piVal : R
  fpi : R
  mpi : R
  alphaEM : R
  gA : R
  alphaPi : R
  betaPi : R
  ha : 96 * piVal * fpi ^ 2 * mpi * alphaPi = 5 * alphaEM * gA ^ 2
  hb : 192 * piVal * fpi ^ 2 * mpi * betaPi = alphaEM * gA ^ 2

/-- Packaging theorem: any `BaldinDispersiveIntegralPremise` and `NLOChiralCoreLoopPremise`
automatically satisfy exact Baldin forward/backward inversion and the cleared `10 : 1` BKM
pion-cloud identity. -/
theorem mission16_polarizability_premise_closure {R : Type*} [CommRing R]
    [Pbal : BaldinDispersiveIntegralPremise R]
    [Pnlo : NLOChiralCoreLoopPremise R] :
    (2 * Pbal.alphaE = Pbal.Sfwd + Pbal.Sbwd) ∧
      (2 * Pbal.betaM = Pbal.Sfwd - Pbal.Sbwd) ∧
      (192 * Pnlo.piVal * Pnlo.fpi ^ 2 * Pnlo.mpi * (Pnlo.alphaPi - 10 * Pnlo.betaPi) = 0) :=
  ⟨(baldin_forward_backward_separation Pbal.alphaE Pbal.betaM Pbal.Sfwd Pbal.Sbwd
      Pbal.hfwd Pbal.hbwd).1,
   (baldin_forward_backward_separation Pbal.alphaE Pbal.betaM Pbal.Sfwd Pbal.Sbwd
      Pbal.hfwd Pbal.hbwd).2,
   bkm_chiral_ten_to_one_cleared Pnlo.piVal Pnlo.fpi Pnlo.mpi Pnlo.alphaEM Pnlo.gA
      Pnlo.alphaPi Pnlo.betaPi Pnlo.ha Pnlo.hb⟩

end QOU.StandardModel.NucleonPolarizabilitiesAndBaldinSumRuleBridge
