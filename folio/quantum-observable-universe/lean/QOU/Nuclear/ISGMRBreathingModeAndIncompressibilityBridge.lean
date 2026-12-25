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
# Zero-Fit `N43` Wave-14: Isoscalar Giant Monopole Resonance (`ISGMR`), Blaizot Finite-Nucleus Incompressibility & Radius-Free `ISGMR / ISGQR` Bridge

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero empirical literals, zero unproved placeholders) backing
`isgmr_breathing_mode_and_incompressibility_probe.py`:

1. **§1 — Exact Blaizot Leptodermous Expansion & `K_τ < 0` Isotopic Softening:**
   - Exact cleared skewness reduction `K_∞ K_τ = K_∞ (K_sym - 6 L_sym) - Q_0 L_sym`.
   - Proves strict finite-nucleus surface softening (`K_surf < 0`), Coulomb softening (`K_Coul < 0`),
     and strict isotopic softening along neutron-rich chains (`K_τ < 0` -> `K_A(δ_2) < K_A(δ_1)`
     for `δ_1² < δ_2²`, explaining the RCNP Sn isotopic chain softening!).

2. **§2 — Exact Scaling-Model Breathing-Mode Relation (`m ⟨r²⟩ E_ISGMR² = ħ² K_A`):**
   - Proves exact uniform-sphere equivalence `3 (m R_0² E_ISGMR²) = 5 (ħ² K_A)`.
   - Proves strict positivity, strict monotonicity in `K_A`, strict antitonicity in `⟨r²⟩`,
     and exact cleared `A^{-1/3}` asymptotic scaling (`m c_R (A^{2/3} E_ISGMR²) = ħ² K_A`).

3. **§3 — Exact Monopole EWSR (`m_1(IS0) = (2 ħ² / m) A ⟨r²⟩`) & Constrained-vs-Scaling Ordering (`E_1 ≤ E_3`):**
   - Proves exact radius-free EWSR–stiffness product `m² (m_1 E_ISGMR²) = 2 ħ⁴ A K_A`.
   - Proves exact 2-state cleared Cauchy–Schwarz identity
     `(w_1 e_2 + w_2 e_1)(w_1 e_1³ + w_2 e_2³) - (w_1 e_1 + w_2 e_2)² (e_1 e_2) = w_1 w_2 (e_1² - e_2²)²`,
     establishing `m_1² ≤ m_{-1} m_3` and constrained-vs-scaling centroid ordering `E_1² ≤ E_3²`
     (`E_1 = √(m_1 / m_{-1}) ≤ √(m_3 / m_1) = E_3`).

4. **§4 — Exact Radius-Free `ISGMR ↔ ISGQR` Breathing-vs-Quadrupole Coupling Ratio:**
   - Eliminating `⟨r²⟩` and `ħ²` between `m ⟨r²⟩ E_ISGMR² = ħ² K_A` and `m* ⟨r²⟩ E_ISGQR² = 2 ħ² ε_F`
     proves the exact radius-independent relation `2 m ε_F E_ISGMR² = m* K_A E_ISGQR²`
     (`E_ISGMR² / E_ISGQR² = (K_A / (2 ε_F)) (m* / m)`), cleanly separating stiffness `K_A`
     from effective mass `m* / m` and proving `E_ISGMR² > E_ISGQR² ↔ m* K_A > 2 m ε_F`.

-- Ref: [blaizot1980] J. P. Blaizot, Phys. Rep. 64 (1980) 171–248
-- Ref: [bohigas1979] O. Bohigas, A. M. Lane, J. Martorell, Phys. Rep. 51 (1979) 267–316
-- Ref: [lipparini1989] E. Lipparini, S. Stringari, Phys. Rep. 175 (1989) 103–261
-- Ref: [youngblood1999] D. H. Youngblood, H. L. Clark, Y.-W. Lui, Phys. Rev. Lett. 82 (1999) 691–694
-- Ref: [youngblood2004] D. H. Youngblood et al., Phys. Rev. C 69 (2004) 034315
-- Ref: [sagawa2007] H. Sagawa, S. Yoshida, G.-M. Zeng, J.-Z. Gu, X.-Z. Zhang, Phys. Rev. C 76 (2007) 034327
-- Ref: [li2007] T. Li et al., Phys. Rev. Lett. 99 (2007) 162503
-- Ref: [li2010] T. Li et al., Phys. Rev. C 81 (2010) 034309
-- Ref: [stone2014] J. R. Stone, N. J. Stone, S. A. Moszkowski, Phys. Rev. C 89 (2014) 044316
-- Ref: [garg2018] U. Garg, G. Colò, Prog. Part. Nucl. Phys. 101 (2018) 55–95
-/

