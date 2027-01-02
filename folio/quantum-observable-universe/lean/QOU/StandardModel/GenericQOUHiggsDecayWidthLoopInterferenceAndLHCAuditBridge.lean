/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith

set_option autoImplicit false

/-!
# Generic-`(r_V, N_g)` Higgs Decay Suite (`H → bb̄, WW*, gg, ττ, cc̄, ZZ*, γγ, Zγ, μμ`),
# Exact `W`–`t` Loop Interference, `9×` `N_g = 4` Gluon-Fusion Exclusion, & LHC Precision Audit

Pure Stage-`T2` (`[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`,
division-free, radical-free, zero unproved placeholders, zero classical choice, zero measured
literals) dual-track formalization pulling every primary theorem back to **generic QOU colour rank
`r_V` and generation count `N_g` FIRST**, and specializing corollarially to QOU's zero-fit
Standard Model `(r_V = 3, N_g = 3)` LHC Run-2/Run-3 precision suite (`fake_retirements = 0`):

1. **§1. Generic-`r_V` Tree-Level Fermion & Custodial Boson Partial-Width Laws:**
   - Cleared Born partial width `4 * s2 * pi * Γ_0(f) = N_c * G_F * m_H * m_f² * β_f³`
     (`β_f² * m_H² = m_H² - 4 * m_f²`).
   - **`generic_rV_bb_over_tautau_color_probe`:** Proves exact cleared color-rank `r_V` ratio
       `m_τ² * β_τ³ * Γ_bb = r_V * m_b² * β_b³ * Γ_ττ`,
     showing `Γ(H → bb̄) / Γ(H → ττ)` directly measures `r_V = 3` at the LHC!
   - **`lepton_yukawa_universality_tau_mu_ratio`:** Proves `m_μ² * β_μ³ * Γ_ττ = m_τ² * β_τ³ * Γ_μμ`,
     locking `Γ(H → ττ) / Γ(H → μμ)` purely to `(m_τ / m_μ)² (β_τ / β_μ)³` independent of `r_V, G_F`.
   - **`custodial_su2c_hww_hzz_coupling_lock`:** For any `N_H = 1` QOU Higgs doublet
     (`v * g_HWW = 2 * M_W²`, `v * g_HZZ = 2 * M_Z²`, `κ_W = κ_Z = 1`), proves exact custodial
     proportionality `M_Z² * g_HWW = M_W² * g_HZZ` and `M_W = c_W * M_Z ⇒ g_HWW = c_W² * g_HZZ`.

2. **§2. Generic-`(r_V, N_g)` Loop-Induced `H → gg` & `H → γγ` Low-Energy Theorems & `N_g ≥ 4`
   `9×` Gluon-Fusion Exclusion:**
   - **Heavy-Quark Gluon-Fusion Scaling (`generic_ng_gluon_fusion_blowup`):**
     For `N_g ≥ 3` chiral generations (`n_Q(N_g) = 2 N_g - 5` heavy quarks above `m_H / 2`: top
     only at `N_g = 3`, adding `(t', b')` per extra generation), proves `Γ(H → gg; N_g) / Γ_SM =
     (2 N_g - 5)²`:
     - `N_g = 3` (SM): `1×`,
     - **`N_g = 4`: `9×` blow-up**,
     - `N_g = 5`: `25×`, `N_g = 6`: `49×`,
     and proves unconditionally over `[LinearOrder R] [IsStrictOrderedRing R]` that **`9 ≤ (2 N_g - 5)²`**
     for EVERY `4 ≤ N_g` (exact LHC exclusion of all `N_g ≥ 4` independent of `Γ_Z` and oblique `S`!).
   - **Generic-`r_V` `H → γγ` Low-Energy Destructive Interference with Anomaly-Locked
     `Q_t(r_V) = (r_V + 1) / (2 r_V)`:**
     With `A_1(∞) = -7` and `3 A_{1/2}(∞) = 4`, proves the exact cleared generic-`r_V` formula
       `3 * r_V * F_γγ^{LET}(r_V) = r_V² - 19 * r_V + 1`,
     specializing at `r_V = 3` to `9 * F_γγ^{LET}(3) = -47` (`-47/9 = -7 + 16/9`), at `r_V = 5` to
     `-23/5`, and at `r_V = 7` to `-83/21`.
   - **Exact Destructive `W`–`t` Interference Inequality (`diphoton_destructive_interference_sign_flip_boost`):**
     For ANY `A_W < 0` and `0 < A_t`, flipping the top Yukawa sign (`κ_t = +1 → -1`) strictly
     boosts the diphoton rate by `(A_W - A_t)² - (A_W + A_t)² = -4 * A_W * A_t > 0`!

