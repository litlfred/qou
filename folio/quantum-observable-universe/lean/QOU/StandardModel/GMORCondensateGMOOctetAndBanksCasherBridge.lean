import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# GMOR Relation, SU(3) Pseudoscalar Octet GMO Formula, eta-eta' Level Repulsion, and Banks-Casher Condensate Bridge

Pure Stage-T2 (`[CommRing R]` / `[IsStrictOrderedRing R]`) algebraic formalisation of
chiral symmetry breaking in the pseudoscalar nonet:

1. **GMOR Quark-Mass Ratio & `f_K / f_pi` Weighting Theorem:**
   From `m_pi^2 = 2 m_hat B_0` and `m_K^2 = (m_s + m_hat) B_0`, proves the exact
   condensate-free ratio `m_s / m_hat = 2 m_K^2 / m_pi^2 - 1` and proves that `f_K > f_pi`
   strictly lifts the `f_K^2 / f_pi^2`-weighted GMOR ratio upward.
2. **Exact `SU(3)` Pseudoscalar Octet Gell-Mann-Okubo Identity & Mass Hierarchy:**
   From `m_pi^2 = 2 m_hat B_0`, `m_K^2 = (m_s + m_hat) B_0`, `3 m_{eta_8}^2 = 2(2 m_s + m_hat) B_0`,
   proves `4 m_K^2 = 3 m_{eta_8}^2 + m_pi^2` identically and strict ordering
   `0 < m_pi^2 < m_K^2 < m_{eta_8}^2` whenever `0 < m_hat < m_s`.
3. **Exact `eta - eta'` Two-State Level-Repulsion Theorem:**
   For any symmetric `2 x 2` mass-squared matrix with diagonal `(m_{eta_8}^2, m_{eta_0}^2)`
   (`m_{eta_8}^2 < m_{eta_0}^2`), off-diagonal `m_{80}^2 != 0`, and eigenvalues
   `m_eta^2 <= m_{eta'}^2`, proves the exact four-point strict repulsion chain
   `m_eta^2 < m_{eta_8}^2 < m_{eta_0}^2 < m_{eta'}^2` and symmetric squared-mass shifts
   `m_{eta_8}^2 - m_eta^2 = m_{eta'}^2 - m_{eta_0}^2`, explaining why physical `m_eta` sits
   strictly below GMO `m_{eta_8}`.
4. **Banks-Casher Condensate Positivity & Exact RG-Invariant Product Lock:**
   From `(m_u + m_d) * Sigma = f_pi^2 * m_pi^2` and `Sigma = pi * rho(0)`, proves
   `0 < Sigma`, `0 < rho(0)`, and exact RG-invariance `(Z m_u + Z m_d) * (Sigma / Z) = f_pi^2 m_pi^2`.
5. **Chiral-Limit Condensate `F_0 < F_pi` Suppression Theorem:**
   Proves `0 < Sigma_0 < Sigma_GMOR` whenever `0 < F_0 < F_pi`, explaining why the chiral-limit
   FLAG condensate `Sigma_0^(1/3) = 272 MeV` lies strictly below the physical-point GMOR value.
6. **Goldstone Chiral-Limit Theorem (`m_u = m_d = 0 => m_pi = 0`):**
   Proves exact pion masslessness whenever `m_u = m_d = 0` and `f_pi > 0`.

Zero `ℝ`, zero `ℂ`, zero `ℚ`, zero `[Field]`, zero `Matrix`, zero `Classical`,
completely proved, zero custom axioms.
-/

namespace QOU.StandardModel.GMORCondensateGMOOctetAndBanksCasherBridge

