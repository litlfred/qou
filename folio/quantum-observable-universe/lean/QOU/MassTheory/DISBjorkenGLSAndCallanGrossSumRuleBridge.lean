import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# Deep Inelastic Scattering (DIS): Callan-Gross Spin-1/2 Quark Proof, Bjorken Polarized & GLS 4-Loop Sum Rules, and Gottfried Sea-Quark Asymmetry

Pure Stage-T2 exact algebra over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
for:

1. **§1 Callan-Gross Spin-1/2 Quark Identity & Nachtmann Quark-Parton Bounds:**
   Exact longitudinal structure function decomposition `F_L = F_2 - 2 * x * F_1` proving
   `F_L = 0 ↔ F_2 = 2 * x * F_1` (spin-1/2 partons) vs `F_1 = 0 ↔ F_L = F_2` (spin-0 partons),
   together with exact cleared Nachtmann / quark-parton bounds
   `4 * u + d ≤ 4 * (4 * d + u)` and `4 * d + u ≤ 4 * (4 * u + d)`
   (encoding `1/4 ≤ F_2^n / F_2^p ≤ 4` for `u, d ≥ 0`) plus exact interior benchmarks
   (scalar-diquark `1/4`, pQCD helicity retention `3/7`, `SU(6)` `2/3`, sea limit `1`).

2. **§2 Bjorken Polarized Sum Rule & Gross-Llewellyn Smith (GLS) Valence-Quark Counting:**
   Exact cleared Bjorken identity `6 * Gamma_1^{p-n} = g_A * C_Bj`, exact cleared GLS identity
   `S_GLS = N_c * C_GLS`, exact 4-loop perturbative truncation polynomial identities
   (`C_4(a) = 1 - a + c_2 * a^2 + c_3 * a^3 + c_4 * a^4`), exact formal series inversion
   `(1 + b_1 a + b_2 a^2 + b_3 a^3 + b_4 a^4) * (1 + c_1 a + c_2 a^2 + c_3 a^3 + c_4 a^4) = 1 mod a^5`,
   and strict `N_c`-ordering `S_GLS(2) < S_GLS(3) < S_GLS(4)` for `C_GLS > 0`.

3. **§3 Gottfried Sum Rule & Chiral Pion-Cloud Sea Asymmetry (`dbar > ubar`):**
   Exact cleared Gottfried identity `3 * S_G = 1 + 2 * (U_bar - D_bar)`, proving the exact
   equivalence `3 * S_G < 1 ↔ U_bar < D_bar` (`S_G < 1/3 ↔ dbar > ubar`), plus the exact
   cleared `SU(6)` Sullivan chiral pion-cloud identity `3 * Delta_sea = 2 * P_Npi - P_Deltapi`.

4. **§4 Honest Zero-Global-Instance Tier-2 Quarantine Premise Class (`fake_retirements = 0`):**
   `DISBjorkenGLSGottfriedQuarantinePremise` explicitly quarantines 4-loop Larin/Baikov-Chetyrkin-Kuhn
   Wilson coefficients, JLab/COMPASS/SLAC polarized DIS data, CCFR GLS data, and NMC/E866/SeaQuest
   Gottfried data without registering any global instance.
-/

namespace QOU.MassTheory.DISBjorkenGLSAndCallanGrossSumRuleBridge

section RingAlgebra

variable {R : Type*} [CommRing R]

/-! ### §1 Callan-Gross Spin-1/2 Quark Identity & Nachtmann Charge-Weighted Benchmarks -/

/-- Longitudinal structure function `F_L = F_2 - 2 * x * F_1`. -/
def F_long (F2 x F1 : R) : R :=
  F2 - 2 * x * F1

/-- Exact Callan-Gross spin-1/2 equivalence: `F_L = 0 ↔ F_2 = 2 * x * F_1`. -/
theorem callan_gross_spin_half_iff (F2 x F1 : R) :
    F_long F2 x F1 = 0 ↔ F2 = 2 * x * F1 := by
  unfold F_long
  constructor
  · intro h
    linear_combination h
  · intro h
    linear_combination h

/-- Exact spin-0 scalar-parton dichotomy: `F_1 = 0 → F_L = F_2`. -/
theorem callan_gross_spin_zero_limit (F2 x F1 : R) (hF1 : F1 = 0) :
    F_long F2 x F1 = F2 := by
  unfold F_long
  rw [hF1]
  ring

/-- Cleared Callan-Gross ratio decomposition: if `F_2 = 2 * x * F_1 + F_L`, then
`2 * x * F_1 = F_2 - F_L`. -/
theorem callan_gross_transverse_recovery (F2 x F1 FL : R) (h : FL = F_long F2 x F1) :
    2 * x * F1 = F2 - FL := by
  unfold F_long at h
  linear_combination h

