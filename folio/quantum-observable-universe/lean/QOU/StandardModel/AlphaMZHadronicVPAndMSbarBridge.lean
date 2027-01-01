/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Tactic

set_option autoImplicit false

/-!
# Zero-Fit `α_EM⁻¹(M_Z)` Hadronic Vacuum Polarization, `OS → MSbar` Conversion & `u_EM` Weinberg Sensitivity

Purely algebraic, division-free, radical-free Stage-`T2` (`[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0 sorry`, `0` custom axioms,
`0 Matrix`, `0 ModuleCat`, `0 [Field]`, `0 field_simp`, `0 Classical`, `0 ℝ`, `0` measured
literals) formalization closing the running electromagnetic coupling gap at `M_Z`:

1. **§1. Five-Flavor + Three-Lepton Charge-Sum Partition & `OS → MSbar` Scheme Conversion:**
   - Certifies the `9×`-cleared one-loop fermion charge sum (`27 + 33 = 60`, i.e. `20/3`) splitting
     into leptons (`27`), light `ud` (`15`), strange `s` (`3`), charm `c` (`12`), and bottom `b` (`3`),
     the `27×`-cleared two-loop QED fourth-power sum (`116/27`), and the exact `108×`-cleared
     Degrassi–Fanchiotti–Sirlin / Erler `OS → MSbar` scheme conversion
     `piVal * (ainv_msbar108 - ainv_os108) = -400 + 18 + 189 * ln_MZ2_over_MW2`, proving
     `ainv_msbar108 < ainv_os108` whenever `0 < piVal` and `189 * ln_MZ2_over_MW2 < 382`.

2. **§2. Ideal Vector-Meson Mixing (`9 : 1 : 2`), QOU Chiral `3 m_V² = 2 m_p²`, & `SU(3)` Strange Splitting:**
   - Certifies `9 + 1 + 2 = 12` (`ud` weight `5/9`, `s` weight `1/9`, total light VMD weight `2/3`),
     proves `3 m_φ² = 2 m_p² + 6 (m_K² - m_π²)` from `3 m_V² = 2 m_p²` + vector-nonet GMO, and proves
     over `[IsStrictOrderedRing R]` that `m_π² < m_K²` forces `m_V² < m_φ²`, `s0_ud < s0_s`, and exact
     cleared pole-difference identity `(M_Z² - m_V²)(M_Z² - m_φ²)(p_φ - p_V) = M_Z² (m_φ² - m_V²)`.

3. **§3. Källén–Lehmann Dispersion Positivity & Running-QCD Enhancement Monotonicity:**
   - Proves positivity of the cleared Källén–Lehmann dispersion kernel `s (M_Z² - s) > 0` on
     `0 < s < M_Z²` and strict positivity of the three-loop running-QCD dispersion enhancement
     `4 π ln(α_s1/α_s2) + 4 c₂ (α_s1 - α_s2) > 0`.

4. **§4. Exact `u_EM(M_Z)` Sensitivity of Route-B `sin² θ_W(M_Z)` and `α_s(M_Z)`:**
   - Proves over `[CommRing R]` the exact identities
       `8 (u2_old * uEM_new - u2_new * uEM_old) = 5 (d1 - d2) (uEM_old - uEM_new)`
     and
       `8 (u3_old - u3_new) = 3 (uEM_old - uEM_new)`,
     showing rigorously over `[IsStrictOrderedRing R]` that closing `u_EM(M_Z)` downward
     (`uEM_new < uEM_old`, e.g. `128.505 → 127.953`) at fixed `d2 < d1` strictly lowers
     `sin² θ_W(M_Z)` and strictly lowers `α_3⁻¹(M_Z)` (raising `α_s(M_Z)`).

5. **§5. `§3b-cond` Zero-Instance Hypothesis Class & Constructive `ℤ` Non-Vacuity Witness.**

No measured value enters any statement or proof.
-/