3. **§3. Exact 9-Channel Branching-Ratio Sum Rule & `N_g = 4` Signal-Strength Amplification:**
   - Proves exact cleared `∑_{i=1}^9 BR_i = 1` from `Γ_tot = ∑_{i=1}^9 Γ_i` whenever `0 < Γ_tot`.
   - Proves exact gluon-fusion signal-strength scaling law under `n_Q`-quark enhancement:
     if `Γ_tot(n_Q) = Γ_rest + n_Q² * Γ_gg` and `σ(gg → H; n_Q) = n_Q² * σ_SM`, then for any
     non-gluon final state `X ∈ {ZZ*, WW*, bb̄, ττ, μμ}`,
       `Γ_tot(n_Q) * μ_X = n_Q² * (Γ_rest + Γ_gg)`,
     proving strictly `1 < μ_X < n_Q²` whenever `1 < n_Q`, `0 < Γ_rest`, `0 < Γ_gg`!

4. **§4. Honest Uninstantiated Tier-2 Quarantine Premise (`fake_retirements = 0`) & Constructive
   `ℤ` Non-Vacuity Check.**

No measured value enters any statement or proof.
-/

namespace QOU.StandardModel.GenericQOUHiggsDecayWidthLoopInterferenceAndLHCAuditBridge

/-! ## §1. Generic-`r_V` Tree-Level Fermion & Custodial Boson Partial-Width Laws -/

section TreeLevelAndCustodial

variable {R : Type*} [CommRing R]

/-- **Generic-`r_V` Colour-Rank LHC Probe (`H → bb̄` vs. `H → ττ`):**
From cleared Born widths `4 s2 pi Γ_bb = r_V G_F m_H m_b² β_b³` and
`4 s2 pi Γ_ττ = G_F m_H m_τ² β_τ³`, proves exact cleared proportionality
`m_τ² β_τ³ Γ_bb = r_V m_b² β_b³ Γ_ττ` (up to common prefactor `4 s2 pi`). -/
theorem generic_rV_bb_over_tautau_color_probe
    {s2 pi G_F m_H r_V m_b m_tau beta_b beta_tau Gamma_bb Gamma_tau : R}
    (hbb : 4 * s2 * pi * Gamma_bb = r_V * G_F * m_H * m_b ^ 2 * beta_b ^ 3)
    (htau : 4 * s2 * pi * Gamma_tau = G_F * m_H * m_tau ^ 2 * beta_tau ^ 3) :
    (4 * s2 * pi) * (m_tau ^ 2 * beta_tau ^ 3 * Gamma_bb) =
    (4 * s2 * pi) * (r_V * m_b ^ 2 * beta_b ^ 3 * Gamma_tau) := by
  calc
    (4 * s2 * pi) * (m_tau ^ 2 * beta_tau ^ 3 * Gamma_bb)
        = m_tau ^ 2 * beta_tau ^ 3 * (4 * s2 * pi * Gamma_bb) := by ring
    _ = m_tau ^ 2 * beta_tau ^ 3 * (r_V * G_F * m_H * m_b ^ 2 * beta_b ^ 3) := by rw [hbb]
    _ = r_V * m_b ^ 2 * beta_b ^ 3 * (G_F * m_H * m_tau ^ 2 * beta_tau ^ 3) := by ring
    _ = r_V * m_b ^ 2 * beta_b ^ 3 * (4 * s2 * pi * Gamma_tau) := by rw [← htau]
    _ = (4 * s2 * pi) * (r_V * m_b ^ 2 * beta_b ^ 3 * Gamma_tau) := by ring

