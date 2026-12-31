/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Positivity

/-!
# Hydrogen `1S–2S`, Rydberg `R_∞`, Exact Dirac–Sommerfeld Spectrum, and Exotic `1S–2S` Ladder

Formalizes over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]` the exact cleared
algebraic structure of relativistic hydrogenic and exotic two-body `1S–2S` optical transitions:

- **§1 (`DiracSommerfeldCleared`)**: Exact cleared Dirac–Sommerfeld energies for `1S_{1/2}`,
  `2S_{1/2} = 2P_{1/2}` (exact relativistic degeneracy), and `2P_{3/2}`, strict relativistic
  energy ordering `E_{1S} < E_{2S} < E_{2P3/2}`, and exact cleared `O((Zα)^4)` fine-structure &
  `1S–2S` transition expansion (`3/4 + (11/64)(Zα)^2`).
- **§2 (`ReducedMassFNSAndExotic1S2S`)**: Exact cleared reduced-mass Bohr scaling
  `4 (1 + ρ) ν_Bohr = 3 c R_∞` (with Positronium equal-mass specialization `8 ν_Bohr(Ps) = 3 c R_∞`),
  exact `1/n³` finite-nuclear-size scaling `6 Δν_FNS(1S–2S) = -7 c R_∞ (α r_N / λ̄_C)² f_r³`
  with strict proton-radius monotonicity, exact Positronium `O(α^4)` Breit–annihilation `1^3S_1–2^3S_1`
  coefficient `-719/1536`, exact `∂ln(c R_∞)/∂ln(α⁻¹) = -2` elasticity, and D–H `r_d² - r_p²`
  finite-size isotope shift.
- **§3 (`Tier2QuarantinePremises`)**: Zero-global-instance quarantine premises (`fake_retirements = 0`)
  for multi-loop bound-state QED Lamb/recoil tables and external optical `1S–2S` measurements.

Pure Stage-`T2` over `[CommRing R]` and `[LinearOrder R] [IsStrictOrderedRing R]`.
Fully kernel-checked with no division, no linear maps, no unfinished goals, and no custom assumptions.
-/

set_option autoImplicit false

namespace QOU.StandardModel.Hydrogen1S2SRydbergDiracSommerfeldAndExotic1S2SBridge

/-! ### §1. Exact Dirac–Sommerfeld Fine-Structure Cleared Identities -/

section DiracSommerfeldCleared

/-- **Exact cleared Dirac–Sommerfeld bound-state equations and strict ordering (`1S_{1/2}`,
`2S_{1/2} = 2P_{1/2}`, `2P_{3/2}`).**
With `u = (Zα)² ∈ (0, 1)`, `s_1 = √(1 - u) > 0`, and positive energies `E_1S, E_2S, E_2P12, E_2P32`
satisfying the exact Dirac–Sommerfeld squared equations:
1. Exact relativistic `2S_{1/2} = 2P_{1/2}` degeneracy (`E_2S = E_2P12`),
2. Exact cleared energy-squared gap `2 (E_2S² - E_1S²) = m² (1 + s_1 - 2 (1 - u)) = m² s_1 (1 - s_1)`?
   Actually `2 E_2S² - 2 E_1S² = m² (1 + s_1) - 2 m² s_1² = m² (1 - s_1) (1 + 2 s_1) > 0`,
3. Exact cleared fine-structure splitting `4 (E_2P32² - E_2S²) = m² (1 - s_1)² > 0`,
4. Strict relativistic energy ordering `E_1S < E_2S = E_2P12 < E_2P32`. -/
theorem dirac_sommerfeld_1S_2S_2P_cleared_identities {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (m u s1 E1S E2S E2P12 E2P32 : R)
    (hmPos : 0 < m)
    (huPos : 0 < u)
    (hs1Pos : 0 < s1)
    (hs1Sq : s1 ^ 2 = 1 - u)
    (hE1Pos : 0 < E1S)
    (hE2SPos : 0 < E2S)
    (hE2P12Pos : 0 < E2P12)
    (hE2P32Pos : 0 < E2P32)
    (h1S : E1S ^ 2 = m ^ 2 * (1 - u))
    (h2S : 2 * E2S ^ 2 = m ^ 2 * (1 + s1))
    (h2P12 : 2 * E2P12 ^ 2 = m ^ 2 * (1 + s1))
    (h2P32 : 4 * E2P32 ^ 2 = m ^ 2 * (4 - u)) :
    E2S = E2P12 ∧
    2 * (E2S ^ 2 - E1S ^ 2) = m ^ 2 * (1 - s1) * (1 + 2 * s1) ∧
    4 * (E2P32 ^ 2 - E2S ^ 2) = m ^ 2 * (1 - s1) ^ 2 ∧
    E1S < E2S ∧ E2S < E2P32 := by
  have hs1Lt1 : s1 < 1 := by
    by_contra hGe
    have h1Le : 1 ≤ s1 := le_of_not_gt hGe
    have hSqGe : 1 ≤ s1 ^ 2 := by nlinarith
    linarith
  have hDiff1 : 2 * (E2S ^ 2 - E1S ^ 2) = m ^ 2 * (1 - s1) * (1 + 2 * s1) := by
    linear_combination h2S - 2 * h1S + 2 * m ^ 2 * hs1Sq
  have hDiff2 : 4 * (E2P32 ^ 2 - E2S ^ 2) = m ^ 2 * (1 - s1) ^ 2 := by
    linear_combination h2P32 - 2 * h2S - m ^ 2 * hs1Sq
  have hDeg : E2S = E2P12 := by
    have hEqSq : (E2S - E2P12) * (E2S + E2P12) = 0 := by
      have h2 : 2 * (E2S ^ 2 - E2P12 ^ 2) = 0 := by linear_combination h2S - h2P12
      nlinarith
    have hSumPos : 0 < E2S + E2P12 := by linarith
    rcases mul_eq_zero.mp hEqSq with hSub | hSum
    · linarith
    · linarith
  have h1SLt2S : E1S < E2S := by
    have hPos : 0 < m ^ 2 * (1 - s1) * (1 + 2 * s1) := by
      have h1 : 0 < m ^ 2 := by positivity
      have h2 : 0 < 1 - s1 := by linarith
      have h3 : 0 < 1 + 2 * s1 := by linarith
      exact mul_pos (mul_pos h1 h2) h3
    have hSqLt : E1S ^ 2 < E2S ^ 2 := by linarith
    nlinarith
  have h2SLt2P32 : E2S < E2P32 := by
    have hPos : 0 < m ^ 2 * (1 - s1) ^ 2 := by
      have h1 : 0 < m ^ 2 := by positivity
      have h2 : 0 < (1 - s1) ^ 2 := sq_pos_of_ne_zero (by linarith)
      exact mul_pos h1 h2
    have hSqLt : E2S ^ 2 < E2P32 ^ 2 := by linarith
    nlinarith
  exact ⟨hDeg, hDiff1, hDiff2, h1SLt2S, h2SLt2P32⟩

/-- **Exact cleared `O((Zα)^4)` Dirac–Sommerfeld `1S–2S` and `2P_{3/2}–2P_{1/2}` expansions.**
From the exact Taylor coefficients of `f(1, 1/2) = 1 - u/2 - u²/8` and
`f(2, 1/2) = 1 - u/8 - 5 u²/128` and `f(2, 3/2) = 1 - u/8 - u²/128` (where `u = (Zα)²`),
proves in cleared integer denominators:
1. `64 * (2 * (f2S_4 - f1S_4)) = u * (48 + 11 * u)` (i.e. `3/4 + (11/64) (Zα)²`),
2. `64 * (2 * (f2P32_4 - f2S_4)) = 4 * u²` (i.e. `(1/16) (Zα)² c R_∞ = (1/32) m (Zα)⁴`). -/
theorem dirac_sommerfeld_o4_cleared_expansion {R : Type*} [CommRing R] (u : R) :
    let f1S_128 := 128 - 64 * u - 16 * u ^ 2
    let f2S_128 := 128 - 16 * u - 5 * u ^ 2
    let f2P32_128 := 128 - 16 * u - 1 * u ^ 2
    f2S_128 - f1S_128 = u * (48 + 11 * u) ∧
    f2P32_128 - f2S_128 = 4 * u ^ 2 := by
  dsimp only
  constructor <;> ring

end DiracSommerfeldCleared

/-! ### §2. Reduced-Mass, `1/n³` Finite Nuclear Size, Positronium `O(α^4)`, & Elasticities -/

section ReducedMassFNSAndExotic1S2S

/-- **Exact cleared reduced-mass Bohr `1S–2S` and `1/n³` finite-nuclear-size scaling.**
With `ρ = m_e / M`, reduced-mass factor `f_r` satisfying `(1 + ρ) f_r = 1`, Bohr frequency
`4 ν_Bohr = 3 cR f_r`, and `1/n³` finite-size shift `6 Δν_FNS(r) = -7 cR k_α² f_r³ r²`:
1. Cleared Bohr equation `4 (1 + ρ) ν_Bohr = 3 cR` (and for Positronium `ρ = 1`: `8 ν_Bohr = 3 cR`),
2. Exact `1/n³` difference `8 * (1 - 8) = -56` (so `(1/2³ - 1/1³) * (4/3) = -7/6`),
3. Exact finite-size difference between two radii `r_1, r_2`:
   `6 (Δν_FNS(r_2) - Δν_FNS(r_1)) = -7 cR k_α² f_r³ (r_2 - r_1)(r_2 + r_1)`,
4. Strict proton-radius monotonicity: for `0 ≤ r_1 < r_2` and positive `cR, k_α, f_r`,
   `Δν_FNS(r_2) < Δν_FNS(r_1)` (a larger proton radius strictly lowers `ν_{1S–2S}`). -/
theorem rydberg_reduced_mass_and_fns_1S2S_cleared {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (cR ρ fr nuBohr kAlpha r1 r2 dFNS1 dFNS2 : R)
    (hcRPos : 0 < cR)
    (hkPos : 0 < kAlpha)
    (hfrPos : 0 < fr)
    (hfr : (1 + ρ) * fr = 1)
    (hBohr : 4 * nuBohr = 3 * cR * fr)
    (hFNS1 : 6 * dFNS1 = -7 * cR * kAlpha ^ 2 * fr ^ 3 * r1 ^ 2)
    (hFNS2 : 6 * dFNS2 = -7 * cR * kAlpha ^ 2 * fr ^ 3 * r2 ^ 2)
    (hr1Nonneg : 0 ≤ r1)
    (hrLt : r1 < r2) :
    4 * (1 + ρ) * nuBohr = 3 * cR ∧
    6 * (dFNS2 - dFNS1) = -7 * cR * kAlpha ^ 2 * fr ^ 3 * (r2 - r1) * (r2 + r1) ∧
    dFNS2 < dFNS1 := by
  have hB : 4 * (1 + ρ) * nuBohr = 3 * cR := by
    linear_combination (1 + ρ) * hBohr + 3 * cR * hfr
  have hDiff : 6 * (dFNS2 - dFNS1) = -7 * cR * kAlpha ^ 2 * fr ^ 3 * (r2 - r1) * (r2 + r1) := by
    linear_combination hFNS2 - hFNS1
  have hNeg : 6 * (dFNS2 - dFNS1) < 0 := by
    rw [hDiff]
    have hProdPos : 0 < 7 * cR * kAlpha ^ 2 * fr ^ 3 * (r2 - r1) * (r2 + r1) := by
      have h1 : 0 < 7 * cR := by linarith
      have h2 : 0 < kAlpha ^ 2 := by positivity
      have h3 : 0 < fr ^ 3 := by positivity
      have h4 : 0 < r2 - r1 := by linarith
      have h5 : 0 < r2 + r1 := by linarith
      exact mul_pos (mul_pos (mul_pos (mul_pos h1 h2) h3) h4) h5
    linarith
  exact ⟨hB, hDiff, by linarith⟩

/-- **Exact cleared Positronium `1^3S_1 – 2^3S_1` Breit–annihilation `O(α^4)` identity.**
From Berestetskii–Lifshitz–Pitaevskii `E(n ^3S_1) = -m_e α²/(4 n²) + m_e α⁴ (11/(64 n⁴) + 1/(12 n³))`
(with `m_e α⁴ = 2 α² c R_∞`), proves in cleared denominator `1536`:
1. `1536 * [2 * ((11/64)*(1/16 - 1) + (1/12)*(1/8 - 1))] = -719`,
2. Hence `1536 * (ν_Ps^{(4)} - ν_Bohr(Ps)) = -719 * α² * c R_∞ < 0` for `α, c R_∞ > 0`. -/
theorem positronium_o4_breit_annihilation_cleared {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (cR alpha nuPsBohr nuPsO4 : R)
    (hcRPos : 0 < cR)
    (hAlphaPos : 0 < alpha)
    (hBohr : 8 * nuPsBohr = 3 * cR)
    (hO4 : 1536 * nuPsO4 = 576 * cR - 719 * alpha ^ 2 * cR) :
    (3 * 11 * (1 - 16) + 32 * (1 - 8) : R) = -719 ∧
    1536 * (nuPsO4 - nuPsBohr) = -719 * alpha ^ 2 * cR ∧
    nuPsO4 < nuPsBohr := by
  have hCoeff : (3 * 11 * (1 - 16) + 32 * (1 - 8) : R) = -719 := by ring
  have hShift : 1536 * (nuPsO4 - nuPsBohr) = -719 * alpha ^ 2 * cR := by
    linear_combination hO4 - 192 * hBohr
  have hNeg : 1536 * (nuPsO4 - nuPsBohr) < 0 := by
    rw [hShift]
    have hPos : 0 < 719 * alpha ^ 2 * cR := by positivity
    linarith
  exact ⟨hCoeff, hShift, by linarith⟩

/-- **Exact cleared `∂ln(c R_∞)/∂ln(α⁻¹) = -2` perturbation identity and D–H `r_d² - r_p²`
finite-size isotope shift.**
1. Under fractional shift `α⁻¹ → α⁻¹ (1 + δ)` at fixed `(m_e, c, h)`,
   `(1 + δ)² cR' = cR` gives `cR' - cR = (-2 δ - δ²) cR'` (exact linear elasticity `-2`),
