/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring

/-!
# Zero-Fit `N43` Wave-12: Giant Quadrupole & Dipole Collective Resonances (`ISGQR`, `IVGDR`), Thomas–Reiche–Kuhn Sum Rule & Goldhaber–Teller / Steinwedel–Jensen Crossover

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero empirical literals, zero unproved placeholders) backing
`giant_resonances_isgqr_ivgdr_and_trk_probe.py`:

1. **§1 — Exact Thomas–Reiche–Kuhn (`TRK`) Isospin Symmetry & Maximum-at-`N = Z` Theorem:**
   - Exact identity `4 N Z = (N + Z)² - (N - Z)²`.
   - Proves `4 N Z ≤ A²` with equality iff `N = Z`, strict drop for neutron excess `N ≠ Z`,
     and strict positivity of the meson-exchange enhancement factor `(1 + κ)`.

2. **§2 — Exact Cauchy–Schwarz Moment Ordering (`m_0² ≤ m_1 m_{-1}`) & Centroid Hierarchy (`E_{-1} ≤ E_1`):**
   - Proves the exact 2-state cleared Cauchy–Schwarz inequality `(w_1 + w_2)² e_1 e_2 ≤ (w_1 e_1 + w_2 e_2)(w_1 e_2 + w_2 e_1)`
     with exact single-state saturation iff `e_1 = e_2`.
   - Proves that `m_0² ≤ m_1 m_{-1}` implies `E_{-1}² ≤ E_1²` (`E_{-1} = √(m_1 / m_{-1}) ≤ m_1 / m_0 = E_1`),
     with strict inequality for fragmented strength.

3. **§3 — Exact `ISGQR` Relativistic Effective-Mass Enhancement & Landau vs Dirac Hierarchy:**
   - Proves `M* < M -> E_GQR(M*)² > 2 (ħ ω_0)²` and strict antitonicity in `M*`.
   - Proves relativistic Landau effective mass `M_L* = √(k_F² + M_D*²)` strictly exceeds Dirac
     effective mass `M_D*` (`M_D* < M_L*`), making Landau-mass `ISGQR` strictly softer than
     Dirac-mass `ISGQR`, and proves finite-nucleus density averaging brackets bulk and free mass
     (`y_bulk < y_fin < 1`).

4. **§4 — Exact Migdal–TRK Product Identity & Goldhaber–Teller / Steinwedel–Jensen Crossover:**
   - Proves exact cancellation of `8 π / 9` in the Migdal–TRK product identity:
     `m_N A (α_D E_GDR²) = (ħ c)² e² N Z (1 + κ)`.
   - Proves exact Myers–Swiatecki harmonic crossover `E_GDR² (E_SJ² + E_GT²) = E_SJ² E_GT²`
     is strictly softer than both pure limits (`E_GDR² < E_SJ²` and `E_GDR² < E_GT²`),
     hits `2 E_GDR² = E_SJ²` at exact crossover `E_SJ² = E_GT²` (`A_cross ≈ 38.6 ≈ 40Ca`),
     and flips dominance smoothly across `A_cross`.

-- Ref: [berman1975] B. L. Berman, S. C. Fultz, Rev. Mod. Phys. 47 (1975) 713–761
-- Ref: [myers1977] W. D. Myers, W. J. Swiatecki, T. Kodama, L. J. El-Jaick, E. R. Hilf,
--   Phys. Rev. C 15 (1977) 2032–2043
-- Ref: [bohigas1979] O. Bohigas, A. M. Lane, J. Martorell, Phys. Rep. 51 (1979) 267–316
-- Ref: [blaizot1980] J. P. Blaizot, Phys. Rep. 64 (1980) 171–248
-- Ref: [jaminon1989] M. Jaminon, C. Mahaux, Phys. Rev. C 40 (1989) 354–367
-- Ref: [lipparini1989] E. Lipparini, S. Stringari, Phys. Rep. 175 (1989) 103–261
-- Ref: [ring2001] P. Ring, Z.-Y. Ma, N. Van Giai, D. Vretenar, A. Wandelt, L.-G. Cao,
--   Nucl. Phys. A 694 (2001) 249–268
-- Ref: [tamii2011] A. Tamii et al., Phys. Rev. Lett. 107 (2011) 062502
-- Ref: [rocamaza2013] X. Roca-Maza et al., Phys. Rev. C 87 (2013) 034301
-- Ref: [birkhan2017] J. Birkhan et al., Phys. Rev. Lett. 118 (2017) 252501
-/

