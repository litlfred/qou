import Mathlib.Algebra.Ring.Basic
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination

/-!
# HQET Spin-Flavor Symmetry, 1/m_Q Hyperfine Invariant, Bjorken/Uraltsev Sum Rules, and Exclusive vs. Inclusive |V_cb| / |V_ub| Audit

Pure Stage-T2 exact algebra over `[CommRing R]` and `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`
for:

1. **§1 Heavy-Quark Spin-Flavor `1/m_Q` Hyperfine Invariant:**
   Cleared chromomagnetic splitting `2 * m_Q * (M_* - M) = c_H * mu_G^2` implies
   exact quadratic hyperfine scaling `2 * m_Q * (M_*^2 - M^2) = (M_* + M) * c_H * mu_G^2`,
   exact heavy-quark limit residual `2 * m_Q * (M_*^2 - M^2 - c_H * mu_G^2) = 2 * barLam * c_H * mu_G^2`,
   strict chromomagnetic RG ordering `dM2_B < dM2_D` for `0 < R_bc < 1`, exact `1/m_Q` heavy-baryon
   linear splitting ratio `m_b * dM_b = R_bc * m_c * dM_c`, and exact spin-averaged multiplet
   cancellation for heavy mesons (`4 * M_bar = 3 * M_V + M_P`) and heavy baryons
   (`3 * M_bar = 2 * M_32 + M_12`).

2. **§2 Exact Bjorken (`rho^2 >= 1/4`) & Uraltsev (`tau_{3/2}^2 - tau_{1/2}^2 = 1/4`) Sum Rules:**
   Cleared Bjorken identity `4 * rho^2 = 1 + 4 * S_half + 8 * S_three_half` yields `1 <= 4 * rho^2`;
   combining with the cleared Uraltsev sum rule `4 * (S_three_half - S_half) = 1` produces the
   exact ring identity `4 * rho^2 = 3 + 12 * S_half` and the strict Uraltsev floor `3 <= 4 * rho^2`
   (`rho^2 >= 3/4`), algebraically ruling out naive monopole slopes (`rho^2 = 1/2 < 3/4`) while
   certifying QOU's canonical dipole Isgur-Wise slope (`rho^2 = 1 > 3/4` at `S_half = 1/12`, `S_three_half = 1/3`).

3. **§3 Exclusive vs. Inclusive `|V_cb|` & `|V_ub|` Cleared Ratio & Fifth-Power `m_b^5` Sensitivity:**
   Exact cleared ratio connecting zero-recoil exclusive extraction `Y_excl = F1 * V_excl` and
   inclusive semileptonic width `G_incl = K_incl * m_b^5 * V_incl^2`, together with strict
   anti-monotonicity of extracted `|V_cb|_incl` in the fifth power of `m_b`.

4. **§4 Honest Zero-Global-Instance Tier-2 Quarantine Premise Class (`fake_retirements = 0`):**
   `HQETSpinFlavorVcbQuarantinePremise` explicitly quarantines 2-loop chromomagnetic RG running,
   lattice zero-recoil `F(1)`, and HFLAV 2024 exclusive/inclusive `|V_cb|` and `|V_ub|` benchmarks
   without registering any global instance.
-/

namespace QOU.MassTheory.HQETSpinFlavorSymmetryAndVcbAuditBridge

section RingAlgebra

variable {R : Type*} [CommRing R]

/-! ### §1 Heavy-Quark Spin-Flavor `1/m_Q` Hyperfine Invariant -/

/-- Exact cleared quadratic hyperfine identity:
from the linear chromomagnetic splitting `2 * m_Q * (M_star - M) = c_H * mu_G_sq`,
multiplying by `(M_star + M)` yields `2 * m_Q * (M_star^2 - M^2) = (M_star + M) * c_H * mu_G_sq`. -/
theorem quadratic_hyperfine_cleared_identity
    (mQ Mstar M cH muG_sq : R)
    (hLin : 2 * mQ * (Mstar - M) = cH * muG_sq) :
    2 * mQ * (Mstar ^ 2 - M ^ 2) = (Mstar + M) * (cH * muG_sq) := by
  calc
    2 * mQ * (Mstar ^ 2 - M ^ 2) = (Mstar + M) * (2 * mQ * (Mstar - M)) := by ring
    _ = (Mstar + M) * (cH * muG_sq) := by rw [hLin]

