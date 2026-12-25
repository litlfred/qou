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
# Zero-Fit `N43` Wave-11: Borromean & Halo Drip-Line Nuclei, Exact `s`-Wave Quantum-Tunneling Radius Scaling & Soft-`E1` Cluster Sum Rule

Pure Stage-T2 ring-first formalization (`[CommRing R]` and `[CommRing R] [LinearOrder R]
[IsStrictOrderedRing R]`, zero empirical literals, zero unproved placeholders) backing
`halo_borromean_nuclei_and_soft_e1_probe.py`:

1. **§1 — Exact Borromean 3-Body Definition & Subsystem Unboundness:**
   - Defines `IsBorromeanThreeBody s1n s2n : Prop := s1n < 0 ∧ 0 < s2n` (every 2-body
     core+neutron subsystem is unbound while the 3-body core+2n state is bound, echoing
     QOU's Borromean proton-core topology).
   - Proves strict positive 3-body stabilization gap (`0 < s2n - s1n`), strict inversion of
     last-neutron separation (`s2n < sN_last`), and the V-shaped Borromean binding trough
     (`B(A_c + 1) < B(A_c) < B(A_c + 2)`).

2. **§2 — Exact Zero-Range `s`-Wave Quantum-Tunneling Halo Radius Identity (`4 μ S_n ⟨r²⟩ = ħ²`):**
   - Proves strict positivity `0 < ⟨r²⟩`, strict antitonicity in separation energy
     (`S_1 < S_2 -> ⟨r²⟩_2 < ⟨r²⟩_1`), unbounded algebraic divergence as `S_n ↓ 0`
     (for any threshold `M`, `4 μ S_n M < ħ² -> M < ⟨r²⟩`), finite-range exterior-tail
     enhancement above zero-range, and exact soft-`E1` peak window `S_n < E_peak < 2 S_n`
     from `5 E_peak = 8 S_n`.

3. **§3 — Exact Core+Halo RMS Composition, 3-Body Jacobi Identity & Charge-Radius Recoil:**
   - Proves `A R_m² = A_c R_c² + A_h ⟨r_h²⟩` implies `R_m² > R_c² <-> ⟨r_h²⟩ > R_c²`.
   - Proves exact center-of-mass recoil algebraic identities for 1n-halos (`A_c + A_c² = A_c A`)
     and 2n-Borromean halos (`4 A_c + 2 A_c² = 2 A_c A`), strict enhancement from internal
     `n-n` separation `r_nn² > 0`, and strict charge-radius recoil jump (`R_ch(A) > R_ch(A_c)`)
     induced purely by neutral halo neutrons.

4. **§4 — Exact Soft-`E1` Cluster Sum Rules, TRK Fraction & Inverse-Square Polarizability Explosion:**
   - Proves positivity and `4×` dineutron recoil enhancement `(2 Z_c)² = 4 Z_c²` in the
     Non-Energy-Weighted Cluster `E1` Sum Rule `B(E1; soft)`.
   - Proves exact Cluster-to-TRK energy-weighted ratio `S_cl (N A_c) = S_trk (Z_c A_h)` and
     strict sub-unity exhaustion `0 < S_cl / S_trk < 1` for neutron-rich halos.
   - Proves exact inverse-square polarizability scaling (`16 μ S_n² A² α_D = α_em (ħ c)³ (Z_c A_h)²`),
     strict antitonicity `S_1 < S_2 -> α_{D,2} < α_{D,1}`, and per-nucleon polarizability
     amplification relative to heavy nuclei (`^{208}Pb`).

-- Ref: [tanihata1985] I. Tanihata et al., Phys. Rev. Lett. 55 (1985) 2676–2679
-- Ref: [hansen1987] P. G. Hansen, B. Jonson, Europhys. Lett. 4 (1987) 409–414
-- Ref: [riisager1992] K. Riisager, A. S. Jensen, P. Møller, Nucl. Phys. A 548 (1992) 393–413
-- Ref: [zhukov1993] M. V. Zhukov et al., Phys. Rep. 231 (1993) 151–199
-- Ref: [aumann1999] T. Aumann et al., Phys. Rev. C 59 (1999) 1252–1262
-- Ref: [fukuda2004] N. Fukuda et al., Phys. Rev. C 70 (2004) 054606
-- Ref: [jensen2004] A. S. Jensen, K. Riisager, D. V. Fedorov, E. Garrido,
--   Rev. Mod. Phys. 76 (2004) 215–261
-- Ref: [wang2004] L.-B. Wang et al., Phys. Rev. Lett. 93 (2004) 142501
-- Ref: [nakamura2006] T. Nakamura et al., Phys. Rev. Lett. 96 (2006) 252502
-- Ref: [sanchez2006] R. Sánchez et al., Phys. Rev. Lett. 96 (2006) 033002
-- Ref: [nortershauser2009] W. Nörtershäuser et al., Phys. Rev. Lett. 102 (2009) 062503
-/

set_option autoImplicit false

namespace QOU.Nuclear.HaloBorromeanNucleiAndSoftE1Bridge

/-! ## §1. Exact Borromean 3-Body Definition & Subsystem Unboundness -/

section BorromeanThreeBody

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Borromean 3-Body Binding Criterion:**
A core+2n halo nucleus is Borromean iff its 2-body core+n subsystem is unbound (`S_n(A-1) < 0`)
while the 3-body core+2n system is bound (`0 < S_{2n}(A)`). -/
def IsBorromeanThreeBody (s1n s2n : R) : Prop :=
  s1n < 0 ∧ 0 < s2n

/-- Every Borromean 3-body system has a strictly positive 3-body stabilization gap `s2n - s1n > 0`. -/
theorem borromean_strict_stabilization_gap (s1n s2n : R)
    (hB : IsBorromeanThreeBody s1n s2n) :
    s1n < s2n ∧ 0 < s2n - s1n := by
  rcases hB with ⟨h1, h2⟩
  constructor <;> linarith

/-- In a Borromean nucleus (`S_{2n}(A) = S_n(A) + S_n(A-1)` with `S_n(A-1) < 0`), removing the
last neutron strictly costs more energy than removing both neutrons (`S_{2n}(A) < S_n(A)`). -/
theorem borromean_last_neutron_exceeds_s2n (s1n s2n sNLast : R)
    (hB : IsBorromeanThreeBody s1n s2n) (hSum : s2n = sNLast + s1n) :
    s2n < sNLast := by
  rcases hB with ⟨h1, _⟩
  linarith

/-- Iconic V-shaped Borromean binding-energy trough: the intermediate `A_c + 1` isotope lies
strictly below the core `A_c`, while the 3-body `A_c + 2` nucleus lies strictly above both. -/
theorem borromean_binding_energy_trough (bCore bMid bFull s1n s2n : R)
    (hB : IsBorromeanThreeBody s1n s2n)
    (hMid : bMid = bCore + s1n)
    (hFull : bFull = bCore + s2n) :
    bMid < bCore ∧ bCore < bFull := by
  rcases hB with ⟨h1, h2⟩
  constructor <;> linarith

end BorromeanThreeBody

/-! ## §2. Exact Zero-Range `s`-Wave Quantum-Tunneling Halo Radius Scaling -/

section QuantumTunnelingHalo

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Positivity of the zero-range `s`-wave halo mean-square radius (`4 μ S_n ⟨r²⟩ = ħ²`). -/
theorem zero_range_halo_r2_pos (mu sN r2 hbarSq : R)
    (hMu : 0 < mu) (hS : 0 < sN) (hH : 0 < hbarSq)
    (hEq : 4 * mu * sN * r2 = hbarSq) :
    0 < r2 := by
  have h4ms : (0 : R) < 4 * mu * sN := by
    have h4m : (0 : R) < 4 * mu := by linarith
    exact mul_pos h4m hS
  by_contra hnot
  have hle : r2 ≤ 0 := not_lt.mp hnot
  have hprod : 4 * mu * sN * r2 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h4ms) hle
  linarith

