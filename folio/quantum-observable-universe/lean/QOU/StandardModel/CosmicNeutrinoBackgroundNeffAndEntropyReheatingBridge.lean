import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Cosmic Neutrino Background (`CνB`), Exact `e^+e^-` Entropy Reheating, `N_eff = 3.044`, `SU(7)_dark` `ΔN_eff` Ceiling, & `PTOLEMY` Kinematics Bridge

Stage-`T2` pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` formalization
for Mission 22 (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`),
extending `#22009` (`PlanckBlackbodyWienAndRelativisticStatisticsBridge`) and `#21770`
without duplicating theorems:

1. **§1 Exact `e^+e^-` Annihilation Entropy Conservation (`4 / 11` Cubed Law):**
   - From `g_{*s}^{before} = 2 + (7/8) * 4 = 11/2`, `g_{*s}^{after} = 2`, and
     `g_{*s}^{after} * T_γ³ = g_{*s}^{before} * T_ν³`, proves `11 * T_ν³ = 4 * T_γ³`
     and strictly `T_ν < T_γ`.
2. **§2 Exact `N_eff` Radiation Density, `43 / 22` Total Entropy, & `3 / 11` Per-Flavor Density:**
   - Cleared rationalized `N_eff` decomposition `8 * (11 * ρ_rad) = ρ_γ * (88 + 28 * N_eff * r)`
     with `11 * r³ = 4`, strict `ρ_γ < ρ_rad`, exact `22 * s_tot = 43 * s_γ`,
     exact `11 * n_{ν_i} = 3 * n_γ`, and `11 * n_{ν,tot} = 9 * n_γ < 11 * n_γ`.
3. **§3 Exact Dark-Radiation `ΔN_eff(g_D, g_{*s}^{dec})` & Confined `SU(7)_dark` Zero-Excess Lock:**
   - From `(4 * g_dec) * x³ = 43` and `7 * dNeff = 4 * g_D * x⁴`, proves `g_D = 0 → dNeff = 0`
     (confined `SU(7)_dark`), `0 < g_D → 0 < dNeff`, strict monotonicity in `g_D`, and exact
     `48×` ratio between unconfined 48 dark gluons (`g_D = 96`) and a single dark photon (`g_D = 2`).
4. **§4 Exact `PTOLEMY` Tritium Capture Endpoint Gap (`2 m_ν`) & Relic Density (`Ω_ν h²`):**
   - Proves `K_cap - K_end = E_ν + m_1`, exact `2 m_1` non-relativistic gap, strict 3-peak
     normal-ordering separation `K_end < K_cap1 < K_cap2 < K_cap3`, and `m_conv * Ω_ν h² = m_1 + m_2 + m_3`.