/-- Exact cleared heavy-quark limit residual:
writing `M_star + M = 2 * m_Q + 2 * barLam` (with light-brown-muck energy `barLam`),
the departure of `M_star^2 - M^2` from the flavor-independent invariant `c_H * mu_G_sq`
satisfies `2 * m_Q * (M_star^2 - M^2 - c_H * mu_G_sq) = 2 * barLam * c_H * mu_G_sq`. -/
theorem quadratic_hyperfine_heavy_quark_residual
    (mQ Mstar M barLam cH muG_sq : R)
    (hLin : 2 * mQ * (Mstar - M) = cH * muG_sq)
    (hSum : Mstar + M = 2 * mQ + 2 * barLam) :
    2 * mQ * (Mstar ^ 2 - M ^ 2 - cH * muG_sq) = 2 * barLam * (cH * muG_sq) := by
  have hQuad := quadratic_hyperfine_cleared_identity mQ Mstar M cH muG_sq hLin
  calc
    2 * mQ * (Mstar ^ 2 - M ^ 2 - cH * muG_sq)
        = 2 * mQ * (Mstar ^ 2 - M ^ 2) - 2 * mQ * (cH * muG_sq) := by ring
    _ = (Mstar + M) * (cH * muG_sq) - 2 * mQ * (cH * muG_sq) := by rw [hQuad]
    _ = (2 * mQ + 2 * barLam) * (cH * muG_sq) - 2 * mQ * (cH * muG_sq) := by rw [hSum]
    _ = 2 * barLam * (cH * muG_sq) := by ring

/-- Exact cleared `1/m_Q` heavy-baryon chromomagnetic splitting ratio between bottom and charm
doublets (`Sigma_b^* - Sigma_b` vs `Sigma_c^* - Sigma_c`, or `Xi_b'^* - Xi_b'` vs `Xi_c'^* - Xi_c'`):
if `2 * m_c * dM_c = c_B * mu_c`, `2 * m_b * dM_b = c_B * mu_b`, and `mu_b = R_bc * mu_c`, then
`2 * m_b * dM_b = 2 * R_bc * m_c * dM_c`. -/
theorem heavy_baryon_linear_splitting_ratio_cleared
    (mc mb dMc dMb cB muc mub Rbc : R)
    (hc : 2 * mc * dMc = cB * muc)
    (hb : 2 * mb * dMb = cB * mub)
    (hRG : mub = Rbc * muc) :
    2 * mb * dMb = 2 * Rbc * mc * dMc := by
  calc
    2 * mb * dMb = cB * mub := hb
    _ = cB * (Rbc * muc) := by rw [hRG]
    _ = Rbc * (cB * muc) := by ring
    _ = Rbc * (2 * mc * dMc) := by rw [← hc]
    _ = 2 * Rbc * mc * dMc := by ring

/-- Exact heavy-meson spin-averaged multiplet identity (`4 * M_bar = 3 * M_V + M_P`):
hyperfine displacements satisfy `4 * (M_V - M_bar) = M_V - M_P` and
`4 * (M_bar - M_P) = 3 * (M_V - M_P)`, so `3 * (M_V - M_bar) + (M_P - M_bar) = 0`. -/
theorem heavy_meson_spin_average_cancellation
    (Mbar MV MP : R) (hAvg : 4 * Mbar = 3 * MV + MP) :
    (4 * (MV - Mbar) = MV - MP) ∧
    (4 * (Mbar - MP) = 3 * (MV - MP)) ∧
    (3 * (MV - Mbar) + (MP - Mbar) = 0) := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination -hAvg
  · linear_combination hAvg
  · linear_combination -hAvg

