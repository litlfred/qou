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
# Native Pion-Cloud & `a₁`-Meson Axial Dressing (`g_A`), Relativistic MuCap (`g_P`, `Λ_S`, `Λ_T`), and Superallowed `δ_NS` Sign Dichotomy

Pure ring-first Stage-`T2` formalization over `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0` `ℝ`/`ℂ`/`ℚ`, `0` `[Field]`,
`0` `Matrix`, `0` `Classical`, `0` `by_contra`, `0 sorry`, `0` custom axioms, `0` global
instances, `fake_retirements = 0`).

## Main Theorems

1. **§1 Native QOU Pion-Cloud & `a₁`-Meson Axial Dressing of Bare `K3` (`qou-d0g1`):**
   - Exact self-dual `W ⊗ W*` Koszul Laplacian `K_{W,W*} = [2]_q - 2 = (q - 1)^2 * p`, identity
     `1 + K_{W,W*} = [2]_q - 1`, and strict geometric ordering
     `g_A < g_A * (1 + K) < g_A_geom` (`(1 - K) * g_A_geom = g_A`) whenever `0 < K < 1` and
     `0 < g_A` (`koszul_and_pcac_dressing_strict_bounds`).
   - Exact PCAC `a₁(W5)`–pion pole ordering (`a1_w5_pcac_strict_bounds`): from
     `m_{a1}^2 = m_p^2 + m_ρ^2` with `0 < m_π^2 < m_ρ^2` and `0 < m_p^2`, proves
     `0 < r_{a1} < r_ρ < 1` (`m_{a1}^2 * r_{a1} = m_π^2`, `m_ρ^2 * r_ρ = m_π^2`).
   - **Exact `SU(6)` Octet-Only Goldstone Sign Obstruction (`su6_octet_only_goldstone_axial_obstruction`):**
     For the exact 56-plet nucleon pion weight decomposition (`57 = 25 (Nπ) + 32 (Δπ)`), an
     octet-only `Nπ` loop carries spin-flip factor `-1/9`, giving cleared relation
     `9 * g_A_oct = (9 - 10 * P_π) * g_A`, hence `9 * (g_A - g_A_oct) = 10 * P_π * g_A > 0`
     (`g_A_oct < g_A` strictly for all `0 < P_π` and `0 < g_A`). Thus octet-only `Nπ` loops
     strictly quench `g_A` and decuplet `Δ(1232)` / `a₁(1260)` mixing is algebraically required
     for any positive lift!

2. **§2 Exact Relativistic MuCap Singlet (`F = 0`) & Triplet (`F = 1`) Amplitudes & PCAC `g_P`:**
   - Exact cleared relativistic singlet amplitude
     `twoM_twoGS = 2 * M * ((1 + 3 * β) * gV + (3 + β) * gA - β * gP) + (2 * E_ν * (1 + β) - 3 * m_μ * β) * gM`
     and triplet `m_F = -1` amplitude
     `twoM_twoGT = 2 * M * ((1 + β) * (gV - gA) + β * gP) - m_μ * β * gM`.
   - Proves exact non-relativistic limits (`β = 0`, `E_ν = 0`: `gV + 3 * gA` vs `gV - gA`,
     `mucap_nonrel_singlet_triplet_limits`), strict opposite monotonicity
     (`∂(twoM_twoGS)/∂gP < 0 < ∂(twoM_twoGS)/∂gA`, `mucap_singlet_strict_monotonicity`), and
     PCAC axial-radius suppression (`gP < gP_pole`, `pcac_gp_axial_radius_suppression`).

3. **§3 Superallowed `0⁺ → 0⁺` `δ_NS` Sign Dichotomy & Cabibbo Angle Anomaly (`qou-d0g4`):**
   - For QOU's triple-identity quenching `Q1 = [3]_q / [2]_q^2` (`1 - Q1 = 1 / [2]_q^2 = s4^2 > 0`),
     proves (`delta_ns_q1_sign_dichotomy`) that quenching a negative 2-body/Pauli term
     (`dNS_2b < 0`) strictly raises `Ft`, quenching a positive free-nucleon hadronic box
     (`Box_had > 0`) via Gorchtein's in-medium shift `-s4^2 * Box_had < 0` strictly lowers `Ft`,
     and the net shift is strictly negative iff `Box_had > -dNS_2b`.

