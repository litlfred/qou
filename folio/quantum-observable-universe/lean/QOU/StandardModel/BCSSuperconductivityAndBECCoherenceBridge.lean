import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Macroscopic Quantum Coherence: BCS Superconductivity Universal Ratios, Ideal 3D BEC Threshold, & `U(1)` Fluxoid / London Bridge

Stage-`T2` pure `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]` formalization
for Mission 20 (`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`),
cleanly extending landed `BCSSuperconductivityAndAbrikosovBridge` and
`BECFermiGasPauliLandauAndLorenzBridge` without duplicating theorems:

1. **§1 Exact `BCS` Specific-Heat Jump, Weak-Coupling Gap, Condensation Energy, & Isotope Effect:**
   - Cleared specific-heat jump sandwich `7 * ζ_3 * r = 12 ∧ 8 < 7 * ζ_3 < 12 → 1 < r ∧ 2 * r < 3`
     (`1 < ΔC/C_n < 3/2`).
   - Exact `π`-free condensation-energy identity `4 * e^{2γ_E} * E_cond = 3 * γ_S * T_c²`,
     SI critical-field lock `2 * e^{2γ_E} * B_c(0)² = 3 * μ_0 * γ_S * T_c²`,
     and CGS Tinkham lock `e^{2γ_E} * H_c(0)² = 6 * π * γ_S * T_c²`.
   - Exact isotope-effect strict mass suppression `T_{c1}² * M_1 = C ∧ T_{c2}² * M_2 = C ∧ M_1 < M_2 → T_{c2} < T_{c1}`.
2. **§2 Exact Ideal 3D `BEC` Condensate Fraction, Critical Density Scaling, & Heat-Capacity Cusp:**
   - Cleared squared condensate-fraction law `(1 - f_0)² * T_c³ = T³` proving `0 < f_0 < 1`
     for `0 < T < T_c` and exact vanishing `f_0 = 0` at criticality `T = T_c`.
   - Critical density scaling `n * λ_dB³ = ζ(3/2)` proving `λ_1 < λ_2 → n_2 < n_1`.
   - Cusp heat-capacity excess `4 * ζ(3/2) * c_V = 15 * ζ(5/2) ∧ 2 * ζ(3/2) < 5 * ζ(5/2) → 3 < 2 * c_V`.
3. **§3 Exact London Penetration Depth & `U(1)` Cooper-Pair Fluxoid Quantization:**
   - Cleared London inverse-square density scaling `μ_0 * n_s * e² * λ_L² = m_e` proving
     `n_{s1} < n_{s2} → λ_{L2} < λ_{L1}`.
   - Exact Cooper-pair charge doubling `2 * e * Φ_0 = h` halving the single-electron flux quantum `2 * Φ_0 = Φ_single`.