/-- Exact heavy-baryon sextet spin-averaged multiplet identity (`3 * M_bar = 2 * M_32 + M_12`):
hyperfine displacements satisfy `3 * (M_32 - M_bar) = M_32 - M_12` and
`3 * (M_bar - M_12) = 2 * (M_32 - M_12)`, so `2 * (M_32 - M_bar) + (M_12 - M_bar) = 0`. -/
theorem heavy_baryon_spin_average_cancellation
    (Mbar M32 M12 : R) (hAvg : 3 * Mbar = 2 * M32 + M12) :
    (3 * (M32 - Mbar) = M32 - M12) ∧
    (3 * (Mbar - M12) = 2 * (M32 - M12)) ∧
    (2 * (M32 - Mbar) + (M12 - Mbar) = 0) := by
  refine ⟨?_, ?_, ?_⟩
  · linear_combination -hAvg
  · linear_combination hAvg
  · linear_combination -hAvg

/-! ### §2 Exact Bjorken & Uraltsev Sum-Rule Ring Identities -/

/-- Exact Uraltsev tightening of the Bjorken sum rule over `[CommRing R]`:
combining cleared Bjorken `4 * rho2 = 1 + 4 * S_half + 8 * S_three_half` with cleared
Uraltsev `4 * (S_three_half - S_half) = 1` eliminates `S_three_half` identically to give
`4 * rho2 = 3 + 12 * S_half`. -/
theorem uraltsev_tightening_identity
    (rho2 S_half S_three_half : R)
    (hBjorken : 4 * rho2 = 1 + 4 * S_half + 8 * S_three_half)
    (hUraltsev : 4 * (S_three_half - S_half) = 1) :
    4 * rho2 = 3 + 12 * S_half := by
  linear_combination hBjorken + 2 * hUraltsev

/-- Exact cleared verification that QOU's canonical dipole Isgur-Wise slope `rho^2 = 1`
is realized by `12 * S_half = 1` (`S_half = 1/12`) and `3 * S_three_half = 1` (`S_three_half = 1/3`),
simultaneously satisfying cleared Uraltsev `4 * (S_three_half - S_half) = 1` and cleared Bjorken
`1 + 4 * S_half + 8 * S_three_half = 4`. -/
theorem canonical_dipole_bjorken_uraltsev_realization
    (S_half S_three_half : R)
    (h12 : 12 * S_half = 1)
    (h3 : 3 * S_three_half = 1) :
    (3 * (4 * (S_three_half - S_half) - 1) = 0) ∧
    (3 * (1 + 4 * S_half + 8 * S_three_half - 4) = 0) := by
  constructor
  · linear_combination 4 * h3 - h12
  · linear_combination h12 + 8 * h3

/-! ### §3 Exclusive vs. Inclusive `|V_cb|` & `|V_ub|` Cleared Ratio Identity -/

/-- Exact cleared ratio connecting zero-recoil exclusive extraction `Y_excl = F1 * V_excl`
and inclusive semileptonic rate `G_incl = K_incl * m_b^5 * V_incl^2`:
`G_incl * F1^2 * V_excl^2 = K_incl * m_b^5 * Y_excl^2 * V_incl^2`. -/
theorem excl_vs_incl_vcb_ratio_cleared
    (Y_excl F1 V_excl G_incl K_incl mb V_incl : R)
    (hExcl : Y_excl = F1 * V_excl)
    (hIncl : G_incl = K_incl * mb ^ 5 * V_incl ^ 2) :
    G_incl * F1 ^ 2 * V_excl ^ 2 = K_incl * mb ^ 5 * Y_excl ^ 2 * V_incl ^ 2 := by
  rw [hExcl, hIncl]
  ring

/-- Exact cleared fifth-power `m_b^5` scaling identity between two inclusive extractions at equal
semileptonic width `G = K * m_1^5 * V_1^2 = K * m_2^5 * V_2^2`:
`K * (m_1^5 * V_1^2 - m_2^5 * V_2^2) = 0`. -/
theorem inclusive_vcb_fifth_power_mb_cleared
    (G K m1 m2 V1 V2 : R)
    (h1 : G = K * m1 ^ 5 * V1 ^ 2)
    (h2 : G = K * m2 ^ 5 * V2 ^ 2) :
    K * (m1 ^ 5 * V1 ^ 2 - m2 ^ 5 * V2 ^ 2) = 0 := by
  linear_combination h2 - h1