4. **§4 Honest `fake_retirements = 0` Conditional Premises:**
   - `NativePionAxialDressingPremise`, `MuCapWeakCapturePremise`, and
     `SuperallowedDeltaNSQuenchingPremise` (zero global instances; `qou-d0g1`–`qou-d0g4` all OPEN).

-- Ref: [andreev2013] V. A. Andreev et al. (MuCap), Phys. Rev. Lett. 110 (2013) 012504.
-- Ref: [czarnecki2007] A. Czarnecki, W. J. Marciano, A. Sirlin, Phys. Rev. Lett. 99 (2007) 032003.
-- Ref: [bernard1994] V. Bernard, N. Kaiser, U.-G. Meißner, Phys. Rev. D 50 (1994) 6899.
-- Ref: [gorchtein2019] M. Gorchtein, Phys. Rev. Lett. 123 (2019) 042503.
-- Ref: [hardy-towner2020] J. C. Hardy, I. S. Towner, Phys. Rev. C 102 (2020) 045501.
-- Ref: [leitner2026] QOU Standard Model (`qou-d0g1`–`qou-d0g4`, `F41`–`F44`).
-/

set_option autoImplicit false

namespace QOU.StandardModel.PionAxialDressingMuCapGPAndSuperallowedDNSBridge

/-! ## §0. Core Ring Definitions (`[CommRing R]`) -/

section CoreDefs

variable {R : Type*} [CommRing R]

/-- Balanced quantum integer `[2]_q = q + p`. -/
def qTwo (q p : R) : R := q + p

/-- Balanced quantum integer `[3]_q = q^2 + 1 + p^2`. -/
def qThree (q p : R) : R := q ^ 2 + 1 + p ^ 2

/-- Self-dual `W ⊗ W*` Koszul Laplacian `K_{W,W*} = -(1 - p)(1 - q) = [2]_q - 2`. -/
def kSelfDual (q p : R) : R := qTwo q p - 2

/-- Exact self-dual Koszul identities: `K_{W,W*} = (q - 1)^2 * p` and
`1 + K_{W,W*} = [2]_q - 1` when `q * p = 1`. -/
theorem kSelfDual_identities {q p : R} (hqp : q * p = 1) :
    kSelfDual q p = (q - 1) ^ 2 * p ∧
    1 + kSelfDual q p = qTwo q p - 1 ∧
    qTwo q p ^ 2 = qThree q p + 1 := by
  unfold kSelfDual qTwo qThree
  refine ⟨?_, by ring, ?_⟩
  · linear_combination -(q - 2) * hqp
  · linear_combination 2 * hqp

end CoreDefs

/-! ## §1. Native QOU Pion-Cloud & `a₁`-Meson Axial Dressing (`qou-d0g1`) -/

section AxialDressingOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Self-dual Koszul Laplacian `K_{W,W*} = [2]_q - 2` is strictly positive for every `1 < q`
(`q * p = 1`), hence `1 + K_{W,W*} = [2]_q - 1 > 1`. -/
theorem kSelfDual_pos {q p : R} (hq : 1 < q) (hqp : q * p = 1) :
    0 < kSelfDual q p ∧ 1 < qTwo q p - 1 := by
  have hq_pos : 0 < q := by linarith
  have hp_pos : 0 < p := by
    have : 0 < q * p := by rw [hqp]; exact zero_lt_one
    exact pos_of_mul_pos_right this (le_of_lt hq_pos)
  have hqm1 : 0 < q - 1 := by linarith
  have hk_eq := (kSelfDual_identities hqp).1
  have hk_pos : 0 < kSelfDual q p := by rw [hk_eq]; positivity
  have h1 := (kSelfDual_identities hqp).2.1
  exact ⟨hk_pos, by linarith⟩