set_option autoImplicit false

namespace QOU.Nuclear.GiantResonancesISGQRIVGDRAndTRKBridge

/-! ## §1. Exact Thomas–Reiche–Kuhn (`TRK`) Symmetry & Maximum-at-`N = Z` -/

section TrkAlgebra

variable {R : Type*} [CommRing R]

/-- Exact isospin-product identity `4 N Z = (N + Z)² - (N - Z)²`. -/
theorem trk_four_nz_identity (n z : R) :
    4 * n * z = (n + z) ^ 2 - (n - z) ^ 2 := by
  ring

/-- Symmetry of the TRK `N Z` factor under neutron–proton exchange. -/
theorem trk_nz_symm (n z : R) : n * z = z * n :=
  mul_comm n z

end TrkAlgebra

section TrkOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact TRK Maximum-at-`N = Z` Theorem (`4 N Z ≤ A²`, equality iff `N = Z`):**
At fixed mass number `A = N + Z`, the TRK factor `N Z / A` is bounded above by `A / 4`
and achieves its unique maximum on symmetric `N = Z` nuclei. -/
theorem trk_four_nz_le_sq_and_eq_iff (n z a : R) (hA : a = n + z) :
    4 * n * z ≤ a ^ 2 ∧ (4 * n * z = a ^ 2 ↔ n = z) := by
  have hid : a ^ 2 - 4 * n * z = (n - z) ^ 2 := by
    rw [hA]
    ring
  have hsq : (0 : R) ≤ (n - z) ^ 2 := sq_nonneg (n - z)
  constructor
  · linarith
  · constructor <;> intro h
    · have hz : (n - z) ^ 2 = 0 := by linarith
      have hsub : n - z = 0 := sq_eq_zero_iff.mp hz
      exact sub_eq_zero.mp hsub
    · rw [h, hA, h]
      ring

/-- Strict drop of the TRK factor below `A / 4` whenever `N ≠ Z`. -/
theorem trk_strict_lt_of_neutron_excess (n z a : R) (hA : a = n + z) (hne : n ≠ z) :
    4 * n * z < a ^ 2 := by
  rcases trk_four_nz_le_sq_and_eq_iff n z a hA with ⟨hle, hiff⟩
  rcases lt_or_eq_of_le hle with hlt | heq
  · exact hlt
  · exact absurd (hiff.mp heq) hne

/-- Positive meson-exchange Fock enhancement (`κ > 0`) strictly raises `m_1` above bare TRK. -/
theorem trk_enhancement_strictly_raises_m1 (m1Bare kappa : R)
    (hM : 0 < m1Bare) (hK : 0 < kappa) :
    m1Bare < m1Bare * (1 + kappa) := by
  have hpos : (0 : R) < m1Bare * kappa := mul_pos hM hK
  linarith

end TrkOrder

/-! ## §2. Exact Cauchy–Schwarz Moment Ordering (`m_0² ≤ m_1 m_{-1}`) & Centroid Hierarchy -/

section MomentAlgebra

variable {R : Type*} [CommRing R]

/-- Exact cleared 2-state Cauchy–Schwarz remainder identity:
`(w_1 e_1 + w_2 e_2)(w_1 e_2 + w_2 e_1) - (w_1 + w_2)² e_1 e_2 = w_1 w_2 (e_1 - e_2)²`. -/
theorem cauchy_schwarz_two_level_identity (w1 w2 e1 e2 : R) :
    (w1 * e1 + w2 * e2) * (w1 * e2 + w2 * e1) - (w1 + w2) ^ 2 * (e1 * e2) =
      w1 * w2 * (e1 - e2) ^ 2 := by
  ring

end MomentAlgebra

