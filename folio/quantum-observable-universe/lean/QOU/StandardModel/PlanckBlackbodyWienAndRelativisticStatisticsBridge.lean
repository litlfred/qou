import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Quantum Blackbody Thermodynamics: Stefan–Boltzmann `π² / 60`, Wien Peak Asymmetry, & Relativistic Fermi/Bose `7 / 8` and `3 / 4` Ratios

Stage-`T2` pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` formalization
for Mission 21 (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`),
cleanly extending landed `BlackbodyStefanBoltzmannWienAndCMBBridge` without duplicating theorems:

1. **§1 Exact Stefan–Boltzmann & Radiation-Pressure Equation of State:**
   - Cleared identities `60 ℏ³ c² σ_SB = π² k_B⁴`, `c u_rad = 4 σ_SB T⁴`, `3 P_rad = u_rad`,
     and `3 T s_rad = 4 u_rad` yielding `15 ℏ³ c³ u_rad = π² k_B⁴ T⁴`,
     `45 ℏ³ c³ P_rad = π² k_B⁴ T⁴`, `3 c T s_rad = 16 σ_SB T⁴`, and Euler's `μ = 0`
     thermodynamic identity `T s_rad = u_rad + P_rad`.
2. **§2 Exact Relativistic Fermi–Dirac vs. Bose–Einstein `7 / 8` & `3 / 4` Ratios:**
   - From alternating-Dirichlet identities `8 η_4 = 7 ζ_4` (`1 - 2^{-3}`) and
     `4 η_3 = 3 ζ_3` (`1 - 2^{-2}`), proves per-dof `8 u_F = 7 u_B`, `8 s_F = 7 s_B`,
     `4 n_F = 3 n_B`, and exact `7/6` fermion entropy-per-particle amplification
     `6 (s_F n_B) = 7 (s_B n_F)`.
3. **§3 Exact Wien Wavelength vs. Frequency Peak Separation & Photon Entropy-Per-Particle Bounds:**
   - Cleared Wien equations `(x_λ - 5) e^{x_λ} + 5 = 0` (`4 < x_λ < 5`) vs
     `(x_ν - 3) e^{x_ν} + 3 = 0` (`2 < x_ν < 3`), proving strictly `x_ν < x_λ`,
     `x_λ (λ_max ν_max) = x_ν c`, and `λ_max ν_max < c` (`λ_max ν_max / c ≠ 1`).
   - Exact cleared photon & fermion entropy-per-particle bounds `7 < 2 r_γ` (`r_γ > 7/2`),
     `6 r_F = 7 r_γ`, and `r_γ < r_F`.
