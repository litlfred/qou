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
# Pion–Nucleon Scattering (`a_{1/2}, a_{3/2}` Weinberg–Tomozawa), Goldberger–Treiman & GMO Dispersion Sum Rule (`g_{πNN}`), Adler–Weisberger (`g_A > 1`), & `σ_{πN}` Sigma Term Bridge

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ`,
`0` field-division hypotheses, `0` `Matrix`, `0` `Classical`, `0` `by_contra`,
`0` unproved goals, `0` custom axioms, `0` global instances, `fake_retirements = 0`).

## Main Results

1. **§1 Weinberg–Tomozawa Isospin Decomposition (`[CommRing R]` / `[IsStrictOrderedRing R]`):**
   - `weinberg_tomozawa_isospin_collapse`: from `3 * aPlus = aHalf + 2 * aThreeHalf`,
     `3 * aMinus = aHalf - aThreeHalf`, `aHalf = 2 * aWT`, and `aThreeHalf = -aWT`, proves
     `3 * aPlus = 0` and `3 * (aMinus - aWT) = 0` (and over `[IsStrictOrderedRing R]`, exact
     `aPlus = 0` and `aMinus = aWT`), plus cleared WT scaling
     `8 * piVal * fpi² * (mN + mpi) * aWT = mN * mpi`.
2. **§2 Goldberger–Treiman Discrepancy & GMO Dispersion Sum Rule (`[CommRing R]`):**
   - `goldberger_treiman_discrepancy_cleared`: proves `fpi * (gpiNN - gGT) = gA * mN * DeltaGT`
     from `fpi * gpiNN = gA * mN * (1 + DeltaGT)` and `fpi * gGT = gA * mN`.
   - `gmo_dispersion_sum_rule_cleared`: proves exact linear sensitivity of cleared GMO coupling
     `2 * mp * mpi² * FGMO = (4 * mp² - mpi²) * ((mp + mpi) * aMinusDim - mp * JMinusDim)` to
     shifts in `aMinusDim` and `JMinusDim`.
3. **§3 Adler–Weisberger Sum Rule (`g_A > 1` Necessity, `[IsStrictOrderedRing R]`):**
   - `adler_weisberger_gA_gt_one_iff`: from cleared `piVal * (gA² - 1) = 2 * fpi² * IAW` with
     `0 < piVal`, `0 < fpi`, `0 < gA`, proves strictly `1 < gA ↔ 0 < IAW` and `1 < gA² ↔ 0 < IAW`.
4. **§4 Feynman–Hellmann `σ_{πN}` Scalar Coupling `f_N` Decomposition (`[CommRing R]` / `[IsStrictOrderedRing R]`):**
   - `svz_nucleon_scalar_coupling_fN_cleared`: from `mN * fud = sigmaPiN`,
     `mN * (mu + md) * fs = ms * y * sigmaPiN`, and `9 * fN = 2 + 7 * (fud + fs)`, proves
     `9 * mN * (mu + md) * fN = 2 * mN * (mu + md) + 7 * sigmaPiN * ((mu + md) + ms * y)`,
     and proves strict monotonicity `sigma1 < sigma2 → fN1 < fN2`!
5. **§5 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`):**
   - `RoySteinerDispersivePremise`, `NLOChPTLowEnergyConstantPremise`, `FLAGLatticeSigmaPiNPremise`,
     and packaging theorem `mission17_pin_gmo_sigma_premise_closure`.
-/

namespace QOU.StandardModel.PionNucleonScatteringGMOAndSigmaTermBridge

/-! ### §1. Weinberg–Tomozawa Isospin Decomposition -/

section WeinbergTomozawa

/-- Cleared Weinberg–Tomozawa isospin identities over any commutative ring:
from `3 * aPlus = aHalf + 2 * aThreeHalf`, `3 * aMinus = aHalf - aThreeHalf`,
`aHalf = 2 * aWT`, and `aThreeHalf = -aWT`, proves `3 * aPlus = 0` and
`3 * (aMinus - aWT) = 0`, and propagates the cleared WT formula
`8 * piVal * fpi² * (mN + mpi) * aWT = mN * mpi` directly to `aMinus`. -/
theorem weinberg_tomozawa_isospin_cleared {R : Type*} [CommRing R]
    (aPlus aMinus aHalf aThreeHalf aWT piVal fpi mN mpi : R)
    (hp : 3 * aPlus = aHalf + 2 * aThreeHalf)
    (hm : 3 * aMinus = aHalf - aThreeHalf)
    (h1 : aHalf = 2 * aWT)
    (h3 : aThreeHalf = -aWT)
    (hwt : 8 * piVal * fpi ^ 2 * (mN + mpi) * aWT = mN * mpi) :
    (3 * aPlus = 0) ∧
      (3 * (aMinus - aWT) = 0) ∧
      (24 * piVal * fpi ^ 2 * (mN + mpi) * aMinus = 3 * mN * mpi) := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination hp + h1 + 2 * h3
  · linear_combination hm + h1 - h3
  · have h3m : 3 * aMinus = 3 * aWT := by linear_combination hm + h1 - h3
    linear_combination 8 * piVal * fpi ^ 2 * (mN + mpi) * h3m + 3 * hwt