section MomentOrdering

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Cleared 2-state Cauchy–Schwarz inequality `m_0² ≤ m_1 m_{-1}` for nonnegative weights. -/
theorem cauchy_schwarz_two_level_le (w1 w2 e1 e2 : R)
    (hw1 : 0 ≤ w1) (hw2 : 0 ≤ w2) :
    (w1 + w2) ^ 2 * (e1 * e2) ≤ (w1 * e1 + w2 * e2) * (w1 * e2 + w2 * e1) := by
  have hid := cauchy_schwarz_two_level_identity w1 w2 e1 e2
  have hnn : (0 : R) ≤ w1 * w2 * (e1 - e2) ^ 2 :=
    mul_nonneg (mul_nonneg hw1 hw2) (sq_nonneg (e1 - e2))
  linarith

/-- Single-doorway saturation: for strictly positive weights, 2-state Cauchy–Schwarz
attains equality iff both transitions share the same energy (`e_1 = e_2`). -/
theorem cauchy_schwarz_two_level_eq_iff (w1 w2 e1 e2 : R)
    (hw1 : 0 < w1) (hw2 : 0 < w2) :
    (w1 + w2) ^ 2 * (e1 * e2) = (w1 * e1 + w2 * e2) * (w1 * e2 + w2 * e1) ↔ e1 = e2 := by
  have hid := cauchy_schwarz_two_level_identity w1 w2 e1 e2
  constructor <;> intro h
  · have hz : w1 * w2 * (e1 - e2) ^ 2 = 0 := by linarith
    have hwpos : (0 : R) < w1 * w2 := mul_pos hw1 hw2
    have hsq : (e1 - e2) ^ 2 = 0 := by
      rcases mul_eq_zero.mp hz with h0 | h0
      · exact absurd h0 (ne_of_gt hwpos)
      · exact h0
    exact sub_eq_zero.mp (sq_eq_zero_iff.mp hsq)
  · rw [h]
    ring

/-- **Exact Centroid Ordering Theorem (`m_0² ≤ m_1 m_{-1} -> E_{-1}² ≤ E_1²`):**
The polarizability-weighted centroid `E_{-1} = √(m_1 / m_{-1})` never exceeds the
energy-weighted centroid `E_1 = m_1 / m_0`. -/
theorem centroid_ordering_eNeg1_le_e1 (m0 m1 mNeg1 eNeg1Sq e1 : R)
    (hm0 : 0 < m0) (hm1 : 0 < m1) (hmNeg : 0 < mNeg1)
    (hCS : m0 ^ 2 ≤ m1 * mNeg1)
    (hENeg : eNeg1Sq * mNeg1 = m1)
    (hE1 : e1 * m0 = m1) :
    eNeg1Sq ≤ e1 ^ 2 := by
  have h1 : mNeg1 * m0 ^ 2 * eNeg1Sq = m1 * m0 ^ 2 := by
    linear_combination m0 ^ 2 * hENeg
  have h2 : mNeg1 * m0 ^ 2 * e1 ^ 2 = mNeg1 * m1 ^ 2 := by
    have hsq : e1 ^ 2 * m0 ^ 2 = m1 ^ 2 := by
      linear_combination (e1 * m0 + m1) * hE1
    linear_combination mNeg1 * hsq
  have hmul : m1 * m0 ^ 2 ≤ mNeg1 * m1 ^ 2 := by
    have hdiff : mNeg1 * m1 ^ 2 - m1 * m0 ^ 2 = m1 * (m1 * mNeg1 - m0 ^ 2) := by ring
    have hnn : (0 : R) ≤ m1 * (m1 * mNeg1 - m0 ^ 2) :=
      mul_nonneg (le_of_lt hm1) (sub_nonneg.mpr hCS)
    linarith
  have hcoeff : (0 : R) < mNeg1 * m0 ^ 2 := by
    have hm02 : (0 : R) < m0 ^ 2 := by rw [sq]; exact mul_pos hm0 hm0
    exact mul_pos hmNeg hm02
  by_contra hnot
  have hlt : e1 ^ 2 < eNeg1Sq := not_le.mp hnot
  have hprod : mNeg1 * m0 ^ 2 * e1 ^ 2 < mNeg1 * m0 ^ 2 * eNeg1Sq :=
    mul_lt_mul_of_pos_left hlt hcoeff
  linarith