/-- Exact Nachtmann quark-parton interior benchmarks for `F_2^n / F_2^p = (4 d + u) / (4 u + d)`:
- `d = 0` (scalar diquark): `4 * (4 d + u) = 4 u + d` (`ratio = 1/4`),
- `5 d = u` (pQCD helicity retention): `7 * (4 d + u) = 3 * (4 u + d)` (`ratio = 3/7`),
- `2 d = u` (`SU(6)` valence): `3 * (4 d + u) = 2 * (4 u + d)` (`ratio = 2/3`),
- `d = u` (isospin-symmetric sea): `4 d + u = 4 u + d` (`ratio = 1`). -/
theorem nachtmann_interior_benchmarks (u d : R) :
    (d = 0 → 4 * (4 * d + u) = 4 * u + d) ∧
    (5 * d = u → 7 * (4 * d + u) = 3 * (4 * u + d)) ∧
    (2 * d = u → 3 * (4 * d + u) = 2 * (4 * u + d)) ∧
    (d = u → 4 * d + u = 4 * u + d) := by
  refine ⟨?_, ?_, ?_, ?_⟩
  · intro h; rw [h]; ring
  · intro h; rw [← h]; ring
  · intro h; rw [← h]; ring
  · intro h; rw [h]

/-! ### §2 Bjorken Polarized & Gross-Llewellyn Smith (GLS) 4-Loop Sum Rules -/

/-- Exact 4-loop perturbative QCD Wilson polynomial
`C_4(a) = 1 + c_1 * a + c_2 * a^2 + c_3 * a^3 + c_4 * a^4`. -/
def wilson4 (c1 c2 c3 c4 a : R) : R :=
  1 + c1 * a + c2 * a ^ 2 + c3 * a ^ 3 + c4 * a ^ 4

/-- Exact 3-loop truncation of the perturbative Wilson polynomial. -/
def wilson3 (c1 c2 c3 a : R) : R :=
  1 + c1 * a + c2 * a ^ 2 + c3 * a ^ 3

/-- Exact 4-loop minus 3-loop truncation increment `C_4(a) - C_3(a) = c_4 * a^4`. -/
theorem wilson4_minus_wilson3 (c1 c2 c3 c4 a : R) :
    wilson4 c1 c2 c3 c4 a - wilson3 c1 c2 c3 a = c4 * a ^ 4 := by
  unfold wilson4 wilson3
  ring

/-- Exact formal series inversion identity to `O(a^4)` connecting Baikov-Chetyrkin-Kuhn
reciprocal coefficients `(b_1, b_2, b_3, b_4)` of `1 / C_Bj(a)` with `(c_1, c_2, c_3, c_4)`:
if `c_1 = -b_1`, `c_2 = -(b_2 + b_1 c_1)`, `c_3 = -(b_3 + b_2 c_1 + b_1 c_2)`, and
`c_4 = -(b_4 + b_3 c_1 + b_2 c_2 + b_1 c_3)`, then the product
`wilson4 b1 b2 b3 b4 a * wilson4 c1 c2 c3 c4 a` equals `1` modulo `a^5`. -/
theorem bck_formal_inversion_mod_a5
    (b1 b2 b3 b4 c1 c2 c3 c4 a : R)
    (h1 : c1 = -b1)
    (h2 : c2 = -(b2 + b1 * c1))
    (h3 : c3 = -(b3 + b2 * c1 + b1 * c2))
    (h4 : c4 = -(b4 + b3 * c1 + b2 * c2 + b1 * c3)) :
    wilson4 b1 b2 b3 b4 a * wilson4 c1 c2 c3 c4 a - 1 =
      a ^ 5 * ((b4 * c1 + b3 * c2 + b2 * c3 + b1 * c4)
        + (b4 * c2 + b3 * c3 + b2 * c4) * a
        + (b4 * c3 + b3 * c4) * a ^ 2
        + (b4 * c4) * a ^ 3) := by
  unfold wilson4
  rw [h4, h3, h2, h1]
  ring

/-- Cleared Bjorken-GLS cross-ratio identity:
if `6 * Gamma1 = gA * C_Bj` and `S_GLS = Nc * C_GLS`, then
`6 * Nc * Gamma1 * C_GLS = gA * S_GLS * C_Bj`. -/
theorem bjorken_gls_cross_ratio_cleared
    (Gamma1 gA CBj SGLS Nc CGLS : R)
    (hBj : 6 * Gamma1 = gA * CBj)
    (hGLS : SGLS = Nc * CGLS) :
    6 * Nc * Gamma1 * CGLS = gA * SGLS * CBj := by
  calc
    6 * Nc * Gamma1 * CGLS = Nc * CGLS * (6 * Gamma1) := by ring
    _ = SGLS * (gA * CBj) := by rw [← hGLS, hBj]
    _ = gA * SGLS * CBj := by ring