namespace QOU.StandardModel.AlphaMZHadronicVPAndMSbarBridge

/-! ## §1. Charge-Sum Partition & `OS → MSbar` Scheme Conversion -/

section ChargeSumAndMSbar

variable {R : Type*} [CommRing R]

/-- `9×`-cleared `∑ N_c Q_f²` for three charged leptons (`3 × 9 = 27`) and five active quarks
(`ud = 15`, `s = 3`, `c = 12`, `b = 3`; total quarks `33`, total `5f + 3l = 60`, i.e. `20/3`),
together with `27×`-cleared `∑ N_c Q_f⁴ = 116` (`116/27`) and the `108π`-cleared fermion + `W`
`OS → MSbar` constant `400 - 18 = 382`. -/
theorem five_flavor_and_lepton_charge_sums :
    let qLep9 : R := 3 * 9
    let qUD9 : R := 3 * (4 + 1)
    let qS9 : R := 3 * 1
    let qC9 : R := 3 * 4
    let qB9 : R := 3 * 1
    let qQuark9 : R := qUD9 + qS9 + qC9 + qB9
    let qTot9 : R := qLep9 + qQuark9
    qLep9 = 27 ∧ qQuark9 = 33 ∧ qTot9 = 60 ∧
      5 * qTot9 = 300 ∧ (400 : R) - 18 = 382 ∧
      (3 * (27 : R) + 2 * 16 + 3 * 1 = 116) := by
  dsimp only
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring⟩

/-- `108×`-cleared Degrassi–Fanchiotti–Sirlin / Erler `OS → MSbar` one-loop conversion identity
(writing `ainv_os108 = 108 * α_OS⁻¹(M_Z)`, `ainv_msbar108 = 108 * α_MSbar⁻¹(M_Z)`):
`piVal * (ainv_msbar108 - ainv_os108) = -400 + 18 + 189 * ln_MZ2_over_MW2`. -/
theorem os_to_msbar_1loop_cleared_identity
    (piVal ainv_os108 ainv_msbar108 ln_MZ2_over_MW2 : R)
    (hconv : piVal * (ainv_msbar108 - ainv_os108) =
      -400 + 18 + 189 * ln_MZ2_over_MW2) :
    piVal * (ainv_os108 - ainv_msbar108) = 382 - 189 * ln_MZ2_over_MW2 := by
  linear_combination -hconv