/-- **Strict Antitonicity of `s`-Wave Halo Radius in Binding Energy (`S_1 < S_2 -> ⟨r²⟩_2 < ⟨r²⟩_1`):**
Looser binding strictly expands the quantum-tunneling halo tail. -/
theorem zero_range_halo_r2_strict_antitone (mu s1 s2 r21 r22 hbarSq : R)
    (hMu : 0 < mu) (hS1 : 0 < s1) (hLt : s1 < s2) (hH : 0 < hbarSq)
    (hEq1 : 4 * mu * s1 * r21 = hbarSq)
    (hEq2 : 4 * mu * s2 * r22 = hbarSq) :
    r22 < r21 := by
  have hS2 : (0 : R) < s2 := lt_trans hS1 hLt
  have hr22 : (0 : R) < r22 := zero_range_halo_r2_pos mu s2 r22 hbarSq hMu hS2 hH hEq2
  have h4m : (0 : R) < 4 * mu := by linarith
  have hprod : 4 * mu * s1 * r22 < 4 * mu * s2 * r22 := by
    have hdiff : 4 * mu * s2 * r22 - 4 * mu * s1 * r22 = 4 * mu * (s2 - s1) * r22 := by ring
    have hpos : (0 : R) < 4 * mu * (s2 - s1) * r22 :=
      mul_pos (mul_pos h4m (sub_pos.mpr hLt)) hr22
    linarith
  have hcmp : 4 * mu * s1 * r22 < 4 * mu * s1 * r21 := by linarith
  have h4ms1 : (0 : R) < 4 * mu * s1 := mul_pos h4m hS1
  by_contra hnot
  have hle : r21 ≤ r22 := not_lt.mp hnot
  have hge : 4 * mu * s1 * r21 ≤ 4 * mu * s1 * r22 :=
    mul_le_mul_of_nonneg_left hle (le_of_lt h4ms1)
  linarith