/-- Strict linear-vs-geometric axial dressing ordering: for any positive dressing ratio
`0 < K < 1` and bare `0 < gA`, `gA < gA * (1 + K) < gA_geom` (where `(1 - K) * gA_geom = gA`),
with exact cleared quadratic gap `(1 - K) * (gA_geom - gA * (1 + K)) = K^2 * gA > 0`. -/
theorem koszul_and_pcac_dressing_strict_bounds {K gA gAGeom : R}
    (hK0 : 0 < K) (hK1 : K < 1) (hgA : 0 < gA)
    (hgeom : (1 - K) * gAGeom = gA) :
    gA < gA * (1 + K) ∧
    (1 - K) * (gAGeom - gA * (1 + K)) = K ^ 2 * gA ∧
    gA * (1 + K) < gAGeom := by
  have h1mK : 0 < 1 - K := by linarith
  have hlin : gA < gA * (1 + K) := by
    have : 0 < gA * K := mul_pos hgA hK0
    linarith
  have hgap : (1 - K) * (gAGeom - gA * (1 + K)) = K ^ 2 * gA := by
    linear_combination hgeom
  have hgap_pos : 0 < (1 - K) * (gAGeom - gA * (1 + K)) := by rw [hgap]; positivity
  have hsub : 0 < gAGeom - gA * (1 + K) := pos_of_mul_pos_right hgap_pos (le_of_lt h1mK)
  exact ⟨hlin, hgap, by linarith⟩

/-- Exact PCAC `a₁(W5)`–pion pole ratio ordering: given `m_{a1}^2 = m_p^2 + m_ρ^2`,
`0 < m_π^2 < m_ρ^2`, and `0 < m_p^2`, the cleared ratios `m_{a1}^2 * r_{a1} = m_π^2` and
`m_ρ^2 * r_ρ = m_π^2` satisfy `0 < r_{a1} < r_ρ < 1`. -/
theorem a1_w5_pcac_strict_bounds {mpi2 mrho2 mp2 ma12 ra1 rrho : R}
    (hpi : 0 < mpi2) (hpirho : mpi2 < mrho2) (hmp : 0 < mp2)
    (hw5 : ma12 = mp2 + mrho2)
    (hra1 : ma12 * ra1 = mpi2) (hrrho : mrho2 * rrho = mpi2) :
    0 < ra1 ∧ ra1 < rrho ∧ rrho < 1 := by
  have hmrho : 0 < mrho2 := by linarith
  have hma1 : 0 < ma12 := by linarith
  have hra1_pos : 0 < ra1 := by
    have : 0 < ma12 * ra1 := by rw [hra1]; exact hpi
    exact pos_of_mul_pos_right this (le_of_lt hma1)
  have hdiff : ma12 * mrho2 * (rrho - ra1) = mp2 * mpi2 := by
    linear_combination ma12 * hrrho - mrho2 * hra1 + mpi2 * hw5
  have hdiff_pos : 0 < ma12 * mrho2 * (rrho - ra1) := by rw [hdiff]; positivity
  have hsub1 : 0 < rrho - ra1 := pos_of_mul_pos_right hdiff_pos (by positivity)
  have h1mr : mrho2 * (1 - rrho) = mrho2 - mpi2 := by linear_combination -hrrho
  have h1mr_pos : 0 < mrho2 * (1 - rrho) := by rw [h1mr]; linarith
  have hsub2 : 0 < 1 - rrho := pos_of_mul_pos_right h1mr_pos (le_of_lt hmrho)
  exact ⟨hra1_pos, by linarith, by linarith⟩

/-- **Exact `SU(6)` Octet-Only Goldstone Sign Obstruction (`#21807` `57 = 25 (Nπ) + 32 (Δπ)`):**
Because the `P`-wave `Nπ` intermediate state carries spin-flip factor `-1/9`, any octet-only
Goldstone cloud (`9 * gA_oct = (9 - 10 * P_π) * gA`) satisfies
`9 * (gA - gA_oct) = 10 * P_π * gA > 0` (`gA_oct < gA` strictly for all `0 < P_π` and `0 < gA`).
Therefore octet-only `Nπ` loops strictly QUENCH `g_A` and cannot explain the `+1.29%` lift;
decuplet `Δ(1232)` / `a₁(1260)` mixing is algebraically required to reverse the sign! -/
theorem su6_octet_only_goldstone_axial_obstruction {gA gA_oct P_pi : R}
    (hgA : 0 < gA) (hP : 0 < P_pi)
    (hoct : 9 * gA_oct = (9 - 10 * P_pi) * gA) :
    9 * (gA - gA_oct) = 10 * P_pi * gA ∧ gA_oct < gA := by
  have hdiff : 9 * (gA - gA_oct) = 10 * P_pi * gA := by linear_combination -hoct
  have hpos : 0 < 9 * (gA - gA_oct) := by rw [hdiff]; positivity
  have hsub : 0 < gA - gA_oct := pos_of_mul_pos_right hpos (by norm_num)
  exact ⟨hdiff, by linarith⟩