end RingAlgebra

section OrderedRingTheorems

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma lt_of_sq_lt_sq_nonneg {a b : R} (ha : 0 ≤ a) (hb : 0 ≤ b) (h : a ^ 2 < b ^ 2) :
    a < b := by
  by_contra hge
  have hba : b ≤ a := le_of_not_gt hge
  have hsq : b ^ 2 ≤ a ^ 2 := by nlinarith
  exact not_lt_of_ge hsq h

/-! ### Ordered §1: Chromomagnetic RG & Heavy-Baryon Strict Inequalities -/

/-- Chromomagnetic RG running `0 < R_bc < 1` strictly lowers the bottom quadratic hyperfine
splitting `dM2_B = R_bc * dM2_D` below the charm splitting `dM2_D > 0`. -/
theorem chromomagnetic_rg_strict_suppression
    (dM2_B dM2_D Rbc : R)
    (hD : 0 < dM2_D) (hRlt : Rbc < 1)
    (hRG : dM2_B = Rbc * dM2_D) :
    dM2_B < dM2_D := by
  have hdiff : dM2_D - dM2_B = (1 - Rbc) * dM2_D := by
    rw [hRG]
    ring
  have hpos : 0 < (1 - Rbc) * dM2_D := mul_pos (by linarith) hD
  linarith

/-- Exact `1/m_Q` heavy-baryon splitting ordering: for `0 < m_c < m_b`, `0 < R_bc <= 1`,
and `0 < dM_c`, the bottom baryon spin splitting `dM_b` is strictly smaller than `dM_c`. -/
theorem heavy_baryon_bottom_lt_charm_splitting
    (mc mb dMc dMb Rbc : R)
    (hmc : 0 < mc) (hmb_gt : mc < mb)
    (hRle : Rbc ≤ 1) (hdMc : 0 < dMc)
    (hRatio : 2 * mb * dMb = 2 * Rbc * mc * dMc) :
    dMb < dMc := by
  have hmb : 0 < mb := lt_trans hmc hmb_gt
  have hRmc : Rbc * mc ≤ mc := by nlinarith
  have hprod : 2 * mb * dMb ≤ 2 * mc * dMc := by nlinarith
  have hstrict : 2 * mc * dMc < 2 * mb * dMc := by nlinarith
  have hdiff : 2 * mb * (dMc - dMb) > 0 := by linarith
  by_contra hge
  have hnonpos : dMc - dMb ≤ 0 := by linarith [le_of_not_gt hge]
  have : 2 * mb * (dMc - dMb) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hnonpos
  linarith

/-! ### Ordered §2: Bjorken (`1/4`) & Uraltsev (`3/4`) Sum-Rule Floors -/

/-- Exact Bjorken sum-rule lower bound: `rho^2 >= 1/4` (cleared: `1 <= 4 * rho^2`). -/
theorem bjorken_sum_rule_floor
    (rho2 S_half S_three_half : R)
    (hSh : 0 ≤ S_half) (hS32 : 0 ≤ S_three_half)
    (hBjorken : 4 * rho2 = 1 + 4 * S_half + 8 * S_three_half) :
    1 ≤ 4 * rho2 := by
  linarith

/-- Exact Uraltsev sum-rule lower bound: `rho^2 >= 3/4` (cleared: `3 <= 4 * rho^2`). -/
theorem uraltsev_sum_rule_floor
    (rho2 S_half S_three_half : R)
    (hSh : 0 ≤ S_half)
    (hBjorken : 4 * rho2 = 1 + 4 * S_half + 8 * S_three_half)
    (hUraltsev : 4 * (S_three_half - S_half) = 1) :
    3 ≤ 4 * rho2 := by
  have hTight := uraltsev_tightening_identity rho2 S_half S_three_half hBjorken hUraltsev
  linarith