4. **§4 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`).**
-/

namespace QOU.StandardModel.PlanckBlackbodyWienAndRelativisticStatisticsBridge

/-! ### §1. Exact Stefan–Boltzmann & Radiation-Pressure Equation of State -/

section StefanBoltzmannEOS

/-- Exact cleared Stefan–Boltzmann radiation equation of state and zero-chemical-potential
Euler entropy identity over any commutative ring:
from `60 ℏ³ c² σ_SB = π² k_B⁴`, `c u_rad = 4 σ_SB T⁴`, `3 P_rad = u_rad`, and `3 T s_rad = 4 u_rad`,
proves:
1. `15 ℏ³ c³ u_rad = π² k_B⁴ T⁴`,
2. `45 ℏ³ c³ P_rad = π² k_B⁴ T⁴`,
3. `3 c T s_rad = 16 σ_SB T⁴`,
4. `3 (T s_rad - u_rad - P_rad) = 0` (and `T s_rad = u_rad + P_rad` over any strictly ordered ring). -/
theorem stefan_boltzmann_radiation_eos_and_entropy_cleared {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (hbar c sigmaSB pi_c kB T uRad PRad sRad : R)
    (hSB : 60 * hbar ^ 3 * c ^ 2 * sigmaSB = pi_c ^ 2 * kB ^ 4)
    (hU : c * uRad = 4 * sigmaSB * T ^ 4)
    (hP : 3 * PRad = uRad)
    (hS : 3 * T * sRad = 4 * uRad) :
    15 * hbar ^ 3 * c ^ 3 * uRad = pi_c ^ 2 * kB ^ 4 * T ^ 4 ∧
    45 * hbar ^ 3 * c ^ 3 * PRad = pi_c ^ 2 * kB ^ 4 * T ^ 4 ∧
    3 * c * T * sRad = 16 * sigmaSB * T ^ 4 ∧
    T * sRad = uRad + PRad := by
  have hUEq : 15 * hbar ^ 3 * c ^ 3 * uRad = pi_c ^ 2 * kB ^ 4 * T ^ 4 := by
    linear_combination 15 * hbar ^ 3 * c ^ 2 * hU + T ^ 4 * hSB
  have hPEq : 45 * hbar ^ 3 * c ^ 3 * PRad = pi_c ^ 2 * kB ^ 4 * T ^ 4 := by
    linear_combination 15 * hbar ^ 3 * c ^ 3 * hP + hUEq
  have hSEq : 3 * c * T * sRad = 16 * sigmaSB * T ^ 4 := by
    linear_combination c * hS + 4 * hU
  have hEuler3 : 3 * (T * sRad) = 3 * (uRad + PRad) := by
    linear_combination hS - hP
  have hEuler : T * sRad = uRad + PRad := by linarith
  exact ⟨hUEq, hPEq, hSEq, hEuler⟩

end StefanBoltzmannEOS

/-! ### §2. Exact Relativistic Fermi–Dirac vs. Bose–Einstein `7 / 8` & `3 / 4` Ratios -/

section RelativisticFermiBose

/-- Exact cleared relativistic Fermi–Dirac vs. Bose–Einstein energy (`7/8`), entropy (`7/8`),
number (`3/4`), and entropy-per-particle (`7/6`) ratios from alternating-Dirichlet identities
`8 η_4 = 7 ζ_4` and `4 η_3 = 3 ζ_3` (per internal spin/helicity degree of freedom):
proves `8 u_F = 7 u_B`, `8 s_F = 7 s_B`, `4 n_F = 3 n_B`, and `6 (s_F n_B) = 7 (s_B n_F)`. -/
theorem fermi_bose_dirichlet_seven_eighths_and_three_fourths {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (zeta4 eta4 zeta3 eta3 C_u C_n T uB uF nB nF sB sF : R)
    (hTPos : 0 < T)
    (hEta4 : 8 * eta4 = 7 * zeta4)
    (hEta3 : 4 * eta3 = 3 * zeta3)
    (huB : uB = C_u * zeta4)
    (huF : uF = C_u * eta4)
    (hnB : nB = C_n * zeta3)
    (hnF : nF = C_n * eta3)
    (hsB : 3 * T * sB = 4 * uB)
    (hsF : 3 * T * sF = 4 * uF) :
    8 * uF = 7 * uB ∧
    8 * sF = 7 * sB ∧
    4 * nF = 3 * nB ∧
    6 * (sF * nB) = 7 * (sB * nF) := by
  have hUF : 8 * uF = 7 * uB := by
    linear_combination 8 * huF - 7 * huB + C_u * hEta4
  have hNF : 4 * nF = 3 * nB := by
    linear_combination 4 * hnF - 3 * hnB + C_n * hEta3
  have hSF_T : 3 * T * (8 * sF - 7 * sB) = 0 := by
    linear_combination 8 * hsF - 7 * hsB + 4 * hUF
  have h3TPos : 0 < 3 * T := by linarith
  have hSF : 8 * sF = 7 * sB := by
    rcases mul_eq_zero.mp hSF_T with h0 | h0
    · linarith
    · linarith
  have hRatio24 : 4 * (6 * (sF * nB) - 7 * (sB * nF)) = 0 := by
    linear_combination 3 * nB * hSF - 7 * sB * hNF
  have hRatio : 6 * (sF * nB) = 7 * (sB * nF) := by linarith
  exact ⟨hUF, hSF, hNF, hRatio⟩

end RelativisticFermiBose

/-! ### §3. Exact Wien Wavelength vs. Frequency Peak Separation & Photon Entropy-Per-Particle Bounds -/

section WienAndPhotonEntropy

/-- Exact Wien wavelength-vs-frequency peak strict asymmetry over any strictly ordered
commutative ring:
from the bracketed transcendental Wien roots `2 < x_ν < 3 < 4 < x_λ < 5` satisfying
`(x_λ - 5) e^{x_λ} + 5 = 0` and `(x_ν - 3) e^{x_ν} + 3 = 0`, together with
`λ_max * x_λ * k_B * T = h * c` and `h * ν_max = x_ν * k_B * T`, proves:
1. `x_ν < x_λ`,
2. `x_λ * (λ_max * ν_max) = x_ν * c` (for `0 < h` and `0 < k_B * T`),
3. strictly `λ_max * ν_max < c` (`λ_max ν_max / c = x_ν / x_λ < 1`, never `1`!). -/
theorem wien_wavelength_vs_frequency_peak_strict_asymmetry {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (xLam xNu eLam eNu lamMax nuMax h c kB T : R)
    (hHPos : 0 < h)
    (hCPos : 0 < c)
    (hKBTPos : 0 < kB * T)
    (hXNuBounds : 2 < xNu ∧ xNu < 3)
    (hXLamBounds : 4 < xLam ∧ xLam < 5)
    (hWienLam : (xLam - 5) * eLam + 5 = 0)
    (hWienNu : (xNu - 3) * eNu + 3 = 0)
    (hLamPeak : lamMax * xLam * (kB * T) = h * c)
    (hNuPeak : h * nuMax = xNu * (kB * T)) :
    xNu < xLam ∧
    xLam * (lamMax * nuMax) = xNu * c ∧
    lamMax * nuMax < c ∧
    5 = (5 - xLam) * eLam ∧
    3 = (3 - xNu) * eNu := by
  have hOrder : xNu < xLam := by linarith [hXNuBounds.2, hXLamBounds.1]
  have hXLamPos : 0 < xLam := by linarith [hXLamBounds.1]
  have hProdCleared : h * (kB * T) * (xLam * (lamMax * nuMax) - xNu * c) = 0 := by
    linear_combination h * nuMax * hLamPeak + h * c * hNuPeak
  have hHkBTPos : 0 < h * (kB * T) := mul_pos hHPos hKBTPos
  have hLock : xLam * (lamMax * nuMax) = xNu * c := by
    rcases mul_eq_zero.mp hProdCleared with h0 | h0
    · linarith
    · linarith
  have hStrictLt : lamMax * nuMax < c := by
    have hXNuCLt : xNu * c < xLam * c := mul_lt_mul_of_pos_right hOrder hCPos
    by_contra hGe
    have hGe' : c ≤ lamMax * nuMax := le_of_not_gt hGe
    have hMulGe : xLam * c ≤ xLam * (lamMax * nuMax) :=
      mul_le_mul_of_nonneg_left hGe' (le_of_lt hXLamPos)
    linarith
  have hLamEq : 5 = (5 - xLam) * eLam := by linear_combination hWienLam
  have hNuEq : 3 = (3 - xNu) * eNu := by linear_combination hWienNu
  exact ⟨hOrder, hLock, hStrictLt, hLamEq, hNuEq⟩

/-- Exact cleared photon (`s_γ / (k_B n_γ) = 2 π⁴ / (45 ζ(3))`) and relativistic fermion
(`s_F / (k_B n_F) = 7 π⁴ / (135 ζ(3))`) entropy-per-particle bounds:
from `45 ζ_3 r_γ = 2 π⁴`, `135 ζ_3 r_F = 7 π⁴`, `0 < ζ_3`, and `315 ζ_3 < 4 π⁴`,
proves `7 < 2 r_γ` (`r_γ > 7/2 = 3.5`), `6 r_F = 7 r_γ`, and strictly `r_γ < r_F`. -/
theorem photon_and_fermion_entropy_per_particle_bounds {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    (zeta3 pi4 rGamma rFerm : R)
    (hZetaPos : 0 < zeta3)
    (hPi4Bound : 315 * zeta3 < 4 * pi4)
    (hGamma : 45 * zeta3 * rGamma = 2 * pi4)
    (hFerm : 135 * zeta3 * rFerm = 7 * pi4) :
    7 < 2 * rGamma ∧ 6 * rFerm = 7 * rGamma ∧ rGamma < rFerm := by
  have h45zPos : 0 < 45 * zeta3 := by linarith
  have hGt72 : 7 < 2 * rGamma := by
    by_contra hLe
    have hLe' : 2 * rGamma ≤ 7 := le_of_not_gt hLe
    have hMul : 45 * zeta3 * (2 * rGamma) ≤ 45 * zeta3 * 7 :=
      mul_le_mul_of_nonneg_left hLe' (le_of_lt h45zPos)
    have hEq : 45 * zeta3 * (2 * rGamma) = 4 * pi4 := by linear_combination 2 * hGamma
    linarith
  have hRatioCleared : 45 * zeta3 * (6 * rFerm - 7 * rGamma) = 0 := by
    linear_combination 2 * hFerm - 7 * hGamma
  have hRatio : 6 * rFerm = 7 * rGamma := by
    rcases mul_eq_zero.mp hRatioCleared with h0 | h0
    · linarith
    · linarith
  have hFermGt : rGamma < rFerm := by linarith
  exact ⟨hGt72, hRatio, hFermGt⟩

end WienAndPhotonEntropy

/-! ### §4. Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) -/

/-- Explicit zero-global-instance premise quarantining Tier-2 SI 2019 exact defining
thermal constants `(h, c, k_B)` and Stefan–Boltzmann `σ_SB`. -/
class SI2019ThermalConstantsPremise (R : Type*) [CommRing R] where
  hbar : R
  c : R
  kB : R
  pi_c : R
  sigmaSB : R
  hSB : 60 * hbar ^ 3 * c ^ 2 * sigmaSB = pi_c ^ 2 * kB ^ 4

/-- Explicit zero-global-instance premise quarantining Tier-2 Fixsen 2009 COBE/FIRAS
CMB temperature `T_CMB = 2.72548 ± 0.00057 K`. -/
class Fixsen2009CMBPremise (R : Type*) [CommRing R] where
  T_CMB : R
  u_CMB : R
  s_CMB : R
  hEntropy : 3 * T_CMB * s_CMB = 4 * u_CMB

/-- Explicit zero-global-instance premise quarantining Tier-2 IAU 2015 Resolution B3
nominal Solar Photosphere effective temperature `T_eff = 5772 K`. -/
class IAU2015SolarPhotospherePremise (R : Type*) [CommRing R] where
  T_sun : R
  lam_max : R
  b_lam : R
  hWien : lam_max * T_sun = b_lam

/-- Explicit zero-global-instance premise quarantining Tier-2 Planck 2018 CMB photon
number density `n_γ = 410.7 cm⁻³`. -/
class Planck2018PhotonDensityPremise (R : Type*) [CommRing R] where
  n_gamma : R
  n_fermion_single : R
  hFermiNum : 4 * n_fermion_single = 3 * n_gamma

/-- Combined Mission 21 premise closure theorem confirming all four Tier-2 quarantine
interfaces compose cleanly without any global typeclass instances. -/
theorem mission21_blackbody_relstat_premise_closure {R : Type*} [CommRing R]
    [S : SI2019ThermalConstantsPremise R]
    [C : Fixsen2009CMBPremise R]
    [I : IAU2015SolarPhotospherePremise R]
    [P : Planck2018PhotonDensityPremise R] :
    60 * S.hbar ^ 3 * S.c ^ 2 * S.sigmaSB = S.pi_c ^ 2 * S.kB ^ 4 ∧
    3 * C.T_CMB * C.s_CMB = 4 * C.u_CMB ∧
    I.lam_max * I.T_sun = I.b_lam ∧
    4 * P.n_fermion_single = 3 * P.n_gamma :=
  ⟨S.hSB, C.hEntropy, I.hWien, P.hFermiNum⟩

end QOU.StandardModel.PlanckBlackbodyWienAndRelativisticStatisticsBridge