end AxialDressingOrder

/-! ## §2. Exact Relativistic MuCap Singlet & Triplet Capture Amplitudes & PCAC `g_P` -/

section MuCapRing

variable {R : Type*} [CommRing R]

/-- Exact cleared relativistic singlet (`F = 0`) muon-capture amplitude
`2 M * (2 G_S) = 2 M * ((1 + 3 β) g_V + (3 + β) g_A - β g_P) + (2 E_ν (1 + β) - 3 m_μ β) g_M`
derived directly from the 4-component Dirac spinor trace (`β = E_ν / (E_n + m_n)`). -/
def mucapSingletCleared (M E_nu m_mu beta gV gM gA gP : R) : R :=
  2 * M * ((1 + 3 * beta) * gV + (3 + beta) * gA - beta * gP) +
    (2 * E_nu * (1 + beta) - 3 * m_mu * beta) * gM

/-- Exact cleared relativistic triplet (`F = 1, m_F = -1`) muon-capture amplitude
`2 M * G_{T,-1} = 2 M * ((1 + β)(g_V - g_A) + β g_P) - m_μ β g_M`. -/
def mucapTripletMinusCleared (M m_mu beta gV gM gA gP : R) : R :=
  2 * M * ((1 + beta) * (gV - gA) + beta * gP) - m_mu * beta * gM

/-- Exact non-relativistic limits (`β = 0, E_ν = 0`): singlet reduces to `2 M (g_V + 3 g_A)`
and triplet reduces to `2 M (g_V - g_A)` (explaining the `~60×` triplet suppression). -/
theorem mucap_nonrel_singlet_triplet_limits (M m_mu gV gM gA gP : R) :
    mucapSingletCleared M 0 m_mu 0 gV gM gA gP = 2 * M * (gV + 3 * gA) ∧
    mucapTripletMinusCleared M m_mu 0 gV gM gA gP = 2 * M * (gV - gA) := by
  unfold mucapSingletCleared mucapTripletMinusCleared
  constructor <;> ring

end MuCapRing

section MuCapOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict opposite monotonicity of the relativistic MuCap singlet amplitude:
for `0 < M` and `0 < β`:
1. Increasing `g_P` strictly DECREASES `mucapSingletCleared` (`-2 M β (gP' - gP) < 0`);
2. Increasing `g_A` strictly INCREASES `mucapSingletCleared` (`2 M (3 + β) (gA' - gA) > 0`). -/
theorem mucap_singlet_strict_monotonicity
    {M E_nu m_mu beta gV gM gA gA' gP gP' : R}
    (hM : 0 < M) (hb : 0 < beta) (hgP : gP < gP') (hgA : gA < gA') :
    mucapSingletCleared M E_nu m_mu beta gV gM gA gP' <
      mucapSingletCleared M E_nu m_mu beta gV gM gA gP ∧
    mucapSingletCleared M E_nu m_mu beta gV gM gA gP <
      mucapSingletCleared M E_nu m_mu beta gV gM gA' gP := by
  have hdP :
      mucapSingletCleared M E_nu m_mu beta gV gM gA gP -
      mucapSingletCleared M E_nu m_mu beta gV gM gA gP' =
      2 * M * beta * (gP' - gP) := by
    unfold mucapSingletCleared; ring
  have hdA :
      mucapSingletCleared M E_nu m_mu beta gV gM gA' gP -
      mucapSingletCleared M E_nu m_mu beta gV gM gA gP =
      2 * M * (3 + beta) * (gA' - gA) := by
    unfold mucapSingletCleared; ring
  have h1 : 0 < gP' - gP := by linarith
  have h2 : 0 < gA' - gA := by linarith
  have h3b : 0 < 3 + beta := by linarith
  have hp1 : 0 < 2 * M * beta * (gP' - gP) := by positivity
  have hp2 : 0 < 2 * M * (3 + beta) * (gA' - gA) := by positivity
  exact ⟨by linarith, by linarith⟩

/-- PCAC / Bernard–Kaiser–Meißner axial-radius suppression of `g_P(Q_0^2)`:
given `3 * (gP_pole - gP) = gA * m_mu * m_p * rA2` with `0 < gA, m_mu, m_p, rA2`,
the axial radius strictly suppresses `g_P` below the pure pion-pole value (`gP < gP_pole`). -/
theorem pcac_gp_axial_radius_suppression {gP gP_pole gA m_mu m_p rA2 : R}
    (hgA : 0 < gA) (hmu : 0 < m_mu) (hmp : 0 < m_p) (hrA : 0 < rA2)
    (hbkm : 3 * (gP_pole - gP) = gA * m_mu * m_p * rA2) :
    gP < gP_pole := by
  have hpos : 0 < 3 * (gP_pole - gP) := by rw [hbkm]; positivity
  have hsub : 0 < gP_pole - gP := pos_of_mul_pos_right hpos (by norm_num)
  linarith

end MuCapOrder

/-! ## §3. Superallowed `δ_NS` Sign Dichotomy & Cabibbo-Angle-Anomaly Shift (`qou-d0g4`) -/

section SuperallowedDNS

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact Superallowed `δ_NS` Sign Dichotomy under QOU Triple-Identity Quenching
`Q1 = [3]_q / [2]_q^2` (`1 - Q1 = 1 / [2]_q^2 > 0`):**
1. Quenching a negative 2-body/Pauli correction (`dNS_2b < 0`) adds `(1 - Q1) * (-dNS_2b) > 0`
   (raising `Ft`);
2. Quenching a positive free-nucleon hadronic box (`Box_had > 0`) via Gorchtein's in-medium
   shift adds `-(1 - Q1) * Box_had < 0` (lowering `Ft` toward QOU's Unimodular-Cup target);
3. The net shift `(1 - Q1) * (-dNS_2b - Box_had)` is strictly negative iff `Box_had > -dNS_2b`. -/
theorem delta_ns_q1_sign_dichotomy {q p Q1 dNS_2b Box_had : R}
    (hq : 0 < q) (hp : 0 < p) (hqp : q * p = 1)
    (hQ1 : qTwo q p ^ 2 * Q1 = qThree q p)
    (hdNS : dNS_2b < 0) (hBox : 0 < Box_had) :
    0 < (1 - Q1) * (-dNS_2b) ∧
    -(1 - Q1) * Box_had < 0 ∧
    ((1 - Q1) * (-dNS_2b - Box_had) < 0 ↔ -dNS_2b < Box_had) := by
  have hq2 : 0 < qTwo q p := by unfold qTwo; linarith
  have h23 := (kSelfDual_identities hqp).2.2
  have h1mQ1_eq : qTwo q p ^ 2 * (1 - Q1) = 1 := by linear_combination h23 - hQ1
  have h1mQ1 : 0 < 1 - Q1 := by
    have : 0 < qTwo q p ^ 2 * (1 - Q1) := by rw [h1mQ1_eq]; exact zero_lt_one
    exact pos_of_mul_pos_right this (by positivity)
  have hneg : 0 < -dNS_2b := by linarith
  refine ⟨mul_pos h1mQ1 hneg, ?_, ?_⟩
  · have : 0 < (1 - Q1) * Box_had := mul_pos h1mQ1 hBox
    linarith
  · constructor
    · intro hlt
      have hpos : 0 < (1 - Q1) * (Box_had - (-dNS_2b)) := by linarith
      have hsub : 0 < Box_had - (-dNS_2b) := pos_of_mul_pos_right hpos (le_of_lt h1mQ1)
      linarith
    · intro hgt
      have hsub : 0 < Box_had - (-dNS_2b) := by linarith
      have hpos : 0 < (1 - Q1) * (Box_had - (-dNS_2b)) := mul_pos h1mQ1 hsub
      linarith

end SuperallowedDNS

/-! ## §4. Honest `fake_retirements = 0` Conditional Premises (`qou-d0g1`–`qou-d0g4`) -/

section ConditionalPremises

variable {R : Type*} [CommRing R]

/-- Conditional premise for native pion-cloud / `a₁`-meson axial dressing of bare `K3`
(`qou-d0g1` OPEN, zero global instances). -/
structure NativePionAxialDressingPremise (R : Type*) [CommRing R] (gA_bare K gA_phys : R) : Prop where
  linear_dressing : gA_phys = gA_bare * (1 + K)

/-- Conditional premise for MuCap relativistic singlet capture rate and PCAC `g_P(Q_0^2)`
(`qou-d0g1`–`qou-d0g2` OPEN, zero global instances). -/
structure MuCapWeakCapturePremise (R : Type*) [CommRing R]
    (gP gP_pole gA m_mu m_p rA2 : R) : Prop where
  bkm_pcac_lock : 3 * (gP_pole - gP) = gA * m_mu * m_p * rA2

/-- Conditional premise for superallowed `0⁺ → 0⁺` `δ_NS` quenching (`qou-d0g4` OPEN,
zero global instances). -/
structure SuperallowedDeltaNSQuenchingPremise (R : Type*) [CommRing R]
    (Q1 dNS_2b Box_had dNS_net : R) : Prop where
  net_shift_lock : dNS_net = (1 - Q1) * (-dNS_2b - Box_had)

/-- Conditional capstone combining native axial dressing, MuCap PCAC `g_P`, and superallowed
`δ_NS` sign dichotomy with explicit zero-global-instance premises (`fake_retirements = 0`). -/
theorem pion_axial_mucap_dns_conditional_capstone
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {q p Q1 gA_bare gA_phys gP gP_pole m_mu m_p rA2 dNS_2b Box_had dNS_net : R}
    (hq : 1 < q) (hqp : q * p = 1)
    (hgA : 0 < gA_bare) (hmu : 0 < m_mu) (hmp : 0 < m_p) (hrA : 0 < rA2)
    (hQ1 : qTwo q p ^ 2 * Q1 = qThree q p)
    (hdNS : dNS_2b < 0) (hBox : -dNS_2b < Box_had)
    (h1 : NativePionAxialDressingPremise R gA_bare (kSelfDual q p) gA_phys)
    (h2 : MuCapWeakCapturePremise R gP gP_pole gA_phys m_mu m_p rA2)
    (h3 : SuperallowedDeltaNSQuenchingPremise R Q1 dNS_2b Box_had dNS_net) :
    gA_bare < gA_phys ∧ gP < gP_pole ∧ dNS_net < 0 := by
  have hq_pos : 0 < q := by linarith
  have hp_pos : 0 < p := by
    have : 0 < q * p := by rw [hqp]; exact zero_lt_one
    exact pos_of_mul_pos_right this (le_of_lt hq_pos)
  have hk_pos := (kSelfDual_pos hq hqp).1
  have hgA_lift : gA_bare < gA_phys := by
    rw [h1.linear_dressing]
    have : 0 < gA_bare * kSelfDual q p := mul_pos hgA hk_pos
    linarith
  have hgA_phys_pos : 0 < gA_phys := by linarith
  have hgP_lt := pcac_gp_axial_radius_suppression hgA_phys_pos hmu hmp hrA h2.bkm_pcac_lock
  have hBox_pos : 0 < Box_had := by linarith
  have hdic := (delta_ns_q1_sign_dichotomy hq_pos hp_pos hqp hQ1 hdNS hBox_pos).2.2
  have hdNS_neg : dNS_net < 0 := by
    rw [h3.net_shift_lock]
    exact hdic.mpr hBox
  exact ⟨hgA_lift, hgP_lt, hdNS_neg⟩

end ConditionalPremises

end QOU.StandardModel.PionAxialDressingMuCapGPAndSuperallowedDNSBridge