/-- Strict centroid gap (`E_{-1}² < E_1²`) whenever strength is strictly fragmented (`m_0² < m_1 m_{-1}`). -/
theorem centroid_ordering_strict_of_fragmented (m0 m1 mNeg1 eNeg1Sq e1 : R)
    (hm0 : 0 < m0) (hm1 : 0 < m1) (hmNeg : 0 < mNeg1)
    (hCS : m0 ^ 2 < m1 * mNeg1)
    (hENeg : eNeg1Sq * mNeg1 = m1)
    (hE1 : e1 * m0 = m1) :
    eNeg1Sq < e1 ^ 2 := by
  have h1 : mNeg1 * m0 ^ 2 * eNeg1Sq = m1 * m0 ^ 2 := by
    linear_combination m0 ^ 2 * hENeg
  have h2 : mNeg1 * m0 ^ 2 * e1 ^ 2 = mNeg1 * m1 ^ 2 := by
    have hsq : e1 ^ 2 * m0 ^ 2 = m1 ^ 2 := by
      linear_combination (e1 * m0 + m1) * hE1
    linear_combination mNeg1 * hsq
  have hmul : m1 * m0 ^ 2 < mNeg1 * m1 ^ 2 := by
    have hdiff : mNeg1 * m1 ^ 2 - m1 * m0 ^ 2 = m1 * (m1 * mNeg1 - m0 ^ 2) := by ring
    have hp : (0 : R) < m1 * (m1 * mNeg1 - m0 ^ 2) :=
      mul_pos hm1 (sub_pos.mpr hCS)
    linarith
  have hcoeff : (0 : R) < mNeg1 * m0 ^ 2 := by
    have hm02 : (0 : R) < m0 ^ 2 := by rw [sq]; exact mul_pos hm0 hm0
    exact mul_pos hmNeg hm02
  by_contra hnot
  have hle : e1 ^ 2 ≤ eNeg1Sq := not_lt.mp hnot
  have hprod : mNeg1 * m0 ^ 2 * e1 ^ 2 ≤ mNeg1 * m0 ^ 2 * eNeg1Sq :=
    mul_le_mul_of_nonneg_left hle (le_of_lt hcoeff)
  linarith

end MomentOrdering

/-! ## §3. Exact `ISGQR` Relativistic Effective-Mass Enhancement & Landau vs Dirac Hierarchy -/

section IsgqrEffectiveMass

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Exact `ISGQR` Effective-Mass Enhancement (`M* < M -> E_GQR(M*)² > 2 (ħ ω_0)²`):**
A reduced nuclear effective mass `0 < M* < M_N` strictly raises the giant quadrupole
resonance centroid above the non-relativistic `√2 ħ ω_0` baseline. -/
theorem isgqr_effective_mass_strict_enhancement (mStar mN hw0 eGqrSq : R)
    (hMs : 0 < mStar) (hLt : mStar < mN) (hW : 0 < hw0)
    (hEq : mStar * eGqrSq = 2 * hw0 ^ 2 * mN) :
    2 * hw0 ^ 2 < eGqrSq := by
  have hw2 : (0 : R) < 2 * hw0 ^ 2 := by
    have hsq : (0 : R) < hw0 ^ 2 := by rw [sq]; exact mul_pos hW hW
    linarith
  have hcmp : mStar * (2 * hw0 ^ 2) < mStar * eGqrSq := by
    have hdiff : 2 * hw0 ^ 2 * mN - mStar * (2 * hw0 ^ 2) = 2 * hw0 ^ 2 * (mN - mStar) := by ring
    have hp : (0 : R) < 2 * hw0 ^ 2 * (mN - mStar) := mul_pos hw2 (sub_pos.mpr hLt)
    linarith
  by_contra hnot
  have hle : eGqrSq ≤ 2 * hw0 ^ 2 := not_lt.mp hnot
  have hge : mStar * eGqrSq ≤ mStar * (2 * hw0 ^ 2) :=
    mul_le_mul_of_nonneg_left hle (le_of_lt hMs)
  linarith