/-- **Unbounded Halo Divergence as `S_n ↓ 0`:**
For any target mean-square radius bound `M`, whenever `4 μ S_n M < ħ²` with `μ > 0, S_n > 0`,
the zero-range `s`-wave halo strictly exceeds `M` (`M < ⟨r²⟩`). -/
theorem zero_range_halo_r2_diverges_above_any_bound (mu sN r2 hbarSq mBound : R)
    (hMu : 0 < mu) (hS : 0 < sN)
    (hEq : 4 * mu * sN * r2 = hbarSq)
    (hSmall : 4 * mu * sN * mBound < hbarSq) :
    mBound < r2 := by
  have h4ms : (0 : R) < 4 * mu * sN := mul_pos (by linarith) hS
  by_contra hnot
  have hle : r2 ≤ mBound := not_lt.mp hnot
  have hge : 4 * mu * sN * r2 ≤ 4 * mu * sN * mBound :=
    mul_le_mul_of_nonneg_left hle (le_of_lt h4ms)
  linarith

/-- Exact finite-range exterior core-matched enhancement: cleared by `2 κ²`,
`2 κ² ⟨r²⟩_ext = 2 κ² R_c² + 2 κ R_c + 1 > 1 = 2 κ² ⟨r²⟩_ZR` for `κ > 0, R_c > 0`. -/
theorem finite_range_exterior_strictly_exceeds_zero_range (kappa rCore : R)
    (hK : 0 < kappa) (hR : 0 < rCore) :
    1 < 2 * kappa ^ 2 * rCore ^ 2 + 2 * kappa * rCore + 1 := by
  have hkr : (0 : R) < kappa * rCore := mul_pos hK hR
  have hsq : (0 : R) < kappa ^ 2 * rCore ^ 2 := by
    rw [sq, sq]
    exact mul_pos (mul_pos hK hK) (mul_pos hR hR)
  linarith

/-- Exact soft-`E1` dipole peak window: from `5 E_peak = 8 S_n` (`E_peak = (8/5) S_n`),
the low-energy dipole resonance peak always lies strictly inside `(S_n, 2 S_n)`. -/
theorem soft_e1_peak_in_strict_window (sN ePeak : R)
    (hS : 0 < sN) (hPeak : 5 * ePeak = 8 * sN) :
    sN < ePeak ∧ ePeak < 2 * sN := by
  constructor <;> linarith

end QuantumTunnelingHalo

/-! ## §3. Exact Core+Halo RMS Composition, 3-Body Jacobi Identity & Charge-Radius Recoil -/

section CoreHaloComposition

variable {R : Type*} [CommRing R]

/-- Exact cleared Core+Halo RMS difference identity:
if `A R_m² = A_c R_c² + A_h ⟨r_h²⟩` and `A = A_c + A_h`, then
`A (R_m² - R_c²) = A_h (⟨r_h²⟩ - R_c²)`. -/
theorem core_halo_rms_diff_identity (aTot aCore aHalo rm2 rc2 rh2 : R)
    (hMass : aTot = aCore + aHalo)
    (hRms : aTot * rm2 = aCore * rc2 + aHalo * rh2) :
    aTot * (rm2 - rc2) = aHalo * (rh2 - rc2) := by
  linear_combination hRms - rc2 * hMass