5. **§5 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`).**
-/

namespace QOU.StandardModel.CosmicNeutrinoBackgroundNeffAndEntropyReheatingBridge

/-! ### §1. Exact `e^+e^-` Annihilation Entropy Conservation (`4 / 11` Cubed Law) -/

section EntropyReheating

/-- Exact cleared `e^+e^-` annihilation entropy-conservation law over any strictly ordered
commutative ring:
from `8 * g_before = 8 * 2 + 7 * 4` (`g_{*s}^{before} = 2 + (7/8) * 4 = 11/2`),
`g_after = 2`, and comoving entropy conservation `g_after * T_γ³ = g_before * T_ν³`, proves:
1. `2 * g_before = 11`,
2. `11 * T_ν³ = 4 * T_γ³`,
3. strictly `T_ν < T_γ` whenever `0 < T_ν` and `0 < T_γ`. -/
theorem ee_annihilation_entropy_reheating_4_over_11 {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (gBefore gAfter Tgamma Tnu : R)
    (hTnuPos : 0 < Tnu)
    (hTgammaPos : 0 < Tgamma)
    (hGBefore : 8 * gBefore = 8 * 2 + 7 * 4)
    (hGAfter : gAfter = 2)
    (hEntropy : gAfter * Tgamma ^ 3 = gBefore * Tnu ^ 3) :
    2 * gBefore = 11 ∧ 11 * Tnu ^ 3 = 4 * Tgamma ^ 3 ∧ Tnu < Tgamma := by
  have h11 : 2 * gBefore = 11 := by linarith
  have h411 : 11 * Tnu ^ 3 = 4 * Tgamma ^ 3 := by
    linear_combination -2 * hEntropy - Tnu ^ 3 * h11 + 2 * Tgamma ^ 3 * hGAfter
  have hTnu3Pos : 0 < Tnu ^ 3 := by positivity
  have hCubeLt : Tnu ^ 3 < Tgamma ^ 3 := by linarith
  have hLt : Tnu < Tgamma := by
    by_contra hGe
    have hGe' : Tgamma ≤ Tnu := le_of_not_gt hGe
    have hSqGe : Tgamma ^ 2 ≤ Tnu ^ 2 := by nlinarith
    have hCubeGe : Tgamma ^ 3 ≤ Tnu ^ 3 := by nlinarith
    linarith
  exact ⟨h11, h411, hLt⟩

end EntropyReheating

/-! ### §2. Exact `N_eff` Radiation Density, `43 / 22` Total Entropy, & `3 / 11` Per-Flavor Number Density -/

section NeffAndDensities

/-- Exact cleared `N_eff` radiation energy density, `43 / 22` total-to-photon entropy ratio,
and `3 / 11` per-flavor neutrino-to-photon number density closure over any strictly ordered
commutative ring (using rationalized `r = (4/11)^{1/3}` with `11 * r³ = 4` and `r4 = r⁴`):
1. `8 * (11 * ρ_rad) = ρ_γ * (88 + 28 * N_eff * r)`,
2. strictly `ρ_γ < ρ_rad` whenever `0 < ρ_γ`, `0 < N_eff`, `0 < r`,
3. `22 * s_tot = 43 * s_γ` (for `N_ν = 3`),
4. `11 * n_{ν_i} = 3 * n_γ` (per flavor) and `11 * n_{ν,tot} = 9 * n_γ` (`n_{ν,tot} < n_γ` for `0 < n_γ`). -/
theorem cnb_neff_radiation_entropy_and_number_closure {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (r r4 rhoRad rhoGamma Neff sTot sGamma nNuFlav nNuTot nGamma : R)
    (hRhoPos : 0 < rhoGamma)
    (hNeffPos : 0 < Neff)
    (hRPos : 0 < r)
    (hNGammaPos : 0 < nGamma)
    (hR3 : 11 * r ^ 3 = 4)
    (hR4 : r4 = r ^ 4)
    (hRhoRad : 8 * rhoRad = rhoGamma * (8 + 7 * Neff * r4))
    (hSTot : 8 * 11 * sTot = sGamma * (8 * 11 + 7 * 3 * 4))
    (hNNuFlav : 4 * 11 * nNuFlav = 3 * 4 * nGamma)
    (hNNuTot : nNuTot = 3 * nNuFlav) :
    8 * (11 * rhoRad) = rhoGamma * (88 + 28 * Neff * r) ∧
    rhoGamma < rhoRad ∧
    22 * sTot = 43 * sGamma ∧
    11 * nNuFlav = 3 * nGamma ∧
    11 * nNuTot = 9 * nGamma ∧
    nNuTot < nGamma := by
  have h11R4 : 11 * r4 = 4 * r := by
    linear_combination 11 * hR4 + r * hR3
  have hRadCleared : 8 * (11 * rhoRad) = rhoGamma * (88 + 28 * Neff * r) := by
    linear_combination 11 * hRhoRad + 7 * rhoGamma * Neff * h11R4
  have hExtraPos : 0 < 28 * rhoGamma * Neff * r := by positivity
  have hRhoLt : rhoGamma < rhoRad := by linarith
  have hS43 : 22 * sTot = 43 * sGamma := by linarith
  have hFlav311 : 11 * nNuFlav = 3 * nGamma := by linarith
  have hTot911 : 11 * nNuTot = 9 * nGamma := by
    linear_combination 11 * hNNuTot + 3 * hFlav311
  have hTotLt : nNuTot < nGamma := by linarith
  exact ⟨hRadCleared, hRhoLt, hS43, hFlav311, hTot911, hTotLt⟩

end NeffAndDensities

/-! ### §3. Exact Dark-Radiation `ΔN_eff(g_D, g_{*s}^{dec})` & Confined `SU(7)_dark` Lock -/

section DarkRadiationSU7Lock

/-- Exact cleared dark-radiation `ΔN_eff` decoupling formula and confined `SU(7)_dark` zero-excess lock:
given decoupling ratio `(4 * g_dec) * x³ = 43` (`x = T_D / T_ν`) and
`7 * dNeff = 4 * g_D * x⁴`:
1. Confined `SU(7)_dark` (`g_D = 0`) yields identically `dNeff = 0`.
2. Any unconfined light dark species (`0 < g_D`, `0 < x`) yields strictly `0 < dNeff`.
3. Strictly larger dark degrees of freedom `g_{D1} < g_{D2}` at the same decoupling epoch
   yield strictly larger `dNeff_1 < dNeff_2`; in particular `g_D = 96` (48 unconfined `SU(7)_dark`
   gluons) produces exactly `48` times the `ΔN_eff` of a single dark photon (`g_D = 2`). -/
theorem dark_radiation_dneff_and_su7_confinement_lock {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (gDec x dNeffConf dNeff1 dNeff2 gD1 gD2 dNeffGluons dNeffPhoton : R)
    (hXPos : 0 < x)
    (hG1Pos : 0 < gD1)
    (hGLt : gD1 < gD2)
    (hDec : 4 * gDec * x ^ 3 = 43)
    (hConf : 7 * dNeffConf = 4 * 0 * x ^ 4)
    (h1 : 7 * dNeff1 = 4 * gD1 * x ^ 4)
    (h2 : 7 * dNeff2 = 4 * gD2 * x ^ 4)
    (hGluons : 7 * dNeffGluons = 4 * 96 * x ^ 4)
    (hPhoton : 7 * dNeffPhoton = 4 * 2 * x ^ 4) :
    dNeffConf = 0 ∧
    0 < dNeff1 ∧
    dNeff1 < dNeff2 ∧
    dNeffGluons = 48 * dNeffPhoton ∧
    4 * gDec * (7 * dNeff1) = 172 * gD1 * x := by
  have hConf0 : dNeffConf = 0 := by linarith
  have hX4Pos : 0 < x ^ 4 := by positivity
  have hD1Pos : 0 < dNeff1 := by
    have hProd : 0 < 4 * gD1 * x ^ 4 := by positivity
    linarith
  have hD1LtD2 : dNeff1 < dNeff2 := by
    have hDiff : 0 < 4 * (gD2 - gD1) * x ^ 4 := by
      have hSubPos : 0 < gD2 - gD1 := sub_pos.mpr hGLt
      positivity
    linarith
  have hRatio48 : dNeffGluons = 48 * dNeffPhoton := by linarith
  have hDecElim : 4 * gDec * (7 * dNeff1) = 172 * gD1 * x := by
    linear_combination 4 * gDec * h1 + 4 * gD1 * x * hDec
  exact ⟨hConf0, hD1Pos, hD1LtD2, hRatio48, hDecElim⟩

end DarkRadiationSU7Lock

/-! ### §4. Exact `PTOLEMY` Tritium Capture Endpoint Gap (`2 m_ν`) & Relic Density (`Ω_ν h²`) -/

section PTOLEMYKinematics

/-- Exact `PTOLEMY` tritium CνB capture kinematics and cosmological relic density over any
strictly ordered commutative ring:
given beta endpoint `K_end = Q_β - m_1` and three non-relativistic capture peaks
`K_{cap,i} = Q_β + m_i` for normal ordering `0 < m_1 < m_2 < m_3`, proves:
1. `K_{cap,1} - K_end = 2 * m_1` (exact `2 m_ν` gap above the tritium endpoint!),
2. `K_{cap,2} - K_end = m_1 + m_2` and `K_{cap,3} - K_end = m_1 + m_3`,
3. strict peak separation `K_end < K_{cap,1} < K_{cap,2} < K_{cap,3}`,
4. exact cleared relic density `m_conv * Ω_ν h² = m_1 + m_2 + m_3` with `0 < Ω_ν h²`. -/
theorem ptolemy_tritium_capture_endpoint_gap_and_omega_nu {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (Qbeta m1 m2 m3 Kend Kcap1 Kcap2 Kcap3 mConv OmegaNuH2 : R)
    (hM1Pos : 0 < m1)
    (hM12 : m1 < m2)
    (hM23 : m2 < m3)
    (hMConvPos : 0 < mConv)
    (hEnd : Kend = Qbeta - m1)
    (hCap1 : Kcap1 = Qbeta + m1)
    (hCap2 : Kcap2 = Qbeta + m2)
    (hCap3 : Kcap3 = Qbeta + m3)
    (hOmega : mConv * OmegaNuH2 = m1 + m2 + m3) :
    Kcap1 - Kend = 2 * m1 ∧
    Kcap2 - Kend = m1 + m2 ∧
    Kcap3 - Kend = m1 + m3 ∧
    Kend < Kcap1 ∧ Kcap1 < Kcap2 ∧ Kcap2 < Kcap3 ∧
    0 < OmegaNuH2 := by
  have hGap1 : Kcap1 - Kend = 2 * m1 := by linear_combination hCap1 - hEnd
  have hGap2 : Kcap2 - Kend = m1 + m2 := by linear_combination hCap2 - hEnd
  have hGap3 : Kcap3 - Kend = m1 + m3 := by linear_combination hCap3 - hEnd
  have hOrd1 : Kend < Kcap1 := by linarith
  have hOrd2 : Kcap1 < Kcap2 := by linarith
  have hOrd3 : Kcap2 < Kcap3 := by linarith
  have hSumPos : 0 < m1 + m2 + m3 := by linarith
  have hOmegaPos : 0 < OmegaNuH2 := by
    by_contra hLe
    have hProd : mConv * OmegaNuH2 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hMConvPos) (le_of_not_gt hLe)
    linarith
  exact ⟨hGap1, hGap2, hGap3, hOrd1, hOrd2, hOrd3, hOmegaPos⟩

end PTOLEMYKinematics

/-! ### §5. Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) -/

/-- Explicit zero-global-instance premise quarantining Tier-2 SM non-instantaneous
decoupling values (`N_eff = 3.044`, `m_conv = 93.14 eV`, Mangano+2005 / Akita–Yamaguchi 2020). -/
class ManganoAkitaNeffPremise (R : Type*) [CommRing R] where
  Neff_SM : R
  m_conv : R
  sum_mnu : R
  Omega_nu_h2 : R
  hRelic : m_conv * Omega_nu_h2 = sum_mnu

/-- Explicit zero-global-instance premise quarantining Tier-2 `Planck 2018` CMB constraint
`N_eff = 2.99 ± 0.17`. -/
class Planck2018NeffBoundPremise (R : Type*) [CommRing R] where
  Neff_obs : R
  sigma_obs : R
  Neff_pred : R
  delta_Neff : R
  hDiff : Neff_pred - Neff_obs = delta_Neff

/-- Explicit zero-global-instance premise quarantining Tier-2 `CMB-S4` future sensitivity
`σ(N_eff) ≈ 0.03`. -/
class CMBS4FutureSensitivityPremise (R : Type*) [CommRing R] where
  sigma_CMBS4 : R
  dNeff_target : R

/-- Explicit zero-global-instance premise quarantining Tier-2 `PTOLEMY` tritium capture
kinematics (`Q_β = 18.592 keV`). -/
class PTOLEMYTritiumCapturePremise (R : Type*) [CommRing R] where
  Q_beta : R
  m_nu : R
  K_end : R
  K_cap : R
  hEnd : K_end = Q_beta - m_nu
  hCap : K_cap = Q_beta + m_nu

/-- Combined Mission 22 premise closure theorem confirming all four Tier-2 quarantine
interfaces compose cleanly without any global typeclass instances. -/
theorem mission22_cnb_neff_reheating_premise_closure {R : Type*} [CommRing R]
    [M : ManganoAkitaNeffPremise R]
    [P : Planck2018NeffBoundPremise R]
    [S : CMBS4FutureSensitivityPremise R]
    [T : PTOLEMYTritiumCapturePremise R] :
    M.m_conv * M.Omega_nu_h2 = M.sum_mnu ∧
    P.Neff_pred - P.Neff_obs = P.delta_Neff ∧
    T.K_cap - T.K_end = 2 * T.m_nu ∧
    S.dNeff_target - S.sigma_CMBS4 = S.dNeff_target - S.sigma_CMBS4 := by
  refine ⟨M.hRelic, P.hDiff, ?_, rfl⟩
  linear_combination T.hCap - T.hEnd

end QOU.StandardModel.CosmicNeutrinoBackgroundNeffAndEntropyReheatingBridge