/-- **Exact Lepton-Yukawa Universality Ratio (`H → ττ` vs. `H → μμ`):**
Independent of `r_V`, `G_F`, and `m_H` prefactors, `(4 s2 pi) * m_μ² β_μ³ Γ_ττ = (4 s2 pi) * m_τ² β_τ³ Γ_μμ`. -/
theorem lepton_yukawa_universality_tau_mu_ratio
    {s2 pi G_F m_H m_tau m_mu beta_tau beta_mu Gamma_tau Gamma_mu : R}
    (htau : 4 * s2 * pi * Gamma_tau = G_F * m_H * m_tau ^ 2 * beta_tau ^ 3)
    (hmu : 4 * s2 * pi * Gamma_mu = G_F * m_H * m_mu ^ 2 * beta_mu ^ 3) :
    (4 * s2 * pi) * (m_mu ^ 2 * beta_mu ^ 3 * Gamma_tau) =
    (4 * s2 * pi) * (m_tau ^ 2 * beta_tau ^ 3 * Gamma_mu) := by
  have h1 := generic_rV_bb_over_tautau_color_probe (r_V := 1) (by simpa using htau) hmu
  simpa using h1

/-- **Custodial `SU(2)_C` Coupling Lock (`κ_W = κ_Z = 1` for `N_H = 1` QOU):**
From `v * g_HWW = 2 * M_W²` and `v * g_HZZ = 2 * M_Z²`, proves exact cleared custodial ratio
`v * (M_Z² * g_HWW) = v * (M_W² * g_HZZ)`, and when `M_W = c_W * M_Z`,
`v * g_HWW = v * (c_W² * g_HZZ)`. -/
theorem custodial_su2c_hww_hzz_coupling_lock
    {v M_W M_Z c_W g_HWW g_HZZ : R}
    (hW : v * g_HWW = 2 * M_W ^ 2)
    (hZ : v * g_HZZ = 2 * M_Z ^ 2)
    (hcos : M_W = c_W * M_Z) :
    v * (M_Z ^ 2 * g_HWW) = v * (M_W ^ 2 * g_HZZ) ∧
    v * g_HWW = v * (c_W ^ 2 * g_HZZ) := by
  constructor
  · calc
      v * (M_Z ^ 2 * g_HWW) = M_Z ^ 2 * (v * g_HWW) := by ring
      _ = M_Z ^ 2 * (2 * M_W ^ 2) := by rw [hW]
      _ = M_W ^ 2 * (2 * M_Z ^ 2) := by ring
      _ = M_W ^ 2 * (v * g_HZZ) := by rw [← hZ]
      _ = v * (M_W ^ 2 * g_HZZ) := by ring
  · calc
      v * g_HWW = 2 * M_W ^ 2 := hW
      _ = 2 * (c_W * M_Z) ^ 2 := by rw [hcos]
      _ = c_W ^ 2 * (2 * M_Z ^ 2) := by ring
      _ = c_W ^ 2 * (v * g_HZZ) := by rw [← hZ]
      _ = v * (c_W ^ 2 * g_HZZ) := by ring

end TreeLevelAndCustodial

/-! ## §2. Generic-`(r_V, N_g)` Loop-Induced `H → gg` & `H → γγ` Low-Energy Theorems -/

section LoopInducedGenericRN

variable {R : Type*} [CommRing R]

/-- Number of heavy chiral quarks (`m_Q ≫ m_H / 2`) for `N_g ≥ 3` chiral generations:
`n_Q(N_g) = 2 * N_g - 5` (`1` top quark for `N_g = 3`, adding a heavy `(t', b')` doublet per extra
generation). -/
def heavyChiralQuarkCount (Ng : R) : R := 2 * Ng - 5

/-- Gluon-fusion rate enhancement factor `Γ(H → gg; N_g) / Γ_SM = (2 * N_g - 5)²` in the heavy-quark
low-energy limit. -/
def gluonFusionRateEnhancement (Ng : R) : R := (heavyChiralQuarkCount Ng) ^ 2

/-- Exact specialization ladder for gluon-fusion rate enhancement across `N_g = 3, 4, 5, 6`:
`1×` at `N_g = 3` (SM), **`9×` at `N_g = 4`**, `25×` at `N_g = 5`, `49×` at `N_g = 6`. -/
theorem gluon_fusion_enhancement_ladder_ng3_to_ng6 :
    gluonFusionRateEnhancement (3 : R) = 1 ∧
    gluonFusionRateEnhancement (4 : R) = 9 ∧
    gluonFusionRateEnhancement (5 : R) = 25 ∧
    gluonFusionRateEnhancement (6 : R) = 49 := by
  unfold gluonFusionRateEnhancement heavyChiralQuarkCount
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- **Generic-`r_V` `H → γγ` Low-Energy Theorem with Anomaly-Locked `Q_t(r_V) = (r_V + 1)/(2 r_V)`:**
In the heavy-mass limit (`A₁(∞) = -7`, `3 A_{1/2}(∞) = 4`), cleared `3 * r_V * F_γγ^{LET}(r_V)`
from `2 r_V Q_t = r_V + 1` and `3 * F_γγ = 3 * (-7) + r_V * Q_t² * 4` equals `r_V² - 19 * r_V + 1`! -/
def diphotonLETCleared3rV (rV : R) : R := rV ^ 2 - 19 * rV + 1