4. **§4 Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`).**
-/

namespace QOU.StandardModel.BCSSuperconductivityAndBECCoherenceBridge

/-! ### §1. Exact `BCS` Specific-Heat Jump, Weak-Coupling Gap, Condensation Energy & Isotope Effect -/

section BCSSuperconductivity

/-- Exact cleared BCS specific-heat jump sandwich over any strictly ordered commutative ring:
given `7 * ζ_3 * rJump = 12` (`ΔC / C_n = 12 / (7 ζ(3))`) with `0 < ζ_3`, `8 < 7 * ζ_3`,
and `7 * ζ_3 < 12`, the universal weak-coupling jump satisfies `1 < rJump` and `2 * rJump < 3`
(i.e. strictly `1 < ΔC / C_n < 3/2`). -/
theorem bcs_specific_heat_jump_sandwich {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (zeta3 rJump : R)
    (hLower : 8 < 7 * zeta3)
    (hUpper : 7 * zeta3 < 12)
    (hBCS : 7 * zeta3 * rJump = 12) :
    1 < rJump ∧ 2 * rJump < 3 := by
  have h7zPos : 0 < 7 * zeta3 := by linarith
  have hGt1 : 1 < rJump := by
    by_contra hLe
    have hLe' : rJump ≤ 1 := le_of_not_gt hLe
    have hMul : 7 * zeta3 * rJump ≤ 7 * zeta3 * 1 :=
      mul_le_mul_of_nonneg_left hLe' (le_of_lt h7zPos)
    linarith
  have hLt32 : 2 * rJump < 3 := by
    by_contra hGe
    have hGe' : 3 ≤ 2 * rJump := le_of_not_gt hGe
    have hMul : 7 * zeta3 * 3 ≤ 7 * zeta3 * (2 * rJump) :=
      mul_le_mul_of_nonneg_left hGe' (le_of_lt h7zPos)
    have hEq : 7 * zeta3 * (2 * rJump) = 24 := by linear_combination 2 * hBCS
    linarith
  exact ⟨hGt1, hLt32⟩

/-- Exact cleared BCS gap-to-`T_c` and `π`-free condensation-energy identities over any
commutative ring:
from `expG * Delta0 = pi_c * kB * Tc` (`2 Δ_0 / (k_B T_c) = 2π e^{-γ_E}`),
Sommerfeld `3 * gammaS = 2 * pi_c² * N0 * kB²`, and `2 * Econd = N0 * Delta0²`,
proves:
1. `expG * (2 * Delta0) = 2 * pi_c * (kB * Tc)`,
2. `4 * expG² * Econd = 3 * gammaS * Tc²` (`π²` cancels identically!),
3. SI critical-field lock `2 * expG² * Bc0² = 3 * mu0 * gammaS * Tc²` when `2 * mu0 * Econd = Bc0²`,
4. CGS Tinkham lock `expG² * Hc0² = 6 * pi_c * gammaS * Tc²` when `8 * pi_c * Econd = Hc0²`. -/
theorem bcs_gap_and_condensation_energy_cleared {R : Type*} [CommRing R]
    (expG Delta0 pi_c kB Tc gammaS N0 Econd mu0 Bc0 Hc0 : R)
    (hGap : expG * Delta0 = pi_c * kB * Tc)
    (hSomm : 3 * gammaS = 2 * pi_c ^ 2 * N0 * kB ^ 2)
    (hEcond : 2 * Econd = N0 * Delta0 ^ 2)
    (hSI : 2 * mu0 * Econd = Bc0 ^ 2)
    (hCGS : 8 * pi_c * Econd = Hc0 ^ 2) :
    expG * (2 * Delta0) = 2 * pi_c * (kB * Tc) ∧
    4 * expG ^ 2 * Econd = 3 * gammaS * Tc ^ 2 ∧
    2 * expG ^ 2 * Bc0 ^ 2 = 3 * mu0 * gammaS * Tc ^ 2 ∧
    expG ^ 2 * Hc0 ^ 2 = 6 * pi_c * gammaS * Tc ^ 2 := by
  have h2Gap : expG * (2 * Delta0) = 2 * pi_c * (kB * Tc) := by
    linear_combination 2 * hGap
  have hCond : 4 * expG ^ 2 * Econd = 3 * gammaS * Tc ^ 2 := by
    linear_combination
      2 * expG ^ 2 * hEcond + 2 * N0 * (expG * Delta0 + pi_c * kB * Tc) * hGap - Tc ^ 2 * hSomm
  have hSILock : 2 * expG ^ 2 * Bc0 ^ 2 = 3 * mu0 * gammaS * Tc ^ 2 := by
    linear_combination -2 * expG ^ 2 * hSI + mu0 * hCond
  have hCGSLock : expG ^ 2 * Hc0 ^ 2 = 6 * pi_c * gammaS * Tc ^ 2 := by
    linear_combination -expG ^ 2 * hCGS + 2 * pi_c * hCond
  exact ⟨h2Gap, hCond, hSILock, hCGSLock⟩

/-- Exact BCS isotope-effect strict mass suppression (`α_iso = 1/2`, `T_c² * M = C`):
a heavier isotope `M_1 < M_2` strictly lowers the superconducting transition temperature
`T_{c2} < T_{c1}`. -/
theorem bcs_isotope_effect_strict_mass_suppression {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (Tc1 Tc2 M1 M2 C : R)
    (hTc1 : 0 < Tc1)
    (hTc2 : 0 < Tc2)
    (hM1 : 0 < M1)
    (hMassLt : M1 < M2)
    (h1 : Tc1 ^ 2 * M1 = C)
    (h2 : Tc2 ^ 2 * M2 = C) :
    Tc2 < Tc1 := by
  have hTc2SqPos : 0 < Tc2 ^ 2 := by positivity
  have hSqLt : Tc2 ^ 2 * M1 < Tc1 ^ 2 * M1 := by
    have hMul : Tc2 ^ 2 * M1 < Tc2 ^ 2 * M2 := mul_lt_mul_of_pos_left hMassLt hTc2SqPos
    linarith
  by_contra hGe
  have hGe' : Tc1 ≤ Tc2 := le_of_not_gt hGe
  have hSqGe : Tc1 ^ 2 ≤ Tc2 ^ 2 := by nlinarith
  have hMulGe : Tc1 ^ 2 * M1 ≤ Tc2 ^ 2 * M1 := mul_le_mul_of_nonneg_right hSqGe (le_of_lt hM1)
  linarith

end BCSSuperconductivity

/-! ### §2. Exact Ideal 3D `BEC` Condensate Fraction, Critical Density & Heat-Capacity Cusp -/

section IdealBECCoherence

/-- Exact cleared ideal 3D BEC condensate-fraction bounds from the squared scaling law
`(1 - f_0)² * T_c³ = T³` (representing `f_0 = 1 - (T / T_c)^{3/2}`):
1. For `0 < T < T_c` and `f_0 ≤ 1`, the condensate fraction satisfies strictly `0 < f_0 < 1`.
2. At criticality `T = T_c` (with `0 < T_c` and `f_0 ≤ 1`), the condensate fraction vanishes
   identically: `f_0 = 0`. -/
theorem bec_condensate_fraction_squared_law_bounds {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (f0 T Tc : R)
    (hTPos : 0 < T)
    (hTLtTc : T < Tc)
    (hFLe1 : f0 ≤ 1)
    (hLaw : (1 - f0) ^ 2 * Tc ^ 3 = T ^ 3) :
    0 < f0 ∧ f0 < 1 := by
  have hTcPos : 0 < Tc := lt_trans hTPos hTLtTc
  have hTc3Pos : 0 < Tc ^ 3 := by positivity
  have hT3Pos : 0 < T ^ 3 := by positivity
  have hT2LtTc2 : T ^ 2 < Tc ^ 2 := by nlinarith
  have hT3LtTc3 : T ^ 3 < Tc ^ 3 := by nlinarith
  have hOneSubPos : 0 < 1 - f0 := by
    by_contra hLe
    have hEq0 : 1 - f0 = 0 := le_antisymm (le_of_not_gt hLe) (sub_nonneg.mpr hFLe1)
    rw [hEq0] at hLaw
    nlinarith
  have hFLt1 : f0 < 1 := by linarith
  have hFPos : 0 < f0 := by
    by_contra hLe
    have hOneSubGe1 : 1 ≤ 1 - f0 := by linarith
    have hSqGe1 : 1 ≤ (1 - f0) ^ 2 := by nlinarith
    have hMulGe : 1 * Tc ^ 3 ≤ (1 - f0) ^ 2 * Tc ^ 3 :=
      mul_le_mul_of_nonneg_right hSqGe1 (le_of_lt hTc3Pos)
    linarith
  exact ⟨hFPos, hFLt1⟩

/-- Exact vanishing of the ideal 3D BEC condensate fraction at criticality `T = T_c`. -/
theorem bec_condensate_fraction_vanishes_at_tc {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (f0 Tc : R)
    (hTcPos : 0 < Tc)
    (hFLe1 : f0 ≤ 1)
    (hLaw : (1 - f0) ^ 2 * Tc ^ 3 = Tc ^ 3) :
    f0 = 0 := by
  have hTc3Pos : 0 < Tc ^ 3 := by positivity
  have hFactor : ((1 - f0) ^ 2 - 1) * Tc ^ 3 = 0 := by linear_combination hLaw
  have hSqEq1 : (1 - f0) ^ 2 = 1 := by
    rcases mul_eq_zero.mp hFactor with h0 | h0
    · linarith
    · linarith
  have hOneSubNonneg : 0 ≤ 1 - f0 := sub_nonneg.mpr hFLe1
  have hDiff : (1 - f0 - 1) * (1 - f0 + 1) = 0 := by linear_combination hSqEq1
  rcases mul_eq_zero.mp hDiff with h0 | h0
  · linarith
  · linarith

/-- Exact 3D BEC critical phase-space density scaling `n * λ_dB³ = ζ(3/2)`:
larger thermal de Broglie wavelength `λ_1 < λ_2` strictly lowers the critical density
`n_2 < n_1`. -/
theorem bec_critical_density_cubic_wavelength_lock {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (n1 n2 lam1 lam2 zeta32 : R)
    (hLam1Pos : 0 < lam1)
    (hLamLt : lam1 < lam2)
    (hZetaPos : 0 < zeta32)
    (h1 : n1 * lam1 ^ 3 = zeta32)
    (h2 : n2 * lam2 ^ 3 = zeta32) :
    0 < n1 ∧ 0 < n2 ∧ n2 < n1 := by
  have hLam2Pos : 0 < lam2 := lt_trans hLam1Pos hLamLt
  have hLam1CubePos : 0 < lam1 ^ 3 := by positivity
  have hLam2CubePos : 0 < lam2 ^ 3 := by positivity
  have hN1Pos : 0 < n1 := by
    by_contra hLe
    have hMul : n1 * lam1 ^ 3 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (le_of_not_gt hLe) (le_of_lt hLam1CubePos)
    linarith
  have hN2Pos : 0 < n2 := by
    by_contra hLe
    have hMul : n2 * lam2 ^ 3 ≤ 0 := mul_nonpos_of_nonpos_of_nonneg (le_of_not_gt hLe) (le_of_lt hLam2CubePos)
    linarith
  have hSqLt : lam1 ^ 2 < lam2 ^ 2 := by nlinarith
  have hCubeLt : lam1 ^ 3 < lam2 ^ 3 := by nlinarith
  have hN2LtN1 : n2 < n1 := by
    have hProdLt : n2 * lam1 ^ 3 < n2 * lam2 ^ 3 := mul_lt_mul_of_pos_left hCubeLt hN2Pos
    by_contra hGe
    have hGe' : n1 ≤ n2 := le_of_not_gt hGe
    have hProdGe : n1 * lam1 ^ 3 ≤ n2 * lam1 ^ 3 :=
      mul_le_mul_of_nonneg_right hGe' (le_of_lt hLam1CubePos)
    linarith
  exact ⟨hN1Pos, hN2Pos, hN2LtN1⟩

/-- Exact ideal 3D BEC critical heat-capacity cusp exceeds the classical Dulong-Petit /
ideal-gas value `3/2`: from `4 * ζ(3/2) * cV = 15 * ζ(5/2)` and `2 * ζ(3/2) < 5 * ζ(5/2)`,
proves `3 < 2 * cV`. -/
theorem bec_cusp_heat_capacity_above_classical {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (zeta32 zeta52 cV : R)
    (hZetaPos : 0 < zeta32)
    (hRatio : 2 * zeta32 < 5 * zeta52)
    (hCV : 4 * zeta32 * cV = 15 * zeta52) :
    3 < 2 * cV := by
  have h2zPos : 0 < 2 * zeta32 := by linarith
  by_contra hLe
  have hLe' : 2 * cV ≤ 3 := le_of_not_gt hLe
  have hMul : 2 * zeta32 * (2 * cV) ≤ 2 * zeta32 * 3 :=
    mul_le_mul_of_nonneg_left hLe' (le_of_lt h2zPos)
  have hEq : 2 * zeta32 * (2 * cV) = 15 * zeta52 := by linear_combination hCV
  linarith

end IdealBECCoherence

/-! ### §3. Exact London Penetration Depth & `U(1)` Cooper-Pair Fluxoid Quantization -/

section LondonAndFluxoid

/-- Exact cleared London penetration-depth inverse-square density monotonicity:
from `μ_0 * n_s * e² * λ_L² = m_e`, a higher superfluid carrier density `n_{s1} < n_{s2}`
strictly shortens the London penetration depth `λ_{L2} < λ_{L1}`. -/
theorem london_penetration_depth_density_monotonicity {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (mu0 e me ns1 ns2 lam1 lam2 : R)
    (hMu0 : 0 < mu0)
    (hE : 0 < e)
    (hNs1 : 0 < ns1)
    (hNsLt : ns1 < ns2)
    (hLam1 : 0 < lam1)
    (hLam2 : 0 < lam2)
    (h1 : mu0 * ns1 * e ^ 2 * lam1 ^ 2 = me)
    (h2 : mu0 * ns2 * e ^ 2 * lam2 ^ 2 = me) :
    lam2 < lam1 := by
  have hPrefPos : 0 < mu0 * e ^ 2 * lam2 ^ 2 := by positivity
  have hMulLt : mu0 * ns1 * e ^ 2 * lam2 ^ 2 < mu0 * ns2 * e ^ 2 * lam2 ^ 2 := by
    have h := mul_lt_mul_of_pos_right hNsLt hPrefPos
    nlinarith
  have hFactorPos : 0 < mu0 * ns1 * e ^ 2 := by positivity
  by_contra hGe
  have hGe' : lam1 ≤ lam2 := le_of_not_gt hGe
  have hSqGe : lam1 ^ 2 ≤ lam2 ^ 2 := by nlinarith
  have hProdGe : mu0 * ns1 * e ^ 2 * lam1 ^ 2 ≤ mu0 * ns1 * e ^ 2 * lam2 ^ 2 :=
    mul_le_mul_of_nonneg_left hSqGe (le_of_lt hFactorPos)
  linarith

/-- Exact Cooper-pair charge doubling (`q_* = 2e`) halves the `U(1)` magnetic flux quantum
relative to a single-electron fluxoid: from `q_* = 2 * e`, `q_* * Φ_0 = h`, and
`e * Φ_single = h`, proves `2 * e * Φ_0 = e * Φ_single` (and `2 * Φ_0 = Φ_single` for `0 < e`). -/
theorem cooper_pair_charge_doubling_fluxoid_halving {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R]
    (e qPair h Phi0 PhiSingle : R)
    (hEPos : 0 < e)
    (hPair : qPair = 2 * e)
    (hPhi0 : qPair * Phi0 = h)
    (hPhiSingle : e * PhiSingle = h) :
    2 * e * Phi0 = e * PhiSingle ∧ 2 * Phi0 = PhiSingle := by
  have hCleared : 2 * e * Phi0 = e * PhiSingle := by
    linear_combination -Phi0 * hPair + hPhi0 - hPhiSingle
  have hFactor : e * (2 * Phi0 - PhiSingle) = 0 := by linear_combination hCleared
  have hHalf : 2 * Phi0 = PhiSingle := by
    rcases mul_eq_zero.mp hFactor with h0 | h0
    · linarith
    · linarith
  exact ⟨hCleared, hHalf⟩

end LondonAndFluxoid

/-! ### §4. Zero-Global-Instance Tier-2 Quarantine Premises (`fake_retirements = 0`) -/

/-- Explicit zero-global-instance premise quarantining Tier-2 weak-coupling elemental BCS
calorimetry and tunneling benchmarks (`Al`, `Sn`, `In`, `Zn`, `V`). -/
class WeakCouplingBCSBenchmarkPremise (R : Type*) [CommRing R] where
  zeta3 : R
  rJump : R
  expG : R
  Delta0 : R
  pi_c : R
  kB : R
  Tc : R
  hJump : 7 * zeta3 * rJump = 12
  hGap : expG * Delta0 = pi_c * kB * Tc

/-- Explicit zero-global-instance premise quarantining Tier-2 strong-coupling Eliashberg
boson-exchange deviations (`Nb`, `Pb`, `Hg`) relative to weak-coupling BCS. -/
class StrongCouplingEliashbergPremise (R : Type*) [CommRing R] where
  rWeak : R
  rStrong : R
  deltaEliashberg : R
  hShift : rStrong = rWeak + deltaEliashberg

/-- Explicit zero-global-instance premise quarantining Tier-2 dilute atomic BEC trap
benchmarks (`Anderson+1995` `^{87}Rb`, `Davis+1995` `^{23}Na`). -/
class BECExperimentBenchmarkPremise (R : Type*) [CommRing R] where
  nCrit : R
  lamDB : R
  zeta32 : R
  hPhaseSpace : nCrit * lamDB ^ 3 = zeta32

/-- Explicit zero-global-instance premise quarantining Tier-2 London penetration depth
and `U(1)` Cooper-pair fluxoid quantization data. -/
class SuperfluidFluxoidCoherencePremise (R : Type*) [CommRing R] where
  e : R
  h : R
  Phi0 : R
  mu0 : R
  ns : R
  lamL : R
  me : R
  hFluxoid : 2 * e * Phi0 = h
  hLondon : mu0 * ns * e ^ 2 * lamL ^ 2 = me

/-- Combined Mission 20 premise closure theorem confirming all four Tier-2 experimental
quarantine interfaces compose cleanly without any global typeclass instances. -/
theorem mission20_bcs_bec_coherence_premise_closure {R : Type*} [CommRing R]
    [W : WeakCouplingBCSBenchmarkPremise R]
    [E : StrongCouplingEliashbergPremise R]
    [B : BECExperimentBenchmarkPremise R]
    [S : SuperfluidFluxoidCoherencePremise R] :
    7 * W.zeta3 * W.rJump = 12 ∧
    W.expG * (2 * W.Delta0) = 2 * W.pi_c * (W.kB * W.Tc) ∧
    E.rStrong - E.rWeak = E.deltaEliashberg ∧
    B.nCrit * B.lamDB ^ 3 = B.zeta32 ∧
    2 * S.e * S.Phi0 = S.h ∧
    S.mu0 * S.ns * S.e ^ 2 * S.lamL ^ 2 = S.me := by
  refine ⟨W.hJump, ?_, ?_, B.hPhaseSpace, S.hFluxoid, S.hLondon⟩
  · linear_combination 2 * W.hGap
  · linear_combination E.hShift

end QOU.StandardModel.BCSSuperconductivityAndBECCoherenceBridge