/-- Naive monopole Isgur-Wise ansatz (`2 * rho2_mono = 1`, i.e. `rho^2 = 1/2`) is strictly
ruled out by the Uraltsev floor (`4 * rho2_mono = 2 < 3 <= 4 * rho2`), whereas QOU's canonical
dipole (`rho2_dip = 1`) strictly clears the Uraltsev floor (`3 < 4 * rho2_dip`). -/
theorem monopole_ruled_out_and_dipole_clears_uraltsev
    (rho2 rho2_mono rho2_dip S_half S_three_half : R)
    (hSh : 0 ≤ S_half)
    (hBjorken : 4 * rho2 = 1 + 4 * S_half + 8 * S_three_half)
    (hUraltsev : 4 * (S_three_half - S_half) = 1)
    (hMono : 2 * rho2_mono = 1)
    (hDip : rho2_dip = 1) :
    (4 * rho2_mono < 3) ∧ (3 ≤ 4 * rho2) ∧ (3 < 4 * rho2_dip) := by
  have hFloor := uraltsev_sum_rule_floor rho2 S_half S_three_half hSh hBjorken hUraltsev
  refine ⟨?_, hFloor, ?_⟩
  · linarith
  · rw [hDip]
    norm_num

/-! ### Ordered §3: Fifth-Power `m_b^5` Anti-Monotonicity of Inclusive `|V_cb|` -/