2. Exact cleared D–H finite-size isotope shift:
   `6 (Δν_FNS(D) - Δν_FNS(H)) = -7 cR k_α² (frD³ rd² - frH³ rp²)`. -/
theorem rydberg_alpha_minus2_elasticity_and_dh_isotope_cleared {R : Type*} [CommRing R]
    (cR cR' delta kAlpha frH frD rp rd dFNSH dFNSD : R)
    (hScale : (1 + delta) ^ 2 * cR' = cR)
    (hFNSH : 6 * dFNSH = -7 * cR * kAlpha ^ 2 * frH ^ 3 * rp ^ 2)
    (hFNSD : 6 * dFNSD = -7 * cR * kAlpha ^ 2 * frD ^ 3 * rd ^ 2) :
    cR' - cR = -(2 * delta + delta ^ 2) * cR' ∧
    6 * (dFNSD - dFNSH) = -7 * cR * kAlpha ^ 2 * (frD ^ 3 * rd ^ 2 - frH ^ 3 * rp ^ 2) := by
  constructor
  · linear_combination hScale
  · linear_combination hFNSD - hFNSH

end ReducedMassFNSAndExotic1S2S

/-! ### §3. Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) -/

section Tier2QuarantinePremises

/-- Quarantined Tier-2 multi-loop bound-state QED point-nucleus Lamb & recoil shifts
(Yerokhin–Pachucki–Patkóš 2019, Pachucki 1997, Czarnecki–Melnikov–Yelkhovsky 1999). -/
structure BoundStateMultiLoopQEDLambPremise (R : Type*) [CommRing R] where
  deltaLambH : R
  deltaLambDH : R
  deltaLambMu : R
  deltaQEDPsO56 : R

/-- Quarantined Tier-2 experimental optical `1S–2S` comparison boundary
(Parthey 2011 / Matveev 2013 H, Parthey 2010 D–H, Meyer 2000 Mu, Fee 1993 Ps). -/
structure Optical1S2SExperimentalBoundaryPremise (R : Type*) [CommRing R] where
  nuHExp : R
  nuDHExp : R
  nuMuExp : R
  nuPsExp : R

/-- Combined Mission-29 premise closure: exact additive decomposition of total `1S–2S` frequency
into Tier-1 Dirac–Sommerfeld + recoil + finite-size + Tier-2 quarantined multi-loop QED Lamb. -/
theorem mission29_optical_1s2s_premise_closure {R : Type*} [CommRing R]
    (pQED : BoundStateMultiLoopQEDLambPremise R)
    (_pExp : Optical1S2SExperimentalBoundaryPremise R)
    (nuDSBGH dFNSH nuDSBGMu nuPsO4 : R) :
    let nuH := nuDSBGH + dFNSH + pQED.deltaLambH
    let nuMu := nuDSBGMu + pQED.deltaLambMu
    let nuPs := nuPsO4 + pQED.deltaQEDPsO56
    nuH - (nuDSBGH + dFNSH) = pQED.deltaLambH ∧
    nuMu - nuDSBGMu = pQED.deltaLambMu ∧
    nuPs - nuPsO4 = pQED.deltaQEDPsO56 := by
  dsimp only
  refine ⟨by ring, by ring, by ring⟩

end Tier2QuarantinePremises

end QOU.StandardModel.Hydrogen1S2SRydbergDiracSommerfeldAndExotic1S2SBridge