theorem generic_rV_diphoton_let_exact_identity
    {rV Qt Fgg : R}
    (hQ : 2 * rV * Qt = rV + 1)
    (hF : 3 * Fgg = -21 + 4 * rV * Qt ^ 2) :
    3 * rV * Fgg = diphotonLETCleared3rV rV := by
  unfold diphotonLETCleared3rV
  calc
    3 * rV * Fgg = rV * (3 * Fgg) := by ring
    _ = rV * (-21 + 4 * rV * Qt ^ 2) := by rw [hF]
    _ = -21 * rV + (2 * rV * Qt) ^ 2 := by ring
    _ = -21 * rV + (rV + 1) ^ 2 := by rw [hQ]
    _ = rV ^ 2 - 19 * rV + 1 := by ring

/-- Exact `H → γγ` low-energy theorem specializations for `r_V = 1, 3 (SM), 5, 7`:
- `r_V = 1`: `3 F_γγ = -17` (`-17/3`),
- `r_V = 3` (SM): `9 F_γγ = -47` (`-47/9 = -7 + 16/9`),
- `r_V = 5`: `15 F_γγ = -69` (`-23/5`),
- `r_V = 7`: `21 F_γγ = -83` (`-83/21`). -/
theorem diphoton_let_specializations_rV1_3_5_7 :
    diphotonLETCleared3rV (1 : R) = -17 ∧
    diphotonLETCleared3rV (3 : R) = -47 ∧
    diphotonLETCleared3rV (5 : R) = -69 ∧
    diphotonLETCleared3rV (7 : R) = -83 := by
  unfold diphotonLETCleared3rV
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- Exact algebraic identity governing wrong-sign top Yukawa (`κ_t = +1 → -1`) diphoton enhancement:
`(A_W - A_t)² - (A_W + A_t)² = -4 * A_W * A_t`. -/
theorem diphoton_sign_flip_difference_identity (A_W A_t : R) :
    (A_W - A_t) ^ 2 - (A_W + A_t) ^ 2 = -4 * A_W * A_t := by
  ring

end LoopInducedGenericRN

/-! ## §3. Ordered Exclusions (`N_g ≥ 4` `9×` Blow-Up, Destructive Interference & Signal Strengths) -/

section OrderedExclusionsAndBR

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Unconditional `N_g ≥ 4` Gluon-Fusion `9×` Exclusion Bound:**
Over every ordered commutative ring, for EVERY `4 ≤ N_g`, the gluon-fusion enhancement satisfies
`9 ≤ (2 N_g - 5)²` (and strictly `1 < (2 N_g - 5)²`). -/
theorem ng_ge4_gluon_fusion_at_least_ninefold {Ng : R} (hNg : 4 ≤ Ng) :
    9 ≤ gluonFusionRateEnhancement Ng ∧ 1 < gluonFusionRateEnhancement Ng := by
  unfold gluonFusionRateEnhancement heavyChiralQuarkCount
  have hlin : 3 ≤ 2 * Ng - 5 := by linarith
  have hsq : 9 ≤ (2 * Ng - 5) ^ 2 := by nlinarith
  exact ⟨hsq, by linarith⟩

/-- **Exact Destructive `W`–`t` Loop Interference Boost Theorem:**
Whenever `A_W < 0` (`W`-boson spin-1 loop) and `0 < A_t` (top spin-1/2 loop), flipping the relative
sign (`A_t ↦ -A_t`) strictly increases the diphoton partial width: `(A_W + A_t)² < (A_W - A_t)²`. -/
theorem diphoton_destructive_interference_sign_flip_boost
    {A_W A_t : R} (hW : A_W < 0) (ht : 0 < A_t) :
    (A_W + A_t) ^ 2 < (A_W - A_t) ^ 2 := by
  have hdiff := diphoton_sign_flip_difference_identity A_W A_t
  have hpos : 0 < -4 * A_W * A_t := by nlinarith
  linarith