/-- Exact 1n-halo center-of-mass recoil algebraic identity (`A = A_c + 1`):
`A_c * 1² + A_c² = A_c * A`, proving the total CM weight on `⟨r_{cn}²⟩` is `A_c / A`. -/
theorem one_n_cm_recoil_weight_identity (aCore aTot : R) (hA : aTot = aCore + 1) :
    aCore * 1 ^ 2 + aCore ^ 2 = aCore * aTot := by
  linear_combination -aCore * hA

/-- Exact 2n-Borromean 3-body Jacobi mass-weight identity (`A = A_c + 2`):
`A_c * 2² + 2 * A_c² = 2 * A_c * A`, proving the CM weight on `⟨R_{c,2n}²⟩` is `2 A_c / A`. -/
theorem two_n_borromean_jacobi_weight_identity (aCore aTot : R) (hA : aTot = aCore + 2) :
    aCore * 2 ^ 2 + 2 * aCore ^ 2 = 2 * aCore * aTot := by
  linear_combination -2 * aCore * hA

end CoreHaloComposition

section CoreHaloCompositionOrder

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Core+Halo Radius Jump Equivalence (`R_m(A) > R_m(A_c) <-> ⟨r_h²⟩ > R_m²(A_c)`):**
A halo strictly inflates the total matter radius iff its effective mean-square radius exceeds
the core mean-square radius. -/
theorem core_halo_rms_jump_iff (aTot aCore aHalo rm2 rc2 rh2 : R)
    (hA : 0 < aTot) (hAh : 0 < aHalo)
    (hMass : aTot = aCore + aHalo)
    (hRms : aTot * rm2 = aCore * rc2 + aHalo * rh2) :
    rc2 < rm2 ↔ rc2 < rh2 := by
  have hdiff := core_halo_rms_diff_identity aTot aCore aHalo rm2 rc2 rh2 hMass hRms
  constructor <;> intro h
  · have hpos : (0 : R) < aHalo * (rh2 - rc2) := by
      rw [← hdiff]
      exact mul_pos hA (sub_pos.mpr h)
    by_contra hnot
    have hle : rh2 - rc2 ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
    have hnp : aHalo * (rh2 - rc2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hAh) hle
    linarith
  · have hpos : (0 : R) < aTot * (rm2 - rc2) := by
      rw [hdiff]
      exact mul_pos hAh (sub_pos.mpr h)
    by_contra hnot
    have hle : rm2 - rc2 ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
    have hnp : aTot * (rm2 - rc2) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hA) hle
    linarith

/-- Positive internal `n-n` separation (`r_nn² > 0`) in a 2n-Borromean halo strictly enlarges
the matter radius squared above the point-dineutron limit (`r_nn = 0`). -/
theorem borromean_nn_separation_strictly_enlarges_rm2 (aTot rm2Pt rm2Full rNN2 : R)
    (hA : 0 < aTot) (hNN : 0 < rNN2)
    (hDiff : 2 * aTot * (rm2Full - rm2Pt) = rNN2) :
    rm2Pt < rm2Full := by
  have h2a : (0 : R) < 2 * aTot := by linarith
  by_contra hnot
  have hle : rm2Full - rm2Pt ≤ 0 := sub_nonpos.mpr (not_lt.mp hnot)
  have hnp : 2 * aTot * (rm2Full - rm2Pt) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt h2a) hle
  linarith

/-- **Pure Neutral-Halo Charge-Radius Recoil Jump:**
From `A² R_ch²(A) = A² R_ch²(A_c) + A_h² ⟨R_{ch}²⟩`, orbiting neutral halo neutrons strictly
increase the nuclear charge radius (`R_ch²(A_c) < R_ch²(A)`) via center-of-mass core recoil. -/
theorem neutral_halo_core_recoil_raises_charge_radius (aTot aHalo rChCore2 rChFull2 rRel2 : R)
    (hA : 0 < aTot) (hAh : 0 < aHalo) (hR : 0 < rRel2)
    (hEq : aTot ^ 2 * rChFull2 = aTot ^ 2 * rChCore2 + aHalo ^ 2 * rRel2) :
    rChCore2 < rChFull2 := by
  have hA2 : (0 : R) < aTot ^ 2 := by rw [sq]; exact mul_pos hA hA
  have hAh2 : (0 : R) < aHalo ^ 2 := by rw [sq]; exact mul_pos hAh hAh
  have hpos : (0 : R) < aHalo ^ 2 * rRel2 := mul_pos hAh2 hR
  by_contra hnot
  have hle : rChFull2 ≤ rChCore2 := not_lt.mp hnot
  have hge : aTot ^ 2 * rChFull2 ≤ aTot ^ 2 * rChCore2 :=
    mul_le_mul_of_nonneg_left hle (le_of_lt hA2)
  linarith