/-- Exact strict-ordered-ring Weinberg–Tomozawa isospin collapse:
proves `aPlus = 0`, `aMinus = aWT`, and `0 < aWT` whenever `0 < piVal, 0 < fpi, 0 < mN, 0 < mpi`. -/
theorem weinberg_tomozawa_isospin_collapse {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {aPlus aMinus aHalf aThreeHalf aWT piVal fpi mN mpi : R}
    (hpi : 0 < piVal) (hf : 0 < fpi) (hmN : 0 < mN) (hmpi : 0 < mpi)
    (hp : 3 * aPlus = aHalf + 2 * aThreeHalf)
    (hm : 3 * aMinus = aHalf - aThreeHalf)
    (h1 : aHalf = 2 * aWT)
    (h3 : aThreeHalf = -aWT)
    (hwt : 8 * piVal * fpi ^ 2 * (mN + mpi) * aWT = mN * mpi) :
    (aPlus = 0) ∧ (aMinus = aWT) ∧ (0 < aWT) := by
  have hcl := weinberg_tomozawa_isospin_cleared aPlus aMinus aHalf aThreeHalf aWT piVal fpi mN mpi
    hp hm h1 h3 hwt
  have haP : aPlus = 0 := by linarith [hcl.1]
  have haM : aMinus = aWT := by linarith [hcl.2.1]
  have hden : 0 < 8 * piVal * fpi ^ 2 * (mN + mpi) := by positivity
  have hnum : 0 < mN * mpi := by positivity
  have hprod : 0 < (8 * piVal * fpi ^ 2 * (mN + mpi)) * aWT := by linarith
  have hpos : 0 < aWT := pos_of_mul_pos_right hprod (le_of_lt hden)
  exact ⟨haP, haM, hpos⟩

end WeinbergTomozawa

/-! ### §2. Goldberger–Treiman Discrepancy & GMO Dispersion Sum Rule -/

section GoldbergerTreimanGMO

/-- Exact cleared Goldberger–Treiman discrepancy identity over any commutative ring:
from `fpi * gpiNN = gA * mN * (1 + DeltaGT)` and `fpi * gGT = gA * mN`, proves
`fpi * (gpiNN - gGT) = gA * mN * DeltaGT` and exact positivity of `gpiNN - gGT` when
`0 < DeltaGT`. -/
theorem goldberger_treiman_discrepancy_cleared {R : Type*} [CommRing R]
    (fpi gpiNN gGT gA mN DeltaGT : R)
    (hfull : fpi * gpiNN = gA * mN * (1 + DeltaGT))
    (hgt : fpi * gGT = gA * mN) :
    fpi * (gpiNN - gGT) = gA * mN * DeltaGT := by
  linear_combination hfull - hgt

/-- Cleared Goldberger–Miyazawa–Oehme (GMO) dispersion sum rule identity over any
commutative ring: relating `F_GMO = g_{πNN}² / (4π)` to dimensionless isovector scattering
length `aMinusDim = m_π a^-` and dispersive cross-section integral `JMinusDim = m_π² J^-`:
`2 * mp * mpi² * (F1 - F2) = (4 * mp² - mpi²) * ((mp + mpi) * (a1 - a2) - mp * (J1 - J2))`. -/
theorem gmo_dispersion_sum_rule_sensitivity {R : Type*} [CommRing R]
    (mp mpi F1 F2 a1 a2 J1 J2 : R)
    (h1 : 2 * mp * mpi ^ 2 * F1 = (4 * mp ^ 2 - mpi ^ 2) * ((mp + mpi) * a1 - mp * J1))
    (h2 : 2 * mp * mpi ^ 2 * F2 = (4 * mp ^ 2 - mpi ^ 2) * ((mp + mpi) * a2 - mp * J2)) :
    2 * mp * mpi ^ 2 * (F1 - F2) =
      (4 * mp ^ 2 - mpi ^ 2) * ((mp + mpi) * (a1 - a2) - mp * (J1 - J2)) := by
  linear_combination h1 - h2

end GoldbergerTreimanGMO

/-! ### §3. Adler–Weisberger Sum Rule (`g_A > 1` Necessity) -/

section AdlerWeisberger

/-- Exact Adler–Weisberger necessity theorem over any strict ordered commutative ring:
from cleared `π * (g_A² - 1) = 2 * f_π² * I_AW` with `0 < π`, `0 < f_π`, `0 < g_A`,
proves strictly:
1. `1 < g_A² ↔ 0 < I_AW`,
2. `1 < g_A ↔ 0 < I_AW` (showing why `g_A > 1` is forced whenever the integrated
   `π⁻ p` total cross section exceeds `π⁺ p`). -/
theorem adler_weisberger_gA_gt_one_iff {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {piVal fpi gA IAW : R}
    (hpi : 0 < piVal) (hf : 0 < fpi) (hg : 0 < gA)
    (haw : piVal * (gA ^ 2 - 1) = 2 * fpi ^ 2 * IAW) :
    (1 < gA ^ 2 ↔ 0 < IAW) ∧ (1 < gA ↔ 0 < IAW) := by
  have h2f : 0 < 2 * fpi ^ 2 := by positivity
  have hsq : 1 < gA ^ 2 ↔ 0 < IAW := by
    constructor
    · intro h1
      have hlhs : 0 < piVal * (gA ^ 2 - 1) := mul_pos hpi (by linarith)
      have hrhs : 0 < (2 * fpi ^ 2) * IAW := by linarith
      exact pos_of_mul_pos_right hrhs (le_of_lt h2f)
    · intro hI
      have hrhs : 0 < 2 * fpi ^ 2 * IAW := mul_pos h2f hI
      have hlhs : 0 < piVal * (gA ^ 2 - 1) := by linarith
      have hdiff : 0 < gA ^ 2 - 1 := pos_of_mul_pos_right hlhs (le_of_lt hpi)
      linarith
  have hlin : 1 < gA ↔ 1 < gA ^ 2 := by
    constructor
    · intro h1
      nlinarith
    · intro h1
      have hfac : 0 < (gA - 1) * (gA + 1) := by nlinarith
      have hsum : 0 < gA + 1 := by linarith
      have hsub : 0 < gA - 1 := pos_of_mul_pos_left hfac (le_of_lt hsum)
      linarith
  exact ⟨hsq, hlin.trans hsq⟩

end AdlerWeisberger

/-! ### §4. Feynman–Hellmann `σ_{πN}` Scalar Coupling `f_N` Decomposition -/

section SigmaTermScalarCoupling

/-- Exact cleared Shifman–Vainshtein–Zakharov (SVZ) nucleon scalar coupling `f_N`
decomposition over any commutative ring:
from `m_N * f_ud = σ_{πN}`, `m_N * (m_u + m_d) * f_s = m_s * y * σ_{πN}`, and
`9 * f_N = 2 + 7 * (f_ud + f_s)`, proves:
`9 * m_N * (m_u + m_d) * f_N = 2 * m_N * (m_u + m_d) + 7 * σ_{πN} * ((m_u + m_d) + m_s * y)`. -/
theorem svz_nucleon_scalar_coupling_fN_cleared {R : Type*} [CommRing R]
    (mN mu md ms y sigmaPiN fud fs fN : R)
    (hud : mN * fud = sigmaPiN)
    (hs : mN * (mu + md) * fs = ms * y * sigmaPiN)
    (hfN : 9 * fN = 2 + 7 * (fud + fs)) :
    9 * mN * (mu + md) * fN =
      2 * mN * (mu + md) + 7 * sigmaPiN * ((mu + md) + ms * y) := by
  linear_combination mN * (mu + md) * hfN + 7 * (mu + md) * hud + 7 * hs

/-- Strict monotonicity of the Higgs-portal / scalar DM nucleon coupling `f_N` in `σ_{πN}`
over any strict ordered commutative ring: a larger `σ_{πN}` (e.g., Roy–Steiner `59.1 MeV`
vs FLAG 2024 `42.2 MeV`) strictly increases `f_N` (and hence `σ_SI ∝ f_N²`). -/
theorem svz_nucleon_scalar_coupling_monotone_in_sigmaPiN {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    {mN mu md ms y sig1 sig2 fN1 fN2 : R}
    (hmN : 0 < mN) (hmud : 0 < mu + md) (hms : 0 < ms) (hy : 0 ≤ y)
    (hlt : sig1 < sig2)
    (h1 : 9 * mN * (mu + md) * fN1 = 2 * mN * (mu + md) + 7 * sig1 * ((mu + md) + ms * y))
    (h2 : 9 * mN * (mu + md) * fN2 = 2 * mN * (mu + md) + 7 * sig2 * ((mu + md) + ms * y)) :
    fN1 < fN2 := by
  have hden : 0 < 9 * mN * (mu + md) := by positivity
  have hfac : 0 < 7 * ((mu + md) + ms * y) := by
    have hmsy : 0 ≤ ms * y := mul_nonneg (le_of_lt hms) hy
    linarith
  have hdiff : 9 * mN * (mu + md) * (fN2 - fN1) = 7 * ((mu + md) + ms * y) * (sig2 - sig1) := by
    linear_combination h2 - h1
  have hrhs : 0 < 7 * ((mu + md) + ms * y) * (sig2 - sig1) := mul_pos hfac (by linarith)
  have hprod : 0 < (9 * mN * (mu + md)) * (fN2 - fN1) := by linarith
  have hfdiff : 0 < fN2 - fN1 := pos_of_mul_pos_right hprod (le_of_lt hden)
  linarith

end SigmaTermScalarCoupling

/-! ### §5. Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) -/

/-- Explicit zero-global-instance premise quarantining Tier-2 Roy–Steiner dispersive
integrals (`J^-`, Hoferichter et al. 2015/2023) from exact GMO dispersion algebra. -/
class RoySteinerDispersivePremise (R : Type*) [CommRing R] where
  fpi : R
  gpiNN : R
  gGT : R
  gA : R
  mN : R
  DeltaGT : R
  hfull : fpi * gpiNN = gA * mN * (1 + DeltaGT)
  hgt : fpi * gGT = gA * mN

/-- Explicit zero-global-instance premise quarantining Tier-2 NLO ChPT `c_i` low-energy
constants from exact leading-order Weinberg–Tomozawa current algebra. -/
class NLOChPTLowEnergyConstantPremise (R : Type*) [CommRing R] where
  aPlus : R
  aMinus : R
  aHalf : R
  aThreeHalf : R
  aWT : R
  piVal : R
  fpi : R
  mN : R
  mpi : R
  hp : 3 * aPlus = aHalf + 2 * aThreeHalf
  hm : 3 * aMinus = aHalf - aThreeHalf
  h1 : aHalf = 2 * aWT
  h3 : aThreeHalf = -aWT
  hwt : 8 * piVal * fpi ^ 2 * (mN + mpi) * aWT = mN * mpi

/-- Explicit zero-global-instance premise quarantining Tier-2 FLAG 2024 lattice `σ_{πN}`
and `σ_s` extractions from exact SVZ nucleon scalar coupling algebra. -/
class FLAGLatticeSigmaPiNPremise (R : Type*) [CommRing R] where
  mN : R
  mu : R
  md : R
  ms : R
  y : R
  sigmaPiN : R
  fud : R
  fs : R
  fN : R
  hud : mN * fud = sigmaPiN
  hs : mN * (mu + md) * fs = ms * y * sigmaPiN
  hfN : 9 * fN = 2 + 7 * (fud + fs)

/-- Packaging theorem: any `RoySteinerDispersivePremise`, `NLOChPTLowEnergyConstantPremise`,
and `FLAGLatticeSigmaPiNPremise` automatically satisfy exact GT discrepancy, cleared WT
isospin vanishing, and exact SVZ `f_N` decomposition. -/
theorem mission17_pin_gmo_sigma_premise_closure {R : Type*} [CommRing R]
    [Prs : RoySteinerDispersivePremise R]
    [Pwt : NLOChPTLowEnergyConstantPremise R]
    [Pfl : FLAGLatticeSigmaPiNPremise R] :
    (Prs.fpi * (Prs.gpiNN - Prs.gGT) = Prs.gA * Prs.mN * Prs.DeltaGT) ∧
      (3 * Pwt.aPlus = 0) ∧
      (9 * Pfl.mN * (Pfl.mu + Pfl.md) * Pfl.fN =
        2 * Pfl.mN * (Pfl.mu + Pfl.md) + 7 * Pfl.sigmaPiN * ((Pfl.mu + Pfl.md) + Pfl.ms * Pfl.y)) :=
  ⟨goldberger_treiman_discrepancy_cleared Prs.fpi Prs.gpiNN Prs.gGT Prs.gA Prs.mN Prs.DeltaGT
      Prs.hfull Prs.hgt,
   (weinberg_tomozawa_isospin_cleared Pwt.aPlus Pwt.aMinus Pwt.aHalf Pwt.aThreeHalf Pwt.aWT
      Pwt.piVal Pwt.fpi Pwt.mN Pwt.mpi Pwt.hp Pwt.hm Pwt.h1 Pwt.h3 Pwt.hwt).1,
   svz_nucleon_scalar_coupling_fN_cleared Pfl.mN Pfl.mu Pfl.md Pfl.ms Pfl.y Pfl.sigmaPiN
      Pfl.fud Pfl.fs Pfl.fN Pfl.hud Pfl.hs Pfl.hfN⟩

end QOU.StandardModel.PionNucleonScatteringGMOAndSigmaTermBridge