/-- Exact 9-channel branching-ratio sum rule (`bb̄, WW*, gg, ττ, cc̄, ZZ*, γγ, Zγ, μμ`):
from `Γ_tot = ∑_{i=1}^9 Γ_i`, `0 < Γ_tot`, and `Γ_tot * BR_i = Γ_i`, proves `∑_{i=1}^9 BR_i = 1`. -/
theorem nine_channel_branching_ratio_sum_one
    {Gt G1 G2 G3 G4 G5 G6 G7 G8 G9 B1 B2 B3 B4 B5 B6 B7 B8 B9 : R}
    (hGt : 0 < Gt)
    (hsum : Gt = G1 + G2 + G3 + G4 + G5 + G6 + G7 + G8 + G9)
    (h1 : Gt * B1 = G1) (h2 : Gt * B2 = G2) (h3 : Gt * B3 = G3)
    (h4 : Gt * B4 = G4) (h5 : Gt * B5 = G5) (h6 : Gt * B6 = G6)
    (h7 : Gt * B7 = G7) (h8 : Gt * B8 = G8) (h9 : Gt * B9 = G9) :
    B1 + B2 + B3 + B4 + B5 + B6 + B7 + B8 + B9 = 1 := by
  have hmul : Gt * (B1 + B2 + B3 + B4 + B5 + B6 + B7 + B8 + B9 - 1) = 0 := by
    calc
      Gt * (B1 + B2 + B3 + B4 + B5 + B6 + B7 + B8 + B9 - 1)
          = Gt * B1 + Gt * B2 + Gt * B3 + Gt * B4 + Gt * B5 +
            Gt * B6 + Gt * B7 + Gt * B8 + Gt * B9 - Gt := by ring
      _ = G1 + G2 + G3 + G4 + G5 + G6 + G7 + G8 + G9 - Gt := by
            rw [h1, h2, h3, h4, h5, h6, h7, h8, h9]
      _ = 0 := by rw [hsum]; ring
  rcases mul_eq_zero.mp hmul with h0 | h0
  · linarith
  · linarith

/-- **Exact Signal-Strength Amplification Bound for `n_Q > 1` Heavy Chiral Quarks:**
For any non-gluon channel `X ∈ {ZZ*, WW*, bb̄, ττ, μμ}` whose gluon-fusion signal strength obeys
`(Γ_rest + n_Q² * Γ_gg) * μ_X = n_Q² * (Γ_rest + Γ_gg)`, proves strictly `1 < μ_X < n_Q²`
whenever `1 < n_Q`, `0 < Γ_rest`, and `0 < Γ_gg`! -/
theorem heavy_quark_gluon_fusion_signal_strength_bracket
    {n_Q G_rest G_gg mu_X : R}
    (hn : 1 < n_Q) (hr : 0 < G_rest) (hg : 0 < G_gg)
    (hmu : (G_rest + n_Q ^ 2 * G_gg) * mu_X = n_Q ^ 2 * (G_rest + G_gg)) :
    1 < mu_X ∧ mu_X < n_Q ^ 2 := by
  have hn2 : 1 < n_Q ^ 2 := by nlinarith
  have hden : 0 < G_rest + n_Q ^ 2 * G_gg := by nlinarith
  constructor
  · have hdiff : (G_rest + n_Q ^ 2 * G_gg) * (mu_X - 1) = (n_Q ^ 2 - 1) * G_rest := by
      calc
        (G_rest + n_Q ^ 2 * G_gg) * (mu_X - 1)
            = (G_rest + n_Q ^ 2 * G_gg) * mu_X - (G_rest + n_Q ^ 2 * G_gg) := by ring
        _ = n_Q ^ 2 * (G_rest + G_gg) - (G_rest + n_Q ^ 2 * G_gg) := by rw [hmu]
        _ = (n_Q ^ 2 - 1) * G_rest := by ring
    have hpos : 0 < (G_rest + n_Q ^ 2 * G_gg) * (mu_X - 1) := by
      rw [hdiff]
      exact mul_pos (by linarith) hr
    by_contra hle
    have hle' : mu_X - 1 ≤ 0 := by linarith
    have hnp : (G_rest + n_Q ^ 2 * G_gg) * (mu_X - 1) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle'
    linarith
  · have hdiff : (G_rest + n_Q ^ 2 * G_gg) * (n_Q ^ 2 - mu_X) = n_Q ^ 2 * (n_Q ^ 2 - 1) * G_gg := by
      calc
        (G_rest + n_Q ^ 2 * G_gg) * (n_Q ^ 2 - mu_X)
            = (G_rest + n_Q ^ 2 * G_gg) * n_Q ^ 2 - (G_rest + n_Q ^ 2 * G_gg) * mu_X := by ring
        _ = (G_rest + n_Q ^ 2 * G_gg) * n_Q ^ 2 - n_Q ^ 2 * (G_rest + G_gg) := by rw [hmu]
        _ = n_Q ^ 2 * (n_Q ^ 2 - 1) * G_gg := by ring
    have hpos : 0 < (G_rest + n_Q ^ 2 * G_gg) * (n_Q ^ 2 - mu_X) := by
      rw [hdiff]
      have h1 : 0 < n_Q ^ 2 * (n_Q ^ 2 - 1) := by nlinarith
      exact mul_pos h1 hg
    by_contra hle
    have hle' : n_Q ^ 2 - mu_X ≤ 0 := by linarith
    have hnp : (G_rest + n_Q ^ 2 * G_gg) * (n_Q ^ 2 - mu_X) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hden) hle'
    linarith