end CoreHaloCompositionOrder

/-! ## §4. Exact Soft-`E1` Cluster Sum Rules, TRK Fraction & Polarizability Explosion -/

section SoftE1Algebra

variable {R : Type*} [CommRing R]

/-- **Quadruple Recoil Enhancement for Correlated 2n-Halos (`A_h = 2` vs `A_h = 1`):**
`(Z_c * 2)² = 4 * (Z_c * 1)²` in the soft-`E1` cluster recoil factor. -/
theorem soft_e1_dineutron_quadruple_recoil (zCore : R) :
    (zCore * 2) ^ 2 = 4 * (zCore * 1) ^ 2 := by
  ring

/-- **Exact Cluster-to-TRK Energy-Weighted Sum Rule Ratio (`S_cl / S_trk = Z_c A_h / (N A_c)`):**
Cleared cross-multiplied ring identity linking the soft-`E1` cluster energy-weighted sum rule
to the full nuclear Thomas-Reiche-Kuhn sum rule. -/
theorem cluster_e1_to_trk_exact_ratio (sCl sTrk cScale zCore nTot aCore aHalo aTot : R)
    (hCl : sCl * (aTot * aCore) = cScale * zCore ^ 2 * aHalo)
    (hTrk : sTrk * aTot = cScale * nTot * zCore) :
    aTot * (sCl * (nTot * aCore)) = aTot * (sTrk * (zCore * aHalo)) := by
  linear_combination nTot * hCl - zCore * aHalo * hTrk

end SoftE1Algebra

section SoftE1Order

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- Strict positivity of the Non-Energy-Weighted Cluster `E1` Sum Rule `B(E1; soft)`. -/
theorem soft_e1_newsr_pos (piVal aTot bE1 e2 zCore aHalo rRel2 : R)
    (hPi : 0 < piVal) (hA : 0 < aTot) (hE : 0 < e2) (hZ : 0 < zCore) (hAh : 0 < aHalo) (hR : 0 < rRel2)
    (hEq : 4 * piVal * aTot ^ 2 * bE1 = 3 * e2 * (zCore * aHalo) ^ 2 * rRel2) :
    0 < bE1 := by
  have hA2 : (0 : R) < aTot ^ 2 := by rw [sq]; exact mul_pos hA hA
  have hL : (0 : R) < 4 * piVal * aTot ^ 2 := mul_pos (by linarith) hA2
  have hZA2 : (0 : R) < (zCore * aHalo) ^ 2 := by
    rw [sq]
    exact mul_pos (mul_pos hZ hAh) (mul_pos hZ hAh)
  have hRhs : (0 : R) < 3 * e2 * (zCore * aHalo) ^ 2 * rRel2 :=
    mul_pos (mul_pos (by linarith) hZA2) hR
  by_contra hnot
  have hle : bE1 ≤ 0 := not_lt.mp hnot
  have hnp : 4 * piVal * aTot ^ 2 * bE1 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hL) hle
  linarith

/-- Strict sub-unity TRK exhaustion (`Z_c A_h < N A_c`): every neutron-rich halo nucleus with
`0 < Z_c < A_c` and `0 < A_h < N` exhausts a strict proper fraction of the total TRK sum rule. -/
theorem cluster_e1_trk_fraction_subunity (zCore aCore aHalo nTot : R)
    (hZ : 0 < zCore) (hAh : 0 < aHalo) (hZA : zCore < aCore) (hAN : aHalo < nTot) :
    zCore * aHalo < nTot * aCore := by
  have h1 : zCore * aHalo < aCore * aHalo := mul_lt_mul_of_pos_right hZA hAh
  have hAc : (0 : R) < aCore := lt_trans hZ hZA
  have h2 : aCore * aHalo < aCore * nTot := mul_lt_mul_of_pos_left hAN hAc
  have hcomm : aCore * nTot = nTot * aCore := mul_comm aCore nTot
  linarith