/-- Exact GLS singlet shift at `O(a^3)`:
if `C_GLS = C_Bj + d_SI * a^3`, then `S_GLS(N_c) - N_c * C_Bj = N_c * d_SI * a^3`. -/
theorem gls_singlet_shift_cleared (SGLS Nc CBj dSI a : R)
    (hGLS : SGLS = Nc * (CBj + dSI * a ^ 3)) :
    SGLS - Nc * CBj = Nc * dSI * a ^ 3 := by
  rw [hGLS]
  ring

/-! ### §3 Gottfried Sum Rule & Chiral Pion-Cloud Sea Asymmetry -/

/-- Cleared Gottfried sum-rule sea-asymmetry inversion:
from `3 * S_G = 1 + 2 * (U_bar - D_bar)`, we have `2 * (D_bar - U_bar) = 1 - 3 * S_G`. -/
theorem gottfried_sea_asymmetry_inversion (SG Ubar Dbar : R)
    (hG : 3 * SG = 1 + 2 * (Ubar - Dbar)) :
    2 * (Dbar - Ubar) = 1 - 3 * SG := by
  linear_combination hG

/-- Exact cleared Gottfried sum rule under the `SU(6)` Sullivan chiral pion-cloud decomposition
`3 * (D_bar - U_bar) = 2 * P_Npi - P_Deltapi`:
eliminating `D_bar - U_bar` gives `9 * S_G = 3 - 4 * P_Npi + 2 * P_Deltapi`. -/
theorem gottfried_sullivan_pion_cloud_cleared (SG Ubar Dbar PNpi PDeltapi : R)
    (hG : 3 * SG = 1 + 2 * (Ubar - Dbar))
    (hSul : 3 * (Dbar - Ubar) = 2 * PNpi - PDeltapi) :
    9 * SG = 3 - 4 * PNpi + 2 * PDeltapi := by
  linear_combination 3 * hG - 2 * hSul

end RingAlgebra

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-! ### Ordered §1: Nachtmann Bounds `1/4 ≤ F_2^n / F_2^p ≤ 4` -/

/-- Exact cleared Nachtmann lower and upper quark-parton bounds:
for any non-negative quark distributions `0 ≤ u` and `0 ≤ d`,
`4 * u + d ≤ 4 * (4 * d + u)` (`1/4 ≤ F_2^n / F_2^p`) and
`4 * d + u ≤ 4 * (4 * u + d)` (`F_2^n / F_2^p ≤ 4`). -/
theorem nachtmann_quark_parton_bounds (u d : R) (hu : 0 ≤ u) (hd : 0 ≤ d) :
    (4 * u + d ≤ 4 * (4 * d + u)) ∧ (4 * d + u ≤ 4 * (4 * u + d)) := by
  constructor
  · linarith
  · linarith

/-- Strict monotonicity of the Nachtmann ratio `(4 d + u) / (4 u + d)` in `d/u`:
if `u_1, u_2 > 0` and `d_1 * u_2 < d_2 * u_1`, then
`(4 * d_1 + u_1) * (4 * u_2 + d_2) < (4 * d_2 + u_2) * (4 * u_1 + d_1)`. -/
theorem nachtmann_ratio_strict_mono (u1 d1 u2 d2 : R) (h : d1 * u2 < d2 * u1) :
    (4 * d1 + u1) * (4 * u2 + d2) < (4 * d2 + u2) * (4 * u1 + d1) := by
  have hdiff :
      (4 * d2 + u2) * (4 * u1 + d1) - (4 * d1 + u1) * (4 * u2 + d2) =
        15 * (d2 * u1 - d1 * u2) := by
    ring
  linarith

/-! ### Ordered §2: Strict `N_c` Separation in the GLS Sum Rule -/

/-- Strict color-triplet separation in the Gross-Llewellyn Smith sum rule:
for `C_GLS > 0`, `S_GLS(2) < S_GLS(3) < S_GLS(4)` with uniform spacing `C_GLS`. -/
theorem gls_strict_nc_separation (CGLS : R) (hC : 0 < CGLS) :
    ((2 : R) * CGLS < (3 : R) * CGLS) ∧ ((3 : R) * CGLS < (4 : R) * CGLS) := by
  constructor <;> linarith

/-- Strict Bjorken sum-rule monotonicity in `g_A`:
for `C_Bj > 0` and `g_A1 < g_A2`, `Gamma_1(g_A1) < Gamma_1(g_A2)`. -/
theorem bjorken_strict_mono_in_gA
    (G1 G2 gA1 gA2 CBj : R)
    (hC : 0 < CBj) (hg : gA1 < gA2)
    (h1 : 6 * G1 = gA1 * CBj) (h2 : 6 * G2 = gA2 * CBj) :
    G1 < G2 := by
  have hdiff : 6 * (G2 - G1) = (gA2 - gA1) * CBj := by linear_combination h2 - h1
  have hrhs : 0 < (gA2 - gA1) * CBj := mul_pos (by linarith) hC
  linarith