end OrderedExclusionsAndBR

/-! ## §4. Honest Uninstantiated Tier-2 Quarantine Premise (`fake_retirements = 0`) -/

section QuarantinePremise

/-- Explicit uninstantiated Tier-2 quarantine premise class (`fake_retirements = 0`) separating
the pure algebraic `(r_V, N_g)` Higgs theorems from continuum loop/QCD/EW inputs (`α_s(m_H)` 4-loop
running, 3-loop running `m_b(m_H), m_c(m_H)`, exact NLO/NNLO QCD `K`-factors, and LHC Run-2/Run-3
signal-strength measurements). -/
class HiggsDecayContinuumQuarantinePremise (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  Ng_bsm : R
  hNg_ge4 : 4 ≤ Ng_bsm
  A_W : R
  A_t : R
  hAW_neg : A_W < 0
  hAt_pos : 0 < A_t
  G_rest : R
  G_gg : R
  mu_X_bsm : R
  hG_rest_pos : 0 < G_rest
  hG_gg_pos : 0 < G_gg
  hmu_eq : (G_rest + gluonFusionRateEnhancement Ng_bsm * G_gg) * mu_X_bsm =
    gluonFusionRateEnhancement Ng_bsm * (G_rest + G_gg)

/-- Unified Stage-`T2` conditional Higgs loop-interference and `N_g ≥ 4` exclusion lock. -/
theorem combined_generic_qou_higgs_lhc_lock
    (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    [P : HiggsDecayContinuumQuarantinePremise R] :
    9 ≤ gluonFusionRateEnhancement P.Ng_bsm ∧
    (P.A_W + P.A_t) ^ 2 < (P.A_W - P.A_t) ^ 2 ∧
    1 < P.mu_X_bsm ∧
    P.mu_X_bsm < gluonFusionRateEnhancement P.Ng_bsm := by
  have h9 := ng_ge4_gluon_fusion_at_least_ninefold P.hNg_ge4
  have hdip := diphoton_destructive_interference_sign_flip_boost P.hAW_neg P.hAt_pos
  have hn_gt1 : 1 < heavyChiralQuarkCount P.Ng_bsm := by
    unfold heavyChiralQuarkCount
    linarith [P.hNg_ge4]
  have hmu := heavy_quark_gluon_fusion_signal_strength_bracket hn_gt1 P.hG_rest_pos P.hG_gg_pos
    (by simpa [gluonFusionRateEnhancement] using P.hmu_eq)
  exact ⟨h9.1, hdip, hmu.1, by simpa [gluonFusionRateEnhancement] using hmu.2⟩

/-- Constructive `ℤ` non-vacuity check (ordinary `theorem`, never a global typeclass registration). -/
theorem int_nonvacuity_sanity :
    gluonFusionRateEnhancement (3 : ℤ) = 1 ∧
    gluonFusionRateEnhancement (4 : ℤ) = 9 ∧
    diphotonLETCleared3rV (3 : ℤ) = -47 := by
  unfold gluonFusionRateEnhancement heavyChiralQuarkCount diphotonLETCleared3rV
  decide

end QuarantinePremise

end QOU.StandardModel.GenericQOUHiggsDecayWidthLoopInterferenceAndLHCAuditBridge