/-- Helper: cancel a strictly positive left factor from a strict product inequality. -/
private lemma lt_of_mul_lt_mul_pos_left {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {c a b : R} (hc : 0 < c) (h : c * a < c * b) : a < b := by
  by_contra hnot
  have hle : b ≤ a := le_of_not_gt hnot
  have hba : c * b ≤ c * a := mul_le_mul_of_nonneg_left hle (le_of_lt hc)
  exact not_lt_of_ge hba h

/-- Helper: cancel a strictly positive left factor from an equality. -/
private lemma eq_of_mul_eq_mul_pos_left {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {c a b : R} (hc : 0 < c) (h : c * a = c * b) : a = b := by
  by_contra hne
  rcases lt_or_gt_of_ne hne with hlt | hgt
  · have hm := mul_lt_mul_of_pos_left hlt hc; linarith only [hm, h]
  · have hm := mul_lt_mul_of_pos_left hgt hc; linarith only [hm, h]

/-- Helper: strict square comparison on positive elements. -/
private lemma sq_lt_sq_of_pos {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {a b : R} (ha : 0 < a) (hab : a < b) : a ^ 2 < b ^ 2 := by
  have h : 0 < (b - a) * (b + a) := mul_pos (by linarith only [hab]) (by linarith only [ha, hab])
  have hid : b ^ 2 - a ^ 2 = (b - a) * (b + a) := by ring
  linarith only [h, hid]

/-- Theorem 1 (GMOR Quark-Mass Ratio & `f_K / f_pi` Weighting Theorem):
Over any `[CommRing R]` with strict linear order, given `0 < B0`, `0 < m_hat`, `0 < m_K_sq`,
`0 < f_pi`, `m_pi_sq = 2 * m_hat * B0`, `m_K_sq = (m_s + m_hat) * B0`, and cleared ratios
`m_pi_sq * r_LO = 2 * m_K_sq - m_pi_sq` and
`f_pi^2 * m_pi_sq * r_weighted = 2 * f_K^2 * m_K_sq - f_pi^2 * m_pi_sq`:
1. Exact condensate-free ratio: `m_hat * r_LO = m_s` (`m_s / m_hat = 2 m_K^2 / m_pi^2 - 1`).
2. Strict `f_K > f_pi` uplift: `f_pi < f_K` strictly forces `r_LO < r_weighted`. -/
theorem gmor_quark_mass_ratio_and_fk_weighting_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B0 m_hat m_s m_pi_sq m_K_sq f_pi f_K r_LO r_weighted : R)
    (hB0 : 0 < B0) (hmh : 0 < m_hat) (hmK : 0 < m_K_sq) (hfpi : 0 < f_pi)
    (hpi : m_pi_sq = 2 * m_hat * B0)
    (hK : m_K_sq = (m_s + m_hat) * B0)
    (hrLO : m_pi_sq * r_LO = 2 * m_K_sq - m_pi_sq)
    (hrW : f_pi ^ 2 * m_pi_sq * r_weighted = 2 * f_K ^ 2 * m_K_sq - f_pi ^ 2 * m_pi_sq) :
    (m_hat * r_LO = m_s) ∧
    (f_pi < f_K → r_LO < r_weighted) := by
  have h2B0 : 0 < 2 * B0 := by linarith only [hB0]
  have hmul : (2 * B0) * (m_hat * r_LO) = (2 * B0) * m_s := by
    linear_combination hrLO - r_LO * hpi + 2 * hK - hpi
  have hratio : m_hat * r_LO = m_s := eq_of_mul_eq_mul_pos_left h2B0 hmul
  refine ⟨hratio, ?_⟩
  intro hfK_gt
  have hf_sq : f_pi ^ 2 < f_K ^ 2 := sq_lt_sq_of_pos hfpi hfK_gt
  have hfpi2 : 0 < f_pi ^ 2 := by
    have h := mul_pos hfpi hfpi
    have hid : f_pi ^ 2 = f_pi * f_pi := by ring
    linarith only [h, hid]
  have hmpi2 : 0 < m_pi_sq := by
    have h := mul_pos hmh hB0
    linarith only [hpi, h]
  have hcoeff : 0 < f_pi ^ 2 * m_pi_sq := mul_pos hfpi2 hmpi2
  have hdiff_rhs : 0 < 2 * (f_K ^ 2 - f_pi ^ 2) * m_K_sq :=
    mul_pos (by linarith only [hf_sq]) hmK
  have hdiff_eq : (f_pi ^ 2 * m_pi_sq) * (r_weighted - r_LO) = 2 * (f_K ^ 2 - f_pi ^ 2) * m_K_sq := by
    linear_combination hrW - f_pi ^ 2 * hrLO
  have hz : (f_pi ^ 2 * m_pi_sq) * 0 = 0 := by ring
  have hsub : 0 < r_weighted - r_LO :=
    lt_of_mul_lt_mul_pos_left hcoeff (by linarith only [hdiff_eq, hdiff_rhs, hz])
  linarith only [hsub]

/-- Theorem 2 (Exact `SU(3)` Pseudoscalar Octet GMO Identity & Mass Hierarchy):
Over any `[CommRing R]` with strict linear order, given `0 < B0`, `0 < m_hat < m_s`,
`m_pi_sq = 2 * m_hat * B0`, `m_K_sq = (m_s + m_hat) * B0`, and
`3 * m_eta8_sq = 2 * (2 * m_s + m_hat) * B0`:
1. Exact Gell-Mann-Okubo octet identity: `4 * m_K_sq = 3 * m_eta8_sq + m_pi_sq`.
2. Strict pseudoscalar octet ordering: `0 < m_pi_sq ∧ m_pi_sq < m_K_sq ∧ m_K_sq < m_eta8_sq`. -/
theorem pseudoscalar_octet_gmo_identity_and_hierarchy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (B0 m_hat m_s m_pi_sq m_K_sq m_eta8_sq : R)
    (hB0 : 0 < B0) (hmh : 0 < m_hat) (hms : m_hat < m_s)
    (hpi : m_pi_sq = 2 * m_hat * B0)
    (hK : m_K_sq = (m_s + m_hat) * B0)
    (heta8 : 3 * m_eta8_sq = 2 * (2 * m_s + m_hat) * B0) :
    (4 * m_K_sq = 3 * m_eta8_sq + m_pi_sq) ∧
    (0 < m_pi_sq) ∧
    (m_pi_sq < m_K_sq) ∧
    (m_K_sq < m_eta8_sq) := by
  have hgmo : 4 * m_K_sq = 3 * m_eta8_sq + m_pi_sq := by
    linear_combination 4 * hK - heta8 - hpi
  have hpi_pos : 0 < m_pi_sq := by
    have h := mul_pos hmh hB0
    linarith only [hpi, h]
  have hdiff_pos : 0 < (m_s - m_hat) * B0 := mul_pos (by linarith only [hms]) hB0
  have hpi_lt_K : m_pi_sq < m_K_sq := by
    have hid : m_K_sq - m_pi_sq = (m_s - m_hat) * B0 := by linear_combination hK - hpi
    linarith only [hid, hdiff_pos]
  have hK_lt_eta8 : m_K_sq < m_eta8_sq := by
    have hid3 : 3 * (m_eta8_sq - m_K_sq) = (m_s - m_hat) * B0 := by
      linear_combination heta8 - 3 * hK
    linarith only [hid3, hdiff_pos]
  exact ⟨hgmo, hpi_pos, hpi_lt_K, hK_lt_eta8⟩

/-- Theorem 3 (Exact `eta - eta'` Two-State Level-Repulsion Theorem):
Over any `[CommRing R]` with strict linear order, for any symmetric `2 x 2` mass-squared
matrix with diagonal `m8_sq < m0_sq`, nonzero off-diagonal `m80_sq != 0`, and eigenvalues
`m_eta_sq <= m_etap_sq` satisfying trace `m_eta_sq + m_etap_sq = m8_sq + m0_sq` and
determinant `m_eta_sq * m_etap_sq = m8_sq * m0_sq - m80_sq^2`:
1. Exact characteristic-polynomial identities:
   `(m8_sq - m_eta_sq) * (m_etap_sq - m8_sq) = m80_sq^2` and
   `(m0_sq - m_eta_sq) * (m_etap_sq - m0_sq) = m80_sq^2`.
2. Symmetric squared-mass repulsion shifts: `m8_sq - m_eta_sq = m_etap_sq - m0_sq`.
3. Strict four-point level repulsion: `m_eta_sq < m8_sq ∧ m8_sq < m0_sq ∧ m0_sq < m_etap_sq`
   (rigorously explaining why physical `m_eta` sits strictly below GMO `m_{eta_8}`). -/
theorem eta_etap_two_state_level_repulsion_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (m8_sq m0_sq m80_sq m_eta_sq m_etap_sq : R)
    (hdiag : m8_sq < m0_sq)
    (hmix : m80_sq ≠ 0)
    (hord : m_eta_sq ≤ m_etap_sq)
    (htr : m_eta_sq + m_etap_sq = m8_sq + m0_sq)
    (hdet : m_eta_sq * m_etap_sq = m8_sq * m0_sq - m80_sq ^ 2) :
    ((m8_sq - m_eta_sq) * (m_etap_sq - m8_sq) = m80_sq ^ 2) ∧
    ((m0_sq - m_eta_sq) * (m_etap_sq - m0_sq) = m80_sq ^ 2) ∧
    (m8_sq - m_eta_sq = m_etap_sq - m0_sq) ∧
    (m_eta_sq < m8_sq ∧ m8_sq < m0_sq ∧ m0_sq < m_etap_sq) := by
  have hchar8 : (m8_sq - m_eta_sq) * (m_etap_sq - m8_sq) = m80_sq ^ 2 := by
    linear_combination m8_sq * htr - hdet
  have hchar0 : (m0_sq - m_eta_sq) * (m_etap_sq - m0_sq) = m80_sq ^ 2 := by
    linear_combination m0_sq * htr - hdet
  have hsym : m8_sq - m_eta_sq = m_etap_sq - m0_sq := by linarith only [htr]
  have hm80_pos : 0 < m80_sq ^ 2 := by
    have hid : m80_sq ^ 2 = m80_sq * m80_sq := by ring
    rcases lt_or_gt_of_ne hmix with hneg | hpos
    · have h := mul_pos_of_neg_of_neg hneg hneg; linarith only [h, hid]
    · have h := mul_pos hpos hpos; linarith only [h, hid]
  have heta_lt_m8 : m_eta_sq < m8_sq := by
    by_contra hnot
    have hge : m8_sq ≤ m_eta_sq := le_of_not_gt hnot
    have hle1 : m8_sq - m_eta_sq ≤ 0 := by linarith only [hge]
    have hge2 : 0 ≤ m_etap_sq - m8_sq := by linarith only [hge, hord]
    have hnp : (m8_sq - m_eta_sq) * (m_etap_sq - m8_sq) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle1 hge2
    linarith only [hchar8, hm80_pos, hnp]
  have hm0_lt_etap : m0_sq < m_etap_sq := by linarith only [hsym, heta_lt_m8]
  exact ⟨hchar8, hchar0, hsym, ⟨heta_lt_m8, hdiag, hm0_lt_etap⟩⟩

/-- Theorem 4 (Banks-Casher Condensate Positivity & Exact RG-Invariant Product Lock):
Over any `[CommRing R]` with strict linear order, given `0 < pi_val`, `0 < f_pi`, `0 < m_pi`,
`0 < m_u`, `0 < m_d`, `0 < Z`, GMOR `(m_u + m_d) * Sigma = f_pi^2 * m_pi^2`,
Banks-Casher `Sigma = pi_val * rho0`, and RG rescaling `m_u' = Z * m_u`, `m_d' = Z * m_d`,
`Z * Sigma' = Sigma`:
1. Strict positivity of chiral condensate `0 < Sigma` and Dirac zero-mode density `0 < rho0`.
2. Exact RG invariance: `(m_u' + m_d') * Sigma' = (m_u + m_d) * Sigma` and
   `(m_u' + m_d') * Sigma' = f_pi^2 * m_pi^2`. -/
theorem banks_casher_condensate_positivity_and_rg_invariant_lock
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (pi_val f_pi m_pi m_u m_d Sigma rho0 Z m_u' m_d' Sigma' : R)
    (hpi : 0 < pi_val) (hfpi : 0 < f_pi) (hmpi : 0 < m_pi)
    (hmu : 0 < m_u) (hmd : 0 < m_d) (hZ : 0 < Z)
    (hgmor : (m_u + m_d) * Sigma = f_pi ^ 2 * m_pi ^ 2)
    (hbc : Sigma = pi_val * rho0)
    (hmu' : m_u' = Z * m_u) (hmd' : m_d' = Z * m_d) (hSig' : Z * Sigma' = Sigma) :
    (0 < Sigma) ∧
    (0 < rho0) ∧
    ((m_u' + m_d') * Sigma' = (m_u + m_d) * Sigma) ∧
    ((m_u' + m_d') * Sigma' = f_pi ^ 2 * m_pi ^ 2) := by
  have hfpi2 : 0 < f_pi ^ 2 := by
    have h := mul_pos hfpi hfpi
    have hid : f_pi ^ 2 = f_pi * f_pi := by ring
    linarith only [h, hid]
  have hmpi2 : 0 < m_pi ^ 2 := by
    have h := mul_pos hmpi hmpi
    have hid : m_pi ^ 2 = m_pi * m_pi := by ring
    linarith only [h, hid]
  have hmud : 0 < m_u + m_d := by linarith only [hmu, hmd]
  have hSig_pos : 0 < Sigma := by
    have hrhs : 0 < f_pi ^ 2 * m_pi ^ 2 := mul_pos hfpi2 hmpi2
    have hz : (m_u + m_d) * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left hmud (by linarith only [hgmor, hrhs, hz])
  have hrho_pos : 0 < rho0 := by
    have hz : pi_val * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left hpi (by linarith only [hbc, hSig_pos, hz])
  have hrg : (m_u' + m_d') * Sigma' = (m_u + m_d) * Sigma := by
    linear_combination Sigma' * (hmu' + hmd') + (m_u + m_d) * hSig'
  have hrg_fpi : (m_u' + m_d') * Sigma' = f_pi ^ 2 * m_pi ^ 2 := by
    linarith only [hrg, hgmor]
  exact ⟨hSig_pos, hrho_pos, hrg, hrg_fpi⟩

/-- Theorem 5 (Chiral-Limit Condensate `F_0 < F_pi` Suppression Theorem):
Over any `[CommRing R]` with strict linear order, given `0 < F0 < F_pi`, `0 < m_pi_sq`,
`0 < m_hat`, `2 * m_hat * Sigma_GMOR = F_pi^2 * m_pi_sq`, and `2 * m_hat * Sigma_0 = F0^2 * m_pi_sq`:
`0 < Sigma_0 ∧ Sigma_0 < Sigma_GMOR` strictly. -/
theorem chiral_limit_condensate_f0_suppression_theorem
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (F0 F_pi m_pi_sq m_hat Sigma_0 Sigma_GMOR : R)
    (hF0 : 0 < F0) (hF_lt : F0 < F_pi) (hmpi : 0 < m_pi_sq) (hmh : 0 < m_hat)
    (hS0 : 2 * m_hat * Sigma_0 = F0 ^ 2 * m_pi_sq)
    (hSg : 2 * m_hat * Sigma_GMOR = F_pi ^ 2 * m_pi_sq) :
    0 < Sigma_0 ∧ Sigma_0 < Sigma_GMOR := by
  have h2mh : 0 < 2 * m_hat := by linarith only [hmh]
  have hF02 : 0 < F0 ^ 2 := by
    have h := mul_pos hF0 hF0
    have hid : F0 ^ 2 = F0 * F0 := by ring
    linarith only [h, hid]
  have hS0_pos : 0 < Sigma_0 := by
    have hrhs : 0 < F0 ^ 2 * m_pi_sq := mul_pos hF02 hmpi
    have hz : (2 * m_hat) * 0 = 0 := by ring
    exact lt_of_mul_lt_mul_pos_left h2mh (by linarith only [hS0, hrhs, hz])
  have hF_sq : F0 ^ 2 < F_pi ^ 2 := sq_lt_sq_of_pos hF0 hF_lt
  have hmul_lt : (2 * m_hat) * Sigma_0 < (2 * m_hat) * Sigma_GMOR := by
    have hr : F0 ^ 2 * m_pi_sq < F_pi ^ 2 * m_pi_sq := mul_lt_mul_of_pos_right hF_sq hmpi
    linarith only [hS0, hSg, hr]
  exact ⟨hS0_pos, lt_of_mul_lt_mul_pos_left h2mh hmul_lt⟩

/-- Theorem 6 (Goldstone Chiral-Limit Theorem `m_u = m_d = 0 => m_pi = 0`):
Over any `[CommRing R]` with strict linear order, given `0 < f_pi`, `(m_u + m_d) * Sigma = f_pi^2 * m_pi^2`,
and `m_u = 0 ∧ m_d = 0`, the pion mass vanishes identically (`m_pi = 0`). -/
theorem gmor_chiral_limit_goldstone_vanishing
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (f_pi m_pi m_u m_d Sigma : R)
    (hfpi : 0 < f_pi) (hmu : m_u = 0) (hmd : m_d = 0)
    (hgmor : (m_u + m_d) * Sigma = f_pi ^ 2 * m_pi ^ 2) :
    m_pi = 0 := by
  have hfpi2 : 0 < f_pi ^ 2 := by
    have h := mul_pos hfpi hfpi
    have hid : f_pi ^ 2 = f_pi * f_pi := by ring
    linarith only [h, hid]
  rw [hmu, hmd] at hgmor
  have h0 : f_pi ^ 2 * m_pi ^ 2 = f_pi ^ 2 * 0 := by linear_combination -hgmor
  have hmpi2 : m_pi ^ 2 = 0 := eq_of_mul_eq_mul_pos_left hfpi2 h0
  by_contra hne
  have hid : m_pi ^ 2 = m_pi * m_pi := by ring
  rcases lt_or_gt_of_ne hne with hneg | hpos
  · have h := mul_pos_of_neg_of_neg hneg hneg; linarith only [h, hid, hmpi2]
  · have h := mul_pos hpos hpos; linarith only [h, hid, hmpi2]

end QOU.StandardModel.GMORCondensateGMOOctetAndBanksCasherBridge