set_option autoImplicit false

namespace QOU.Nuclear.ISGMRBreathingModeAndIncompressibilityBridge

/-! ## §1. Exact Blaizot Leptodermous Expansion & `K_τ < 0` Isotopic Softening -/

section BlaizotAlgebra

variable {R : Type*} [CommRing R]

/-- Exact cleared Blaizot–Sagawa skewness identity for the isospin incompressibility `K_τ`:
if `K_∞ (K_τ - K_sym + 6 L_sym) = -Q_0 L_sym`, then
`K_∞ K_τ = K_∞ (K_sym - 6 L_sym) - Q_0 L_sym`. -/
theorem blaizot_ktau_cleared_identity (kInf kTau kSym lSym q0 : R)
    (hDef : kInf * (kTau - (kSym - 6 * lSym)) = -(q0 * lSym)) :
    kInf * kTau = kInf * (kSym - 6 * lSym) - q0 * lSym := by
  linear_combination hDef

/-- Exact leptodermous difference across two isotopes at fixed `(K_∞, K_surf, K_Coul)` and same `A`:
`K_A(δ_2) - K_A(δ_1) = K_τ (δ_2² - δ_1²)`. -/
theorem blaizot_isotopic_difference_identity (kBase kTau d1 d2 : R) :
    (kBase + kTau * d2 ^ 2) - (kBase + kTau * d1 ^ 2) = kTau * (d2 - d1) * (d2 + d1) := by
  ring

end BlaizotAlgebra

section BlaizotOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Finite-nucleus surface softening: `K_surf < 0` and `u = A^{-1/3} > 0` strictly lower
`K_∞ + K_surf u` below the infinite-matter limit `K_∞`. -/
theorem blaizot_surface_softening_strict (kInf kSurf u : R)
    (hS : kSurf < 0) (hu : 0 < u) :
    kInf + kSurf * u < kInf := by
  have hneg : kSurf * u < 0 := mul_neg_of_neg_of_pos hS hu
  linarith

/-- Finite-nucleus Coulomb softening: `K_Coul < 0`, `Z > 0`, and `u > 0` strictly lower `K_A`. -/
theorem blaizot_coulomb_softening_strict (kBase kCoul z u : R)
    (hC : kCoul < 0) (hz : 0 < z) (hu : 0 < u) :
    kBase + kCoul * z ^ 2 * u ^ 4 < kBase := by
  have hz2 : (0 : R) < z ^ 2 := by rw [sq]; exact mul_pos hz hz
  have hu2 : (0 : R) < u ^ 2 := by rw [sq]; exact mul_pos hu hu
  have hu4 : (0 : R) < u ^ 4 := by
    have : u ^ 4 = u ^ 2 * u ^ 2 := by ring
    rw [this]
    exact mul_pos hu2 hu2
  have hpos : (0 : R) < z ^ 2 * u ^ 4 := mul_pos hz2 hu4
  have hneg : kCoul * (z ^ 2 * u ^ 4) < 0 := mul_neg_of_neg_of_pos hC hpos
  have hassoc : kCoul * z ^ 2 * u ^ 4 = kCoul * (z ^ 2 * u ^ 4) := by ring
  linarith