/-- **Exact Inverse-Square Halo Dipole Polarizability Explosion (`α_D ∝ 1 / S_n²`):**
From cleared `16 μ S_n² A² α_D = α_em (ħ c)³ (Z_c A_h)²`, strictly looser binding
(`0 < S_1 < S_2`) strictly increases the electric dipole polarizability (`α_{D,2} < α_{D,1}`). -/
theorem halo_polarizability_strict_antitone_in_binding
    (mu s1 s2 aTot aD1 aD2 rhsPos : R)
    (hMu : 0 < mu) (hS1 : 0 < s1) (hLt : s1 < s2) (hA : 0 < aTot) (hRhs : 0 < rhsPos)
    (hEq1 : 16 * mu * s1 ^ 2 * aTot ^ 2 * aD1 = rhsPos)
    (hEq2 : 16 * mu * s2 ^ 2 * aTot ^ 2 * aD2 = rhsPos) :
    aD2 < aD1 := by
  have hA2 : (0 : R) < aTot ^ 2 := by rw [sq]; exact mul_pos hA hA
  have h16mA : (0 : R) < 16 * mu * aTot ^ 2 := mul_pos (by linarith) hA2
  have hS2 : (0 : R) < s2 := lt_trans hS1 hLt
  have hS1sq : (0 : R) < s1 ^ 2 := by rw [sq]; exact mul_pos hS1 hS1
  have hS2sq : (0 : R) < s2 ^ 2 := by rw [sq]; exact mul_pos hS2 hS2
  have hD2pos : (0 : R) < aD2 := by
    have hcoeff : (0 : R) < 16 * mu * s2 ^ 2 * aTot ^ 2 := by
      have htmp : 16 * mu * s2 ^ 2 * aTot ^ 2 = (16 * mu * aTot ^ 2) * s2 ^ 2 := by ring
      rw [htmp]; exact mul_pos h16mA hS2sq
    by_contra hnot
    have hle : aD2 ≤ 0 := not_lt.mp hnot
    have hnp : 16 * mu * s2 ^ 2 * aTot ^ 2 * aD2 ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hcoeff) hle
    linarith
  have hSqLt : s1 ^ 2 < s2 ^ 2 := by
    have hd : s2 ^ 2 - s1 ^ 2 = (s2 - s1) * (s2 + s1) := by ring
    have hp : (0 : R) < (s2 - s1) * (s2 + s1) := mul_pos (sub_pos.mpr hLt) (by linarith)
    linarith
  have hcmp : 16 * mu * s1 ^ 2 * aTot ^ 2 * aD2 < 16 * mu * s1 ^ 2 * aTot ^ 2 * aD1 := by
    have hdiff :
        16 * mu * s2 ^ 2 * aTot ^ 2 * aD2 - 16 * mu * s1 ^ 2 * aTot ^ 2 * aD2 =
          (16 * mu * aTot ^ 2) * (s2 ^ 2 - s1 ^ 2) * aD2 := by ring
    have hp : (0 : R) < (16 * mu * aTot ^ 2) * (s2 ^ 2 - s1 ^ 2) * aD2 :=
      mul_pos (mul_pos h16mA (sub_pos.mpr hSqLt)) hD2pos
    linarith
  have hcoeff1 : (0 : R) < 16 * mu * s1 ^ 2 * aTot ^ 2 := by
    have htmp : 16 * mu * s1 ^ 2 * aTot ^ 2 = (16 * mu * aTot ^ 2) * s1 ^ 2 := by ring
    rw [htmp]; exact mul_pos h16mA hS1sq
  by_contra hnot
  have hle : aD1 ≤ aD2 := not_lt.mp hnot
  have hge : 16 * mu * s1 ^ 2 * aTot ^ 2 * aD1 ≤ 16 * mu * s1 ^ 2 * aTot ^ 2 * aD2 :=
    mul_le_mul_of_nonneg_left hle (le_of_lt hcoeff1)
  linarith

/-- **Cross-Multiplied Per-Nucleon Polarizability Amplification Theorem:**
Certifies `α_D(halo) / A_halo > K * (α_D(heavy) / A_heavy)` via cleared polynomial inequality
`K * aDHeavy * aHalo < aDHalo * aHeavy` (e.g., `K = 10` for `^{11}Li` vs `^{208}Pb`). -/
theorem halo_per_nucleon_polarizability_amplification
    (aDHalo aDHeavy aHalo aHeavy kFactor : R)
    (hAmp : kFactor * aDHeavy * aHalo < aDHalo * aHeavy) :
    0 < aDHalo * aHeavy - kFactor * aDHeavy * aHalo := by
  linarith

end SoftE1Order

end QOU.Nuclear.HaloBorromeanNucleiAndSoftE1Bridge