/-- Strict antitonicity of `E_ISGQR²` in effective mass (`M*_1 < M*_2 -> E_2² < E_1²`). -/
theorem isgqr_strict_antitone_in_effective_mass (m1 m2 mN hw0 e1Sq e2Sq : R)
    (hM1 : 0 < m1) (hLt : m1 < m2) (hN : 0 < mN) (hW : 0 < hw0)
    (hEq1 : m1 * e1Sq = 2 * hw0 ^ 2 * mN)
    (hEq2 : m2 * e2Sq = 2 * hw0 ^ 2 * mN) :
    e2Sq < e1Sq := by
  have hM2 : (0 : R) < m2 := lt_trans hM1 hLt
  have hw2mN : (0 : R) < 2 * hw0 ^ 2 * mN := by
    have hsq : (0 : R) < hw0 ^ 2 := by rw [sq]; exact mul_pos hW hW
    exact mul_pos (by linarith) hN
  have he2pos : (0 : R) < e2Sq := by
    by_contra hnot
    have hle : e2Sq ≤ 0 := not_lt.mp hnot
    have hnp : m2 * e2Sq ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hM2) hle
    linarith
  have hcmp : m1 * e2Sq < m1 * e1Sq := by
    have hdiff : m2 * e2Sq - m1 * e2Sq = (m2 - m1) * e2Sq := by ring
    have hp : (0 : R) < (m2 - m1) * e2Sq := mul_pos (sub_pos.mpr hLt) he2pos
    linarith
  by_contra hnot
  have hle : e1Sq ≤ e2Sq := not_lt.mp hnot
  have hge : m1 * e1Sq ≤ m1 * e2Sq := mul_le_mul_of_nonneg_left hle (le_of_lt hM1)
  linarith

/-- Relativistic Landau effective mass `M_L* = √(k_F² + M_D*²)` strictly exceeds the
Dirac scalar effective mass `M_D*` whenever `k_F > 0`. -/
theorem landau_mass_strictly_exceeds_dirac_mass (mL mD kF : R)
    (hL : 0 < mL) (hD : 0 < mD) (hK : 0 < kF)
    (hDisp : mL ^ 2 = kF ^ 2 + mD ^ 2) :
    mD < mL := by
  have hk2 : (0 : R) < kF ^ 2 := by rw [sq]; exact mul_pos hK hK
  have hsq : mD ^ 2 < mL ^ 2 := by linarith
  by_contra hnot
  have hle : mL ≤ mD := not_lt.mp hnot
  have hdiff : mD ^ 2 - mL ^ 2 = (mD - mL) * (mD + mL) := by ring
  have hnn : (0 : R) ≤ (mD - mL) * (mD + mL) := mul_nonneg (sub_nonneg.mpr hle) (by linarith)
  linarith

/-- Consequently, collective quadrupole flow governed by `M_L* = E_F*` is strictly softer
than bare Dirac-mass scaling `M_D*` (`E_GQR(M_L*)² < E_GQR(M_D*)²`). -/
theorem isgqr_landau_strictly_softer_than_dirac (mL mD kF mN hw0 eLSq eDSq : R)
    (hL : 0 < mL) (hD : 0 < mD) (hK : 0 < kF) (hN : 0 < mN) (hW : 0 < hw0)
    (hDisp : mL ^ 2 = kF ^ 2 + mD ^ 2)
    (hEqL : mL * eLSq = 2 * hw0 ^ 2 * mN)
    (hEqD : mD * eDSq = 2 * hw0 ^ 2 * mN) :
    eLSq < eDSq :=
  isgqr_strict_antitone_in_effective_mass mD mL mN hw0 eDSq eLSq hD
    (landau_mass_strictly_exceeds_dirac_mass mL mD kF hL hD hK hDisp) hN hW hEqD hEqL

/-- Finite-nucleus density-averaged effective mass `y_fin = 1 - f_avg (1 - y_bulk)` strictly
brackets bulk saturation mass and free nucleon mass (`y_bulk < y_fin < 1`) for `0 < f_avg < 1`. -/
theorem finite_nucleus_effective_mass_brackets_bulk (yBulk fAvg : R)
    (hY : yBulk < 1) (hF0 : 0 < fAvg) (hF1 : fAvg < 1) :
    yBulk < 1 - fAvg * (1 - yBulk) ∧ 1 - fAvg * (1 - yBulk) < 1 := by
  have h1 : (0 : R) < (1 - fAvg) * (1 - yBulk) := mul_pos (sub_pos.mpr hF1) (sub_pos.mpr hY)
  have h2 : (0 : R) < fAvg * (1 - yBulk) := mul_pos hF0 (sub_pos.mpr hY)
  constructor <;> linarith