/-- **Isotopic-Chain `K_τ < 0` Softening Theorem:**
When `K_τ < 0`, increasing neutron-proton asymmetry (`0 ≤ δ_1 < δ_2`) strictly softens `K_A`. -/
theorem blaizot_ktau_isotopic_softening (kBase kTau d1 d2 : R)
    (hKt : kTau < 0) (hd1 : 0 ≤ d1) (hLt : d1 < d2) :
    kBase + kTau * d2 ^ 2 < kBase + kTau * d1 ^ 2 := by
  have hid := blaizot_isotopic_difference_identity kBase kTau d1 d2
  have hdp : (0 : R) < (d2 - d1) * (d2 + d1) := mul_pos (sub_pos.mpr hLt) (by linarith)
  have hneg : kTau * ((d2 - d1) * (d2 + d1)) < 0 := mul_neg_of_neg_of_pos hKt hdp
  have hassoc : kTau * (d2 - d1) * (d2 + d1) = kTau * ((d2 - d1) * (d2 + d1)) := by ring
  linarith

/-- Strict antitonicity of `K_A` in asymmetry squared `δ²` whenever `K_τ < 0`. -/
theorem blaizot_ktau_strict_antitone_in_delta_sq (kBase kTau dSq1 dSq2 : R)
    (hKt : kTau < 0) (hLt : dSq1 < dSq2) :
    kBase + kTau * dSq2 < kBase + kTau * dSq1 := by
  have hneg : kTau * (dSq2 - dSq1) < 0 := mul_neg_of_neg_of_pos hKt (sub_pos.mpr hLt)
  linarith

end BlaizotOrder

/-! ## §2. Exact Breathing-Mode Scaling Relation & `A^{-1/3}` Asymptotic Scaling -/

section BreathingAlgebra

variable {R : Type*} [CommRing R]

/-- **Exact Uniform-Sphere Equivalence (`m R_0² E_ISGMR² = (5/3) ħ² K_A` ⇔ `m ⟨r²⟩ E_ISGMR² = ħ² K_A`):**
Given `5 ⟨r²⟩ = 3 R_0²` and `m ⟨r²⟩ E_ISGMR² = ħ² K_A`, we obtain
`3 (m R_0² E_ISGMR²) = 5 (ħ² K_A)`. -/
theorem breathing_mode_uniform_sphere_equiv (m r2 r0Sq eSq hcSq kA : R)
    (hSph : 5 * r2 = 3 * r0Sq)
    (hScale : m * r2 * eSq = hcSq * kA) :
    3 * (m * r0Sq * eSq) = 5 * (hcSq * kA) := by
  linear_combination 5 * hScale - m * eSq * hSph

/-- Exact cleared `A^{-1/3}` asymptotic scaling: when `⟨r²⟩ = c_R A^{2/3}`,
`m c_R (A^{2/3} E_ISGMR²) = ħ² K_A`. -/
theorem breathing_mode_asymptotic_a_scaling (m r2 cR a23 eSq hcSq kA : R)
    (hRad : r2 = cR * a23)
    (hScale : m * r2 * eSq = hcSq * kA) :
    m * cR * (a23 * eSq) = hcSq * kA := by
  linear_combination hScale - m * eSq * hRad

end BreathingAlgebra

section BreathingOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict positivity of `E_ISGMR²` for any mechanically stable nucleus (`K_A > 0`). -/
theorem breathing_mode_pos_of_pos_ka (m r2 eSq hcSq kA : R)
    (hm : 0 < m) (hr : 0 < r2) (hh : 0 < hcSq) (hk : 0 < kA)
    (hScale : m * r2 * eSq = hcSq * kA) :
    0 < eSq := by
  have hmr : (0 : R) < m * r2 := mul_pos hm hr
  have hrhs : (0 : R) < hcSq * kA := mul_pos hh hk
  by_contra hnot
  have hle : eSq ≤ 0 := not_lt.mp hnot
  have hnp : m * r2 * eSq ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hmr) hle
  linarith