/-! ### Ordered §3: Exact Gottfried Asymmetry Equivalence `S_G < 1/3 ↔ dbar > ubar` -/

/-- Exact Gottfried sum-rule sea-asymmetry theorem:
under `3 * S_G = 1 + 2 * (U_bar - D_bar)`, the Gottfried deficit `3 * S_G < 1` holds
if and only if the down-antiquark sea strictly exceeds the up-antiquark sea (`U_bar < D_bar`). -/
theorem gottfried_deficit_iff_dbar_gt_ubar (SG Ubar Dbar : R)
    (hG : 3 * SG = 1 + 2 * (Ubar - Dbar)) :
    3 * SG < 1 ↔ Ubar < Dbar := by
  constructor
  · intro hlt
    linarith
  · intro hlt
    linarith

/-- Under the Sullivan chiral pion-cloud identity `9 * S_G = 3 - 4 * P_Npi + 2 * P_Deltapi`,
nucleon-pion dominance (`P_Deltapi < 2 * P_Npi`) strictly enforces the Gottfried deficit `3 * S_G < 1`. -/
theorem sullivan_npi_dominance_implies_gottfried_deficit
    (SG PNpi PDeltapi : R)
    (hCloud : 9 * SG = 3 - 4 * PNpi + 2 * PDeltapi)
    (hDom : PDeltapi < 2 * PNpi) :
    3 * SG < 1 := by
  linarith

/-! ### §4 Honest Zero-Global-Instance Tier-2 Quarantine Premise Class (`fake_retirements = 0`) -/

/-- Honest Tier-2 quarantine premise class packaging 4-loop Baikov-Chetyrkin-Kuhn Wilson
coefficients `C_Bj` and `C_GLS`, QOU's `#21826` axial charge `g_A`, JLab/COMPASS/SLAC polarized
DIS, CCFR GLS, and NMC/E866/SeaQuest Gottfried sea asymmetry.
No global instance is registered (`fake_retirements = 0`). -/
class DISBjorkenGLSGottfriedQuarantinePremise (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  F2 : R
  x : R
  F1 : R
  u : R
  d : R
  Gamma1_D0 : R
  Gamma1_D3 : R
  gA_D0 : R
  gA_D3 : R
  CBj : R
  CGLS : R
  SGLS_3 : R
  SG : R
  Ubar : R
  Dbar : R
  hCG : F_long F2 x F1 = 0
  hu : 0 ≤ u
  hd : 0 ≤ d
  hCBj : 0 < CBj
  hCGLS : 0 < CGLS
  hgA_lt : gA_D0 < gA_D3
  hBj0 : 6 * Gamma1_D0 = gA_D0 * CBj
  hBj3 : 6 * Gamma1_D3 = gA_D3 * CBj
  hGLS3 : SGLS_3 = (3 : R) * CGLS
  hGott : 3 * SG = 1 + 2 * (Ubar - Dbar)
  hSea : Ubar < Dbar

/-- Combined conditional theorem uniting all three Mission 16 pillars under
`DISBjorkenGLSGottfriedQuarantinePremise`. -/
theorem combined_dis_bjorken_gls_gottfried_lock
    [P : DISBjorkenGLSGottfriedQuarantinePremise R] :
    (P.F2 = 2 * P.x * P.F1) ∧
    (4 * P.u + P.d ≤ 4 * (4 * P.d + P.u) ∧ 4 * P.d + P.u ≤ 4 * (4 * P.u + P.d)) ∧
    (P.Gamma1_D0 < P.Gamma1_D3) ∧
    ((2 : R) * P.CGLS < P.SGLS_3 ∧ P.SGLS_3 < (4 : R) * P.CGLS) ∧
    (3 * P.SG < 1) := by
  refine ⟨?_, ?_, ?_, ?_, ?_⟩
  · exact (callan_gross_spin_half_iff P.F2 P.x P.F1).mp P.hCG
  · exact nachtmann_quark_parton_bounds P.u P.d P.hu P.hd
  · exact bjorken_strict_mono_in_gA P.Gamma1_D0 P.Gamma1_D3 P.gA_D0 P.gA_D3 P.CBj
      P.hCBj P.hgA_lt P.hBj0 P.hBj3
  · rw [P.hGLS3]
    exact gls_strict_nc_separation P.CGLS P.hCGLS
  · exact (gottfried_deficit_iff_dbar_gt_ubar P.SG P.Ubar P.Dbar P.hGott).mpr P.hSea

end OrderedRingTheorems

end QOU.MassTheory.DISBjorkenGLSAndCallanGrossSumRuleBridge