end IsgqrEffectiveMass

/-! ## §4. Exact Migdal–TRK Product Identity & Goldhaber–Teller / Steinwedel–Jensen Crossover -/

section MigdalTrkAndCrossover

variable {R : Type*} [CommRing R]

/-- **Flagship Exact Migdal–TRK Product Identity:**
Eliminating `(m_1, m_{-1})` from `9 α_D = 8 π m_{-1}`, `8 π m_N A m_1 = 9 (ħ c)² e² N Z (1 + κ)`,
and `m_{-1} E_GDR² = m_1`, the geometric `8 π / 9` factors cancel identically to give
`m_N A (α_D E_GDR²) = (ħ c)² e² N Z (1 + κ)` (cleared by `9` to stay in `[CommRing R]`). -/
theorem migdal_trk_product_cleared_identity
    (piVal mN aTot alphaD mNeg1 m1 eGdrSq hcSq e2 nTot zTot kappa : R)
    (hPol : 9 * alphaD = 8 * piVal * mNeg1)
    (hTrk : 8 * piVal * mN * aTot * m1 = 9 * hcSq * e2 * nTot * zTot * (1 + kappa))
    (hCent : mNeg1 * eGdrSq = m1) :
    9 * (mN * aTot * (alphaD * eGdrSq)) = 9 * (hcSq * e2 * nTot * zTot * (1 + kappa)) := by
  linear_combination mN * aTot * eGdrSq * hPol + 8 * piVal * mN * aTot * hCent + hTrk

/-- Exact Goldhaber–Teller / Steinwedel–Jensen crossover at `E_SJ² = E_GT²`:
from `E_GDR² (E_SJ² + E_GT²) = E_SJ² E_GT²`, equality `E_SJ² = E_GT²` yields
`2 E_SJ² E_GDR² = E_SJ² E_SJ²` (`2 E_GDR² = E_SJ²`). -/
theorem gt_sj_exact_crossover_identity (eGdrSq eSjSq eGtSq : R)
    (hHarm : eGdrSq * (eSjSq + eGtSq) = eSjSq * eGtSq)
    (hCross : eSjSq = eGtSq) :
    eSjSq * (2 * eGdrSq) = eSjSq * eSjSq := by
  rw [← hCross] at hHarm
  linear_combination hHarm

end MigdalTrkAndCrossover

section MigdalTrkAndCrossoverOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- At fixed dipole polarizability `α_D > 0`, increasing the TRK enhancement factor (`κ_1 < κ_2`)
strictly raises the IVGDR centroid squared (`E_1² < E_2²`). -/
theorem migdal_trk_centroid_strict_monotone_in_kappa
    (mN aTot alphaD hcSq e2 nTot zTot k1 k2 e1Sq e2Sq : R)
    (hM : 0 < mN) (hA : 0 < aTot) (hPol : 0 < alphaD)
    (hH : 0 < hcSq) (hE : 0 < e2) (hN : 0 < nTot) (hZ : 0 < zTot) (hK : k1 < k2)
    (hEq1 : mN * aTot * (alphaD * e1Sq) = hcSq * e2 * nTot * zTot * (1 + k1))
    (hEq2 : mN * aTot * (alphaD * e2Sq) = hcSq * e2 * nTot * zTot * (1 + k2)) :
    e1Sq < e2Sq := by
  have hRhs : (0 : R) < hcSq * e2 * nTot * zTot * (k2 - k1) :=
    mul_pos (mul_pos (mul_pos (mul_pos hH hE) hN) hZ) (sub_pos.mpr hK)
  have hLhs : (0 : R) < mN * aTot * alphaD := mul_pos (mul_pos hM hA) hPol
  have hdiff : mN * aTot * alphaD * (e2Sq - e1Sq) = hcSq * e2 * nTot * zTot * (k2 - k1) := by
    linear_combination hEq2 - hEq1
  by_contra hnot
  have hle : e2Sq - e1Sq ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
  have hnp : mN * aTot * alphaD * (e2Sq - e1Sq) ≤ 0 :=
    mul_nonpos_of_nonneg_of_nonpos (le_of_lt hLhs) hle
  linarith