/-- Strict monotonicity of `E_ISGMR²` in finite-nucleus incompressibility `K_A`. -/
theorem breathing_mode_strict_monotone_in_ka (m r2 hcSq k1 k2 e1Sq e2Sq : R)
    (hm : 0 < m) (hr : 0 < r2) (hh : 0 < hcSq) (hLt : k1 < k2)
    (h1 : m * r2 * e1Sq = hcSq * k1) (h2 : m * r2 * e2Sq = hcSq * k2) :
    e1Sq < e2Sq := by
  have hmr : (0 : R) < m * r2 := mul_pos hm hr
  have hdiff : m * r2 * (e2Sq - e1Sq) = hcSq * (k2 - k1) := by linear_combination h2 - h1
  have hrhs : (0 : R) < hcSq * (k2 - k1) := mul_pos hh (sub_pos.mpr hLt)
  by_contra hnot
  have hle : e2Sq - e1Sq ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
  have hnp : m * r2 * (e2Sq - e1Sq) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hmr) hle
  linarith

/-- Strict antitonicity of `E_ISGMR²` in mean-square radius `⟨r²⟩` at fixed `K_A > 0`. -/
theorem breathing_mode_strict_antitone_in_r2 (m hcSq kA r1 r2 e1Sq e2Sq : R)
    (hm : 0 < m) (hh : 0 < hcSq) (hk : 0 < kA) (hr1 : 0 < r1) (hLt : r1 < r2)
    (h1 : m * r1 * e1Sq = hcSq * kA) (h2 : m * r2 * e2Sq = hcSq * kA) :
    e2Sq < e1Sq := by
  have hr2 : (0 : R) < r2 := lt_trans hr1 hLt
  have he2 : (0 : R) < e2Sq := breathing_mode_pos_of_pos_ka m r2 e2Sq hcSq kA hm hr2 hh hk h2
  have hdiff : m * r1 * (e1Sq - e2Sq) = m * (r2 - r1) * e2Sq := by linear_combination h1 - h2
  have hrhs : (0 : R) < m * (r2 - r1) * e2Sq := mul_pos (mul_pos hm (sub_pos.mpr hLt)) he2
  have hmr1 : (0 : R) < m * r1 := mul_pos hm hr1
  by_contra hnot
  have hle : e1Sq - e2Sq ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
  have hnp : m * r1 * (e1Sq - e2Sq) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hmr1) hle
  linarith

end BreathingOrder

/-! ## §3. Exact Monopole EWSR & Constrained-vs-Scaling Moment Inequality (`E_1 ≤ E_3`) -/

section MonopoleEwsrAlgebra

variable {R : Type*} [CommRing R]

/-- **Radius-Free Monopole EWSR–Stiffness Product Identity:**
Eliminating `⟨r²⟩` between `m * m_1(IS0) = 2 ħ² A ⟨r²⟩` and `m ⟨r²⟩ E_ISGMR² = ħ² K_A` gives
`m² (m_1 E_ISGMR²) = 2 ħ⁴ A K_A` (times `⟨r²⟩` cleared). -/
theorem monopole_ewsr_product_with_escaling_cleared (m r2 m1 eSq hcSq a kA : R)
    (hEwsr : m * m1 = 2 * hcSq * a * r2)
    (hScale : m * r2 * eSq = hcSq * kA) :
    r2 * (m ^ 2 * (m1 * eSq)) = r2 * (2 * hcSq ^ 2 * a * kA) := by
  linear_combination m * r2 * eSq * hEwsr + 2 * hcSq * a * r2 * hScale

/-- Exact 2-state cleared Cauchy–Schwarz identity for `m_1² ≤ m_{-1} m_3`:
`(w_1 e_2 + w_2 e_1)(w_1 e_1³ + w_2 e_2³) - (w_1 e_1 + w_2 e_2)² (e_1 e_2) = w_1 w_2 (e_1² - e_2²)²`. -/
theorem monopole_cauchy_schwarz_two_level_identity (w1 w2 e1 e2 : R) :
    (w1 * e2 + w2 * e1) * (w1 * e1 ^ 3 + w2 * e2 ^ 3) - (w1 * e1 + w2 * e2) ^ 2 * (e1 * e2) =
      w1 * w2 * (e1 ^ 2 - e2 ^ 2) ^ 2 := by
  ring

end MonopoleEwsrAlgebra

section MonopoleEwsrOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Cleared 2-state Cauchy–Schwarz inequality `m_1² ≤ m_{-1} m_3` for nonnegative weights. -/
theorem monopole_cauchy_schwarz_two_level_le (w1 w2 e1 e2 : R)
    (hw1 : 0 ≤ w1) (hw2 : 0 ≤ w2) :
    (w1 * e1 + w2 * e2) ^ 2 * (e1 * e2) ≤
      (w1 * e2 + w2 * e1) * (w1 * e1 ^ 3 + w2 * e2 ^ 3) := by
  have hid := monopole_cauchy_schwarz_two_level_identity w1 w2 e1 e2
  have hnn : (0 : R) ≤ w1 * w2 * (e1 ^ 2 - e2 ^ 2) ^ 2 :=
    mul_nonneg (mul_nonneg hw1 hw2) (sq_nonneg (e1 ^ 2 - e2 ^ 2))
  linarith

/-- Single-peak breathing saturation: for strictly positive weights and energies,
`m_1² = m_{-1} m_3` iff both monopole transitions share the exact same energy (`e_1 = e_2`). -/
theorem monopole_cauchy_schwarz_two_level_eq_iff (w1 w2 e1 e2 : R)
    (hw1 : 0 < w1) (hw2 : 0 < w2) (he1 : 0 < e1) (he2 : 0 < e2) :
    (w1 * e1 + w2 * e2) ^ 2 * (e1 * e2) =
      (w1 * e2 + w2 * e1) * (w1 * e1 ^ 3 + w2 * e2 ^ 3) ↔ e1 = e2 := by
  have hid := monopole_cauchy_schwarz_two_level_identity w1 w2 e1 e2
  constructor <;> intro h
  · have hz : w1 * w2 * (e1 ^ 2 - e2 ^ 2) ^ 2 = 0 := by linarith
    have hwpos : (0 : R) < w1 * w2 := mul_pos hw1 hw2
    have hsq : (e1 ^ 2 - e2 ^ 2) ^ 2 = 0 := by
      rcases mul_eq_zero.mp hz with h0 | h0
      · exact absurd h0 (ne_of_gt hwpos)
      · exact h0
    have hdiff0 : (e1 - e2) * (e1 + e2) = 0 := by
      have hsub : e1 ^ 2 - e2 ^ 2 = 0 := sq_eq_zero_iff.mp hsq
      have hfac : e1 ^ 2 - e2 ^ 2 = (e1 - e2) * (e1 + e2) := by ring
      linarith
    rcases mul_eq_zero.mp hdiff0 with h0 | h0
    · exact sub_eq_zero.mp h0
    · linarith
  · rw [h]
    ring

/-- **Exact Constrained-vs-Scaling Centroid Ordering (`m_1² ≤ m_{-1} m_3 -> E_1² ≤ E_3²`):**
The constrained breathing-mode energy `E_1 = √(m_1 / m_{-1})` never exceeds the scaling-model
centroid `E_3 = √(m_3 / m_1)`. -/
theorem monopole_constrained_le_scaling_centroid (mNeg1 m1 m3 e1Sq e3Sq : R)
    (hmNeg : 0 < mNeg1) (hm1 : 0 < m1)
    (hCS : m1 ^ 2 ≤ mNeg1 * m3)
    (hE1 : e1Sq * mNeg1 = m1)
    (hE3 : e3Sq * m1 = m3) :
    e1Sq ≤ e3Sq := by
  have hL : (mNeg1 * m1) * e1Sq = m1 ^ 2 := by linear_combination m1 * hE1
  have hR : (mNeg1 * m1) * e3Sq = mNeg1 * m3 := by linear_combination mNeg1 * hE3
  have hcoeff : (0 : R) < mNeg1 * m1 := mul_pos hmNeg hm1
  by_contra hnot
  have hlt : e3Sq < e1Sq := not_le.mp hnot
  have hprod : (mNeg1 * m1) * e3Sq < (mNeg1 * m1) * e1Sq := mul_lt_mul_of_pos_left hlt hcoeff
  linarith