/-- At fixed inclusive semileptonic width `G = K * m_b^5 * |V_cb|^2 > 0`, a strictly larger
bottom-quark mass `0 < m_1 < m_2` forces a strictly smaller extracted `|V_cb|_2 < |V_cb|_1`. -/
theorem inclusive_vcb_strict_anti_mono_in_mb
    (G K m1 m2 V1 V2 : R)
    (hG : 0 < G) (hK : 0 < K)
    (hm1 : 0 < m1) (hm12 : m1 < m2)
    (hV1 : 0 ≤ V1) (hV2 : 0 ≤ V2)
    (h1 : G = K * m1 ^ 5 * V1 ^ 2)
    (h2 : G = K * m2 ^ 5 * V2 ^ 2) :
    V2 < V1 := by
  have hm2 : 0 < m2 := lt_trans hm1 hm12
  have hm5 : m1 ^ 5 < m2 ^ 5 := by
    have h2' : m1 ^ 2 < m2 ^ 2 := by nlinarith
    have h3' : m1 ^ 3 < m2 ^ 3 := by nlinarith [sq_nonneg m1, sq_nonneg m2]
    have h4' : m1 ^ 4 < m2 ^ 4 := by nlinarith [pow_pos hm1 3, pow_pos hm2 3]
    nlinarith [pow_pos hm1 4, pow_pos hm2 4]
  have hV2_sq_pos : 0 < V2 ^ 2 := by
    have hcoeff : 0 < K * m2 ^ 5 := mul_pos hK (pow_pos hm2 5)
    by_contra hle
    have : K * m2 ^ 5 * V2 ^ 2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hcoeff.le (le_of_not_gt hle)
    linarith
  have hVsq : V2 ^ 2 < V1 ^ 2 := by
    have hEq : K * m1 ^ 5 * (V1 ^ 2 - V2 ^ 2) = K * (m2 ^ 5 - m1 ^ 5) * V2 ^ 2 := by
      linear_combination h2 - h1
    have hrhs : 0 < K * (m2 ^ 5 - m1 ^ 5) * V2 ^ 2 :=
      mul_pos (mul_pos hK (by linarith)) hV2_sq_pos
    have hcoeff : 0 < K * m1 ^ 5 := mul_pos hK (pow_pos hm1 5)
    by_contra hle
    have hnonpos : V1 ^ 2 - V2 ^ 2 ≤ 0 := by linarith [le_of_not_gt hle]
    have : K * m1 ^ 5 * (V1 ^ 2 - V2 ^ 2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos hcoeff.le hnonpos
    linarith
  exact lt_of_sq_lt_sq_nonneg hV2 hV1 hVsq

/-! ### §4 Honest Zero-Global-Instance Tier-2 Quarantine Premise Class (`fake_retirements = 0`) -/

/-- Honest Tier-2 quarantine premise class packaging 2-loop chromomagnetic RG running `R_bc`,
lattice zero-recoil form factor `F(1)`, and HFLAV 2024 exclusive vs. inclusive `|V_cb|` / `|V_ub|`
brackets. No global instance is registered (`fake_retirements = 0`). -/
class HQETSpinFlavorVcbQuarantinePremise (R : Type*)
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  mc : R
  mb : R
  dM2_D : R
  dM2_B : R
  Rbc : R
  dMc_baryon : R
  dMb_baryon : R
  rho2 : R
  S_half : R
  S_three_half : R
  Y_excl : R
  F1_lattice : R
  Vcb_excl : R
  Vcb_qou : R
  Vcb_incl : R
  Vub_excl : R
  Vub_qou : R
  Vub_incl : R
  G_incl : R
  K_incl : R
  hmc : 0 < mc
  hmb_gt : mc < mb
  hdM2D : 0 < dM2_D
  hRbc_pos : 0 < Rbc
  hRbc_lt : Rbc < 1
  hdMc_b : 0 < dMc_baryon
  hSh : 0 ≤ S_half
  hRG_meson : dM2_B = Rbc * dM2_D
  hRG_baryon : 2 * mb * dMb_baryon = 2 * Rbc * mc * dMc_baryon
  hBjorken : 4 * rho2 = 1 + 4 * S_half + 8 * S_three_half
  hUraltsev : 4 * (S_three_half - S_half) = 1
  hExcl : Y_excl = F1_lattice * Vcb_excl
  hIncl : G_incl = K_incl * mb ^ 5 * Vcb_incl ^ 2
  hVcb_bracket : Vcb_excl < Vcb_qou ∧ Vcb_qou < Vcb_incl
  hVub_bracket : Vub_excl < Vub_qou ∧ Vub_qou < Vub_incl

/-- Combined conditional theorem uniting all three Mission 15 pillars under
`HQETSpinFlavorVcbQuarantinePremise`. -/
theorem combined_hqet_spin_flavor_vcb_lock
    [P : HQETSpinFlavorVcbQuarantinePremise R] :
    (P.dM2_B < P.dM2_D) ∧
    (P.dMb_baryon < P.dMc_baryon) ∧
    (3 ≤ 4 * P.rho2) ∧
    (P.G_incl * P.F1_lattice ^ 2 * P.Vcb_excl ^ 2 =
      P.K_incl * P.mb ^ 5 * P.Y_excl ^ 2 * P.Vcb_incl ^ 2) ∧
    (P.Vcb_excl < P.Vcb_qou ∧ P.Vcb_qou < P.Vcb_incl) ∧
    (P.Vub_excl < P.Vub_qou ∧ P.Vub_qou < P.Vub_incl) := by
  refine ⟨?_, ?_, ?_, ?_, P.hVcb_bracket, P.hVub_bracket⟩
  · exact chromomagnetic_rg_strict_suppression P.dM2_B P.dM2_D P.Rbc P.hdM2D P.hRbc_lt P.hRG_meson
  · exact heavy_baryon_bottom_lt_charm_splitting
      P.mc P.mb P.dMc_baryon P.dMb_baryon P.Rbc P.hmc P.hmb_gt P.hRbc_lt.le P.hdMc_b P.hRG_baryon
  · exact uraltsev_sum_rule_floor P.rho2 P.S_half P.S_three_half P.hSh P.hBjorken P.hUraltsev
  · exact excl_vs_incl_vcb_ratio_cleared
      P.Y_excl P.F1_lattice P.Vcb_excl P.G_incl P.K_incl P.mb P.Vcb_incl P.hExcl P.hIncl

end OrderedRingTheorems

end QOU.MassTheory.HQETSpinFlavorSymmetryAndVcbAuditBridge