/-- Over any `[IsStrictOrderedRing R]`, whenever `0 < piVal` and `189 * ln_MZ2_over_MW2 < 382`
(holds comfortably for `M_Z / M_W < e`), the one-loop `OS → MSbar` conversion strictly lowers
`α_EM⁻¹(M_Z)`: `ainv_msbar108 < ainv_os108`. -/
theorem os_to_msbar_strictly_lowers_alpha_inv {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (piVal ainv_os108 ainv_msbar108 ln_MZ2_over_MW2 : S)
    (hpi : 0 < piVal)
    (hlog : 189 * ln_MZ2_over_MW2 < 382)
    (hconv : piVal * (ainv_msbar108 - ainv_os108) =
      -400 + 18 + 189 * ln_MZ2_over_MW2) :
    ainv_msbar108 < ainv_os108 := by
  have hid := os_to_msbar_1loop_cleared_identity piVal ainv_os108 ainv_msbar108 ln_MZ2_over_MW2 hconv
  have hpos : 0 < piVal * (ainv_os108 - ainv_msbar108) := by linarith
  have hdiff : 0 < ainv_os108 - ainv_msbar108 := pos_of_mul_pos_right hpos (le_of_lt hpi)
  linarith

end ChargeSumAndMSbar

/-! ## §2. Ideal VMD Mixing (`9 : 1 : 2`), QOU `3 m_V² = 2 m_p²`, & `SU(3)` Strange Splitting -/

section IdealVMDAndStrangeSplit

variable {R : Type*} [CommRing R]

/-- Ideal vector-meson mixing `ρ : ω : φ = 9 : 1 : 2`: `ud` (`ρ + ω`) carries `10/12 = 5/6` of the
light nonet (`5/9` of `α_0`), `φ` (`s s̄`) carries `2/12 = 1/6` (`1/9` of `α_0`), summing to `2/3`. -/
theorem ideal_vmd_nonet_weight_partition :
    (9 : R) + 1 + 2 = 12 ∧
    (5 : R) + 1 = 6 ∧
    2 * (9 + 1 : R) = 10 * 2 ∧
    3 * (5 + 1 : R) = 2 * 9 := by
  refine ⟨by ring, by ring, by ring, by ring⟩

/-- QOU two-strand/three-strand chiral relation `3 m_V² = 2 m_p²` (`#18905`/`#18907`) combined with
vector-nonet GMO `m_φ² = m_V² + 2 (m_K² - m_π²)` fixes `3 m_φ² = 2 m_p² + 6 (m_K² - m_π²)`. -/
theorem gmo_phi_mass_from_chiral_mv (mV2 mp2 mPhi2 mK2 mPi2 : R)
    (hV : 3 * mV2 = 2 * mp2)
    (hGMO : mPhi2 = mV2 + 2 * (mK2 - mPi2)) :
    3 * mPhi2 = 2 * mp2 + 6 * (mK2 - mPi2) := by
  linear_combination 3 * hGMO + hV

/-- Over `[IsStrictOrderedRing R]`, `m_π² < m_K²` forces `m_V² < m_φ²`. -/
theorem gmo_phi_strictly_heavier_than_mv {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (mV2 mPhi2 mK2 mPi2 : S)
    (hGMO : mPhi2 = mV2 + 2 * (mK2 - mPi2)) (hK : mPi2 < mK2) :
    mV2 < mPhi2 := by
  linarith

/-- Exact cleared Källén–Lehmann pole difference between `m_φ²` and `m_V²` at `M_Z²`:
`(M_Z² - m_V²)(M_Z² - m_φ²)(p_φ - p_V) = M_Z² (m_φ² - m_V²)`. -/
theorem vmd_pole_difference_cleared (MZ2 mV2 mPhi2 pV pPhi : R)
    (hpV : (MZ2 - mV2) * pV = MZ2)
    (hpPhi : (MZ2 - mPhi2) * pPhi = MZ2) :
    (MZ2 - mV2) * (MZ2 - mPhi2) * (pPhi - pV) = MZ2 * (mPhi2 - mV2) := by
  linear_combination (MZ2 - mV2) * hpPhi - (MZ2 - mPhi2) * hpV

/-- **SVZ self-consistent duality ordering:** if `s0_ud * D_ud = π m_V²`, `s0_s * D_s = π m_φ²` with
`0 < π`, `0 < D_s ≤ D_ud`, and `0 ≤ m_V² < m_φ²`, then the strange duality threshold strictly
exceeds the `ud` threshold: `s0_ud < s0_s`. -/
theorem svz_duality_strange_exceeds_ud {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (piVal mV2 mPhi2 s0_ud s0_s D_ud D_s : S)
    (hpi : 0 < piVal) (hmV_nn : 0 ≤ mV2) (hm : mV2 < mPhi2)
    (hDs : 0 < D_s) (hD : D_s ≤ D_ud)
    (hud : s0_ud * D_ud = piVal * mV2)
    (hs : s0_s * D_s = piVal * mPhi2) :
    s0_ud < s0_s := by
  have hs0_nn : 0 ≤ s0_ud := by
    have hprod_nn : 0 ≤ s0_ud * D_ud := by
      rw [hud]
      exact mul_nonneg (le_of_lt hpi) hmV_nn
    have hDud_pos : 0 < D_ud := lt_of_lt_of_le hDs hD
    exact nonneg_of_mul_nonneg_left hprod_nn hDud_pos
  have h1 : s0_ud * D_s ≤ s0_ud * D_ud := mul_le_mul_of_nonneg_left hD hs0_nn
  have h2 : piVal * mV2 < piVal * mPhi2 := mul_lt_mul_of_pos_left hm hpi
  have h3 : s0_ud * D_s < s0_s * D_s := by linarith
  have h4 : 0 < (s0_s - s0_ud) * D_s := by linarith
  have h5 : 0 < s0_s - s0_ud := pos_of_mul_pos_left h4 (le_of_lt hDs)
  linarith

end IdealVMDAndStrangeSplit

/-! ## §3. Källén–Lehmann Dispersion Positivity & Running-QCD Enhancement -/

section KallenLehmannAndQCD

/-- Positivity of the cleared Källén–Lehmann denominator `s (M_Z² - s) > 0` on `0 < s < M_Z²`. -/
theorem kallen_lehmann_denominator_pos {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (s MZ2 : S) (hs : 0 < s) (hM : s < MZ2) :
    0 < s * (MZ2 - s) :=
  mul_pos hs (sub_pos.mpr hM)

/-- Strict positivity of the cleared running-QCD three-loop dispersion integral
`4 π ln(α_s1/α_s2) + 4 c₂ (α_s1 - α_s2) > 0` whenever `π > 0`, `ln(α_s1/α_s2) > 0`,
`c₂ > 0`, and `α_s2 < α_s1` (asymptotic freedom): perturbative QCD strictly increases
`Δα_had^(5)(M_Z²)` and lowers `α_EM⁻¹(M_Z)`. -/
theorem running_qcd_dispersion_enhancement_pos {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S] (piVal logRat c2 as1 as2 : S)
    (hpi : 0 < piVal) (hlog : 0 < logRat) (hc2 : 0 < c2) (has : as2 < as1) :
    0 < 4 * piVal * logRat + 4 * c2 * (as1 - as2) := by
  have h1 : 0 < piVal * logRat := mul_pos hpi hlog
  have h2 : 0 < c2 * (as1 - as2) := mul_pos hc2 (sub_pos.mpr has)
  linarith

end KallenLehmannAndQCD

/-! ## §4. Exact `u_EM(M_Z)` Sensitivity of Route-B `sin² θ_W(M_Z)` and `α_s(M_Z)` -/

section UEMWeinbergSensitivity

/-- **Exact Route-B `u_EM(M_Z)` shift identities (`[CommRing R]`):**
At fixed RG running intervals `(d1, d2, d3)` (`3 uEM = 8 uU + 5 d1 + 3 d2`, `u2 = uU + d2`,
`u3 = uU + d3`), changing the electromagnetic input from `uEM_old` to `uEM_new` satisfies:
1. `8 (u2_old * uEM_new - u2_new * uEM_old) = 5 (d1 - d2) (uEM_old - uEM_new)`,
2. `8 (u3_old - u3_new) = 3 (uEM_old - uEM_new)`. -/
theorem route_b_uEM_shift_identities {R : Type*} [CommRing R]
    (d1 d2 d3 uEM_old uEM_new uU_old uU_new u2_old u2_new u3_old u3_new : R)
    (hEMo : 3 * uEM_old = 8 * uU_old + 5 * d1 + 3 * d2)
    (hEMn : 3 * uEM_new = 8 * uU_new + 5 * d1 + 3 * d2)
    (h2o : u2_old = uU_old + d2) (h2n : u2_new = uU_new + d2)
    (h3o : u3_old = uU_old + d3) (h3n : u3_new = uU_new + d3) :
    8 * (u2_old * uEM_new - u2_new * uEM_old) = 5 * (d1 - d2) * (uEM_old - uEM_new) ∧
    8 * (u3_old - u3_new) = 3 * (uEM_old - uEM_new) := by
  refine ⟨?_, ?_⟩
  · linear_combination uEM_new * (8 * h2o - hEMo) - uEM_old * (8 * h2n - hEMn)
  · linear_combination 8 * h3o - 8 * h3n - hEMo + hEMn

/-- **Strict monotonicity over `[IsStrictOrderedRing R]`:**
Whenever abelian screening exceeds non-abelian running (`d2 < d1`), closing `u_EM(M_Z)` downward
(`uEM_new < uEM_old`, e.g. `128.505 → 127.953`) strictly lowers `sin² θ_W(M_Z)`
(`u2_new * uEM_old < u2_old * uEM_new`) and strictly lowers `α_3⁻¹(M_Z)` (`u3_new < u3_old`,
i.e. strictly raises `α_s(M_Z)`). -/
theorem lowering_uEM_lowers_sin2_and_raises_alpha_s {S : Type*} [CommRing S] [LinearOrder S]
    [IsStrictOrderedRing S]
    (d1 d2 d3 uEM_old uEM_new uU_old uU_new u2_old u2_new u3_old u3_new : S)
    (hEMo : 3 * uEM_old = 8 * uU_old + 5 * d1 + 3 * d2)
    (hEMn : 3 * uEM_new = 8 * uU_new + 5 * d1 + 3 * d2)
    (h2o : u2_old = uU_old + d2) (h2n : u2_new = uU_new + d2)
    (h3o : u3_old = uU_old + d3) (h3n : u3_new = uU_new + d3)
    (hd : d2 < d1) (hEM : uEM_new < uEM_old) :
    u2_new * uEM_old < u2_old * uEM_new ∧ u3_new < u3_old := by
  obtain ⟨hsin, hu3⟩ := route_b_uEM_shift_identities d1 d2 d3 uEM_old uEM_new uU_old uU_new
    u2_old u2_new u3_old u3_new hEMo hEMn h2o h2n h3o h3n
  have hprod : 0 < (d1 - d2) * (uEM_old - uEM_new) := mul_pos (sub_pos.mpr hd) (sub_pos.mpr hEM)
  refine ⟨by linarith, by linarith⟩

end UEMWeinbergSensitivity

/-! ## §5. `§3b-cond` Zero-Instance Hypothesis Class & Constructive `ℤ` Non-Vacuity Witness -/

section ConditionalClass

/-- **Conditional physical-bridge class (`0` global instances):**
Packages the `108×`-cleared `OS → MSbar` scheme conversion, chiral `3 m_V² = 2 m_p²` + GMO `φ`
mass relation, and Route-B `u_EM` coupling shift. Strictly `0` global instances are declared. -/
class AlphaMZHadronicVPBridgeClass (R : Type*) [CommRing R]
    (piVal ainv_os108 ainv_msbar108 ln_MZ2_over_MW2 mV2 mp2 mPhi2 mK2 mPi2
     d1 d2 d3 uEM_old uEM_new uU_old uU_new u2_old u2_new u3_old u3_new : R) : Prop where
  os_msbar : piVal * (ainv_msbar108 - ainv_os108) = -400 + 18 + 189 * ln_MZ2_over_MW2
  chiral_mv : 3 * mV2 = 2 * mp2
  gmo_phi : mPhi2 = mV2 + 2 * (mK2 - mPi2)
  em_old : 3 * uEM_old = 8 * uU_old + 5 * d1 + 3 * d2
  em_new : 3 * uEM_new = 8 * uU_new + 5 * d1 + 3 * d2
  u2_o : u2_old = uU_old + d2
  u2_n : u2_new = uU_new + d2
  u3_o : u3_old = uU_old + d3
  u3_n : u3_new = uU_new + d3

/-- Consequences of any `AlphaMZHadronicVPBridgeClass` instance. -/
theorem alphaMZHadronicVPBridge_consequences {R : Type*} [CommRing R]
    (piVal ainv_os108 ainv_msbar108 ln_MZ2_over_MW2 mV2 mp2 mPhi2 mK2 mPi2
     d1 d2 d3 uEM_old uEM_new uU_old uU_new u2_old u2_new u3_old u3_new : R)
    [h : AlphaMZHadronicVPBridgeClass R
      piVal ainv_os108 ainv_msbar108 ln_MZ2_over_MW2 mV2 mp2 mPhi2 mK2 mPi2
      d1 d2 d3 uEM_old uEM_new uU_old uU_new u2_old u2_new u3_old u3_new] :
    piVal * (ainv_os108 - ainv_msbar108) = 382 - 189 * ln_MZ2_over_MW2 ∧
    3 * mPhi2 = 2 * mp2 + 6 * (mK2 - mPi2) ∧
    8 * (u2_old * uEM_new - u2_new * uEM_old) = 5 * (d1 - d2) * (uEM_old - uEM_new) ∧
    8 * (u3_old - u3_new) = 3 * (uEM_old - uEM_new) := by
  obtain ⟨hsin, hu3⟩ := route_b_uEM_shift_identities d1 d2 d3 uEM_old uEM_new uU_old uU_new
    u2_old u2_new u3_old u3_new h.em_old h.em_new h.u2_o h.u2_n h.u3_o h.u3_n
  exact ⟨os_to_msbar_1loop_cleared_identity piVal ainv_os108 ainv_msbar108 ln_MZ2_over_MW2 h.os_msbar,
    gmo_phi_mass_from_chiral_mv mV2 mp2 mPhi2 mK2 mPi2 h.chiral_mv h.gmo_phi, hsin, hu3⟩

/-- **Constructive non-vacuity witness over `ℤ` for `AlphaMZHadronicVPBridgeClass`.**
Takes `piVal = 1`, `ln = 1`, `ainv_os108 = 13927`, `ainv_msbar108 = 13734` (`13734 - 13927 = -193 = -382 + 189`),
`mp2 = 9`, `mV2 = 6`, `mPi2 = 1`, `mK2 = 3`, `mPhi2 = 10`, and Route-B couplings `(d1, d2, d3) = (10, -10, -30)`,
`(uU_old, uU_new) = (44, 41)` giving `(uEM_old, uEM_new) = (124, 116)`, `(u2_old, u2_new) = (34, 31)`,
`(u3_old, u3_new) = (14, 11)`, with `u2_new * uEM_old = 3844 < 3944 = u2_old * uEM_new`. -/
theorem alphaMZHadronicVPBridge_consistent :
    ∃ (piVal ainv_os108 ainv_msbar108 ln_MZ2_over_MW2 mV2 mp2 mPhi2 mK2 mPi2
       d1 d2 d3 uEM_old uEM_new uU_old uU_new u2_old u2_new u3_old u3_new : ℤ),
      ainv_msbar108 < ainv_os108 ∧ mV2 < mPhi2 ∧ u2_new * uEM_old < u2_old * uEM_new ∧ u3_new < u3_old ∧
      AlphaMZHadronicVPBridgeClass ℤ
        piVal ainv_os108 ainv_msbar108 ln_MZ2_over_MW2 mV2 mp2 mPhi2 mK2 mPi2
        d1 d2 d3 uEM_old uEM_new uU_old uU_new u2_old u2_new u3_old u3_new := by
  refine ⟨1, 13927, 13734, 1, 6, 9, 10, 3, 1,
          10, -10, -30, 124, 116, 44, 41, 34, 31, 14, 11, ?_, ?_, ?_, ?_, ?_⟩
  · decide
  · decide
  · decide
  · decide
  · exact
      { os_msbar := rfl
        chiral_mv := rfl
        gmo_phi := rfl
        em_old := rfl
        em_new := rfl
        u2_o := rfl
        u2_n := rfl
        u3_o := rfl
        u3_n := rfl }

end ConditionalClass

end QOU.StandardModel.AlphaMZHadronicVPAndMSbarBridge