/-- **Goldhaber–Teller / Steinwedel–Jensen Harmonic Softening Theorem:**
The coupled Myers–Swiatecki hybrid mode (`E_GDR² (E_SJ² + E_GT²) = E_SJ² E_GT²`) is strictly
softer than BOTH pure Steinwedel–Jensen (`E_SJ`) and pure Goldhaber–Teller (`E_GT`) limits. -/
theorem gt_sj_hybrid_strictly_softer_than_both (eGdrSq eSjSq eGtSq : R)
    (hSj : 0 < eSjSq) (hGt : 0 < eGtSq)
    (hHarm : eGdrSq * (eSjSq + eGtSq) = eSjSq * eGtSq) :
    eGdrSq < eSjSq ∧ eGdrSq < eGtSq := by
  have hsum : (0 : R) < eSjSq + eGtSq := by linarith
  constructor
  · have h1 : (eSjSq - eGdrSq) * (eSjSq + eGtSq) = eSjSq ^ 2 := by linear_combination -hHarm
    have hp : (0 : R) < eSjSq ^ 2 := by rw [sq]; exact mul_pos hSj hSj
    by_contra hnot
    have hle : eSjSq - eGdrSq ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
    have hnp : (eSjSq - eGdrSq) * (eSjSq + eGtSq) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hsum)
    linarith
  · have h2 : (eGtSq - eGdrSq) * (eSjSq + eGtSq) = eGtSq ^ 2 := by linear_combination -hHarm
    have hp : (0 : R) < eGtSq ^ 2 := by rw [sq]; exact mul_pos hGt hGt
    by_contra hnot
    have hle : eGtSq - eGdrSq ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
    have hnp : (eGtSq - eGdrSq) * (eSjSq + eGtSq) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hsum)
    linarith

/-- Exact regime-dominance criterion across the GT/SJ crossover:
in heavy nuclei (`E_SJ² < E_GT²`), `E_SJ² < 2 E_GDR² < E_GT²`;
in light nuclei (`E_GT² < E_SJ²`), `E_GT² < 2 E_GDR² < E_SJ²`. -/
theorem gt_sj_heavy_regime_dominance (eGdrSq eSjSq eGtSq : R)
    (hSj : 0 < eSjSq) (hLt : eSjSq < eGtSq)
    (hHarm : eGdrSq * (eSjSq + eGtSq) = eSjSq * eGtSq) :
    eSjSq < 2 * eGdrSq ∧ 2 * eGdrSq < eGtSq := by
  have hGt : (0 : R) < eGtSq := lt_trans hSj hLt
  have hsum : (0 : R) < eSjSq + eGtSq := by linarith
  constructor
  · have h1 : (2 * eGdrSq - eSjSq) * (eSjSq + eGtSq) = eSjSq * (eGtSq - eSjSq) := by
      linear_combination 2 * hHarm
    have hp : (0 : R) < eSjSq * (eGtSq - eSjSq) := mul_pos hSj (sub_pos.mpr hLt)
    by_contra hnot
    have hle : 2 * eGdrSq - eSjSq ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
    have hnp : (2 * eGdrSq - eSjSq) * (eSjSq + eGtSq) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hsum)
    linarith
  · have h2 : (eGtSq - 2 * eGdrSq) * (eSjSq + eGtSq) = eGtSq * (eGtSq - eSjSq) := by
      linear_combination -2 * hHarm
    have hp : (0 : R) < eGtSq * (eGtSq - eSjSq) := mul_pos hGt (sub_pos.mpr hLt)
    by_contra hnot
    have hle : eGtSq - 2 * eGdrSq ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
    have hnp : (eGtSq - 2 * eGdrSq) * (eSjSq + eGtSq) ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hsum)
    linarith

end MigdalTrkAndCrossoverOrder

end QOU.Nuclear.GiantResonancesISGQRIVGDRAndTRKBridge