/-- Strict constrained-vs-scaling gap (`E_1² < E_3²`) for fragmented monopole strength (`m_1² < m_{-1} m_3`). -/
theorem monopole_constrained_lt_scaling_of_fragmented (mNeg1 m1 m3 e1Sq e3Sq : R)
    (hmNeg : 0 < mNeg1) (hm1 : 0 < m1)
    (hCS : m1 ^ 2 < mNeg1 * m3)
    (hE1 : e1Sq * mNeg1 = m1)
    (hE3 : e3Sq * m1 = m3) :
    e1Sq < e3Sq := by
  have hL : (mNeg1 * m1) * e1Sq = m1 ^ 2 := by linear_combination m1 * hE1
  have hR : (mNeg1 * m1) * e3Sq = mNeg1 * m3 := by linear_combination mNeg1 * hE3
  have hcoeff : (0 : R) < mNeg1 * m1 := mul_pos hmNeg hm1
  by_contra hnot
  have hle : e3Sq ≤ e1Sq := not_lt.mp hnot
  have hprod : (mNeg1 * m1) * e3Sq ≤ (mNeg1 * m1) * e1Sq :=
    mul_le_mul_of_nonneg_left hle (le_of_lt hcoeff)
  linarith

end MonopoleEwsrOrder

/-! ## §4. Exact Radius-Free `ISGMR ↔ ISGQR` Breathing-vs-Quadrupole Coupling Ratio -/

section RadiusFreeBridgeAlgebra

variable {R : Type*} [CommRing R]

/-- **Flagship Radius-Cancellation Identity (`ISGMR ↔ ISGQR`):**
Eliminating `⟨r²⟩` and `ħ²` between `m ⟨r²⟩ E_ISGMR² = ħ² K_A` and `m* ⟨r²⟩ E_ISGQR² = 2 ħ² ε_F`
yields `(⟨r²⟩ ħ²) * (2 m ε_F E_ISGMR²) = (⟨r²⟩ ħ²) * (m* K_A E_ISGQR²)`. -/
theorem isgmr_isgqr_radius_cancellation_cleared
    (m mStar r2 hcSq epsF kA eGmrSq eGqrSq : R)
    (hGmr : m * r2 * eGmrSq = hcSq * kA)
    (hGqr : mStar * r2 * eGqrSq = 2 * hcSq * epsF) :
    (r2 * hcSq) * (2 * m * epsF * eGmrSq) = (r2 * hcSq) * (mStar * kA * eGqrSq) := by
  linear_combination 2 * hcSq * epsF * hGmr - hcSq * kA * hGqr

end RadiusFreeBridgeAlgebra

section RadiusFreeBridgeOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Exact cancelled radius-free `ISGMR / ISGQR` law: for `⟨r²⟩ > 0` and `ħ² > 0`,
`2 m ε_F E_ISGMR² = m* K_A E_ISGQR²` (i.e. `E_ISGMR² / E_ISGQR² = (K_A / (2 ε_F)) (m* / m)`). -/
theorem isgmr_isgqr_radius_free_law
    (m mStar r2 hcSq epsF kA eGmrSq eGqrSq : R)
    (hr : 0 < r2) (hh : 0 < hcSq)
    (hGmr : m * r2 * eGmrSq = hcSq * kA)
    (hGqr : mStar * r2 * eGqrSq = 2 * hcSq * epsF) :
    2 * m * epsF * eGmrSq = mStar * kA * eGqrSq := by
  have hcl := isgmr_isgqr_radius_cancellation_cleared m mStar r2 hcSq epsF kA eGmrSq eGqrSq hGmr hGqr
  have hpos : (0 : R) < r2 * hcSq := mul_pos hr hh
  exact mul_left_cancel₀ (ne_of_gt hpos) hcl

/-- At fixed effective mass `m* > 0`, stiffer `K_A` (`k1 < k2`) strictly raises the `E_ISGMR / E_ISGQR` ratio. -/
theorem isgmr_isgqr_ratio_strict_monotone_in_ka
    (m mStar epsF k1 k2 r1Sq r2Sq : R)
    (hm : 0 < m) (hMs : 0 < mStar) (hEf : 0 < epsF) (hLt : k1 < k2)
    (h1 : 2 * m * epsF * r1Sq = mStar * k1)
    (h2 : 2 * m * epsF * r2Sq = mStar * k2) :
    r1Sq < r2Sq := by
  have hL : (0 : R) < 2 * m * epsF := mul_pos (mul_pos (by norm_num) hm) hEf
  have hdiff : 2 * m * epsF * (r2Sq - r1Sq) = mStar * (k2 - k1) := by linear_combination h2 - h1
  have hR : (0 : R) < mStar * (k2 - k1) := mul_pos hMs (sub_pos.mpr hLt)
  by_contra hnot
  have hle : r2Sq - r1Sq ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
  have hnp : 2 * m * epsF * (r2Sq - r1Sq) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hL) hle
  linarith

/-- At fixed stiffness `K_A > 0`, larger effective mass `m*` (`m1 < m2`) strictly raises `E_ISGMR / E_ISGQR`,
cleanly separating nuclear matter stiffness from nucleon effective mass. -/
theorem isgmr_isgqr_ratio_strict_monotone_in_mstar
    (m epsF kA m1 m2 r1Sq r2Sq : R)
    (hm : 0 < m) (hEf : 0 < epsF) (hk : 0 < kA) (hLt : m1 < m2)
    (h1 : 2 * m * epsF * r1Sq = m1 * kA)
    (h2 : 2 * m * epsF * r2Sq = m2 * kA) :
    r1Sq < r2Sq := by
  have hL : (0 : R) < 2 * m * epsF := mul_pos (mul_pos (by norm_num) hm) hEf
  have hdiff : 2 * m * epsF * (r2Sq - r1Sq) = (m2 - m1) * kA := by linear_combination h2 - h1
  have hR : (0 : R) < (m2 - m1) * kA := mul_pos (sub_pos.mpr hLt) hk
  by_contra hnot
  have hle : r2Sq - r1Sq ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
  have hnp : 2 * m * epsF * (r2Sq - r1Sq) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hL) hle
  linarith

/-- **Breathing-Above-Quadrupole Criterion (`E_ISGMR² > E_ISGQR² ↔ m* K_A > 2 m ε_F`):**
Explains algebraically why `E_ISGMR > E_ISGQR` in spherical nuclei like `90Zr`, `144Sm`, `208Pb`. -/
theorem isgmr_exceeds_isgqr_iff_stiffness_exceeds_fermi
    (m mStar epsF kA eGmrSq eGqrSq : R)
    (hm : 0 < m) (hEf : 0 < epsF) (hGqr : 0 < eGqrSq)
    (hLaw : 2 * m * epsF * eGmrSq = mStar * kA * eGqrSq) :
    eGqrSq < eGmrSq ↔ 2 * m * epsF < mStar * kA := by
  have h2me : (0 : R) < 2 * m * epsF := mul_pos (mul_pos (by norm_num) hm) hEf
  have hdiff : 2 * m * epsF * (eGmrSq - eGqrSq) = (mStar * kA - 2 * m * epsF) * eGqrSq := by
    linear_combination hLaw
  constructor <;> intro h
  · have hpos : (0 : R) < 2 * m * epsF * (eGmrSq - eGqrSq) := mul_pos h2me (sub_pos.mpr h)
    by_contra hnot
    have hle : mStar * kA - 2 * m * epsF ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
    have hnp : (mStar * kA - 2 * m * epsF) * eGqrSq ≤ 0 :=
      mul_nonpos_of_nonpos_of_nonneg hle (le_of_lt hGqr)
    linarith
  · have hpos : (0 : R) < (mStar * kA - 2 * m * epsF) * eGqrSq := mul_pos (sub_pos.mpr h) hGqr
    by_contra hnot
    have hle : eGmrSq - eGqrSq ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
    have hnp : 2 * m * epsF * (eGmrSq - eGqrSq) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h2me) hle
    linarith

end RadiusFreeBridgeOrder

end QOU.Nuclear.ISGMRBreathingModeAndIncompressibilityBridge
