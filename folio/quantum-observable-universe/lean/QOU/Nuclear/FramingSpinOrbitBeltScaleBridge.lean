/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow
import QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation
import QOU.MassTheory.FramingSpinOrbitDiracScale

/-!
# Framing Spin–Orbit `2ℓ + 1` Ribbon/Belt Unification & Scale Window Bridge (`qou-frso`)

Unifies over `[CommRing R]` and strict ordered fields `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`
(`0 sorry`, `0` custom axioms, `0` `ℝ`/`ℂ` imports; Refs: `qou-frso`, `qou-clkh`) the Jones–Wenzl
ribbon-twist `2ℓ + 1` spin–orbit shape (`RibbonTwistSpinOrbitShapeAndWindow`), the `2(ℓ + 1)`
equatorial `q`-tetrahedron belt perimeter (`ThreeDimTetrahedralVsOneDimChainSaturation`), and the
categorical Dirac spatial–Reeb coupling (`FramingSpinOrbitDiracScale`):

1. **§1 — Strand-Twist Cancellation & Exact Subshell–Belt Identity (`[CommRing R]` & `ℕ`):**
   - **Cancellation of uniform per-strand framing shifts (`dressedRibbonTwist_spinOrbit_ratio_eq`):**
     Any common strand-framing unit `u_strand : Rˣ` multiplying both `j_+ = ℓ + 1/2` (`n_+ = 2ℓ + 1`)
     and `j_- = ℓ - 1/2` (`n_- = 2ℓ - 1`) channels cancels identically in their ratio, leaving
     `((A^4)^{2ℓ + 1} : Rˣ)` with zero dependence on the free strand-twist label `T(t)`.
   - **Exact equivalence with `#10835`'s `2(ℓ + 1)` equatorial belt (`intruderSubshell_eq_equatorialBelt`):**
     For every oscillator shell `N` and orbital `ℓ ≥ 1`:
     - `subshellDegeneracy ⟨N, ℓ, true⟩ = equatorialBeltLen ℓ = 2(ℓ + 1)` (`8, 10, 12, 14` at
       `ℓ = 3, 4, 5, 6`),
     - `subshellDegeneracy ⟨N, ℓ, false⟩ = equatorialBeltLen (ℓ - 1) = 2ℓ`,
     - `subshellDegeneracy ⟨N, ℓ, true⟩ - subshellDegeneracy ⟨N, ℓ, false⟩ = 2` (matching the
       `2`-nucleon α-pair roof step of `beltPortOcclusion`),
     - `(2ℓ + 1)(2ℓ + 3) - (2ℓ - 1)(2ℓ + 1) = 4(2ℓ + 1) = 2 * (equatorialBeltLen ℓ + equatorialBeltLen (ℓ - 1))`.
   - **Exact agreement of Mayer–Jensen cumulative closures and equatorial-belt magic closures:**
     `(List.range 7).map mayerJensenCumulative = (List.range 7).map beltMagicClosure = [2, 8, 20, 28, 50, 82, 126]`.

2. **§2 — Scale Homogeneity (`S_leak`), Exact Hexagon Projection `(41 / 676, 4 / 53)`, & Proton-`q₀`
   Coupling Placement (`[Field K] [LinearOrder K] [IsStrictOrderedRing K]`):**
   - **Energy-scale homogeneity (`spinOrbit_scale_homogeneity`):**
     Scaling `(ω, C, D) ↦ (V₀ * ω, V₀ * C, V₀ * D)` multiplies every Nilsson level difference by
     `V₀` while preserving `InMayerJensenIntruderCone` and `InZeroFPSevenMagicGapChamber` for all
     `0 < V₀` (`qou-frso`: closure ordering constrains only `(C / ω, D / ω)` inside a positive-width
     window and leaves the absolute MeV energy carrier `V₀` unfixed in the 1D ribbon sector).
   - **Exact rational projection bounds of `InZeroFPSevenMagicGapChamber` (`cum ≤ 184`):**
     `InZeroFPSevenMagicGapChamber ω C D → 41 / 676 < C / ω ∧ C / ω < 4 / 53 ∧ 1 / 53 < D / ω ∧ D / ω < 11 / 430`.
   - **Proton-`q₀` (`110997 / 100000 ≤ q ≤ 110998 / 100000`) coupling placement:**
     1. Both the bare Dirac half-coupling `(q - 1) / 2` (with Woods–Saxon `D = (q - 1) / 4`) and
        the Turaev–Viro hinge half-coupling `turaevViroHinge q / 2` (with `D = turaevViroHinge q / 4`)
        lie strictly inside `InMayerJensenIntruderCone 1 C D` (and `43 / 39 < q < 19 / 17`, achieving
        `7 / 7` magic-gap dominance up to `cum ≤ 140`), while satisfying `< 41 / 676` (so the
        `1j_{15/2} < 1i_{11/2}` facet at `cum = 152` excludes them from the extended `cum ≤ 184`
        chamber for every `D`).
     2. Meanwhile, the Kenyon `q`-tetrahedral facet-weighted coupling `ρ * ((q - 1) / 2)`
        (`ρ² = kenyonRhoSq q`, `12203 / 10000 < ρ < 12205 / 10000`) lies strictly inside **both**
        `InMayerJensenIntruderCone 1 (ρ * ((q - 1) / 2)) (11 / 500)` and
        `InZeroFPSevenMagicGapChamber 1 (ρ * ((q - 1) / 2)) (11 / 500)`.

-- Ref: [reshetikhin-turaev1990] N. Reshetikhin, V. G. Turaev, Commun. Math. Phys. 127 (1990) 1–26
-- Ref: [wenzl1988] H. Wenzl, Invent. Math. 92 (1988) 349–383
-- Ref: [mayer1949] M. Goeppert Mayer, Phys. Rev. 75 (1949) 1969–1970
-- Ref: [haxel-jensen-suess1949] O. Haxel, J. H. D. Jensen, H. E. Suess, Phys. Rev. 75 (1949) 1766
-- Ref: [turaev-viro1992] V. G. Turaev, O. Y. Viro, Topology 31 (1992) 865–902
-/

set_option autoImplicit false

namespace QOU.Nuclear.FramingSpinOrbitBeltScaleBridge

open QOU.Nuclear.RibbonTwistSpinOrbitShapeAndWindow
open QOU.Nuclear.ThreeDimTetrahedralVsOneDimChainSaturation

/-! ## §1. Strand-Twist Cancellation & Exact Ribbon–Belt Unification (`[CommRing R]` & `ℕ`) -/

section RibbonBeltUnification

/-- **Uniform Strand-Framing Cancellation (`[CommRing R]`, `def:strand-twist-datum`):**
If a common strand-framing unit `u_strand : Rˣ` (such as `A^{c · T(t)}`) dresses both spin–orbit
channels `n_+ = 2ℓ + 1` and `n_- = 2ℓ - 1` of orbital `ℓ ≥ 1`, it cancels identically in their
ratio, isolating the parameter-free Jones–Wenzl ribbon factor `(A^4)^{2ℓ + 1}`. -/
theorem dressedRibbonTwist_spinOrbit_ratio_eq {R : Type*} [CommRing R]
    (u_strand A : Rˣ) {ℓ : ℕ} (hℓ : 1 ≤ ℓ) :
    (u_strand * ribbonTwistJWUnit A (2 * ℓ + 1)) *
        (u_strand * ribbonTwistJWUnit A (2 * ℓ - 1))⁻¹ =
      (A ^ 4) ^ (2 * ℓ + 1) := by
  calc
    (u_strand * ribbonTwistJWUnit A (2 * ℓ + 1)) *
        (u_strand * ribbonTwistJWUnit A (2 * ℓ - 1))⁻¹
        = u_strand * (ribbonTwistJWUnit A (2 * ℓ + 1) *
            ((ribbonTwistJWUnit A (2 * ℓ - 1))⁻¹ * u_strand⁻¹)) := by
          rw [mul_inv_rev, mul_assoc]
    _ = (u_strand * u_strand⁻¹) *
          (ribbonTwistJWUnit A (2 * ℓ + 1) * (ribbonTwistJWUnit A (2 * ℓ - 1))⁻¹) := by
          simp only [mul_assoc, mul_comm, mul_left_comm]
    _ = (A ^ 4) ^ (2 * ℓ + 1) := by
          rw [mul_inv_cancel, one_mul, ribbonTwist_spinOrbit_ratio_eq_q_pow A hℓ]

/-- **Exact Subshell–Belt & Casimir–Belt Unification (`ℕ`, `ℓ ≥ 1`):**
For every oscillator shell `N` and orbital angular momentum `ℓ ≥ 1`:
1. The aligned intruder subshell `j_+ = ℓ + 1/2` has occupancy `2j_+ + 1 = equatorialBeltLen ℓ = 2(ℓ + 1)`,
   coinciding identically with the perimeter tetrahedron count of `#10835`'s equatorial belt.
2. The anti-aligned partner `j_- = ℓ - 1/2` has occupancy `2j_- + 1 = equatorialBeltLen (ℓ - 1) = 2ℓ`.
3. Their occupancy difference is `2` (one spin-paired nucleon doublet / half α-quartet roof step).
4. The Jones–Wenzl Casimir exponent difference `(2ℓ + 1)(2ℓ + 3) - (2ℓ - 1)(2ℓ + 1) = 4(2ℓ + 1)`
   equals `2 * (equatorialBeltLen ℓ + equatorialBeltLen (ℓ - 1))`. -/
theorem intruderSubshell_eq_equatorialBelt (N : ℕ) {ℓ : ℕ} (hℓ : 1 ≤ ℓ) :
    subshellDegeneracy ⟨N, ℓ, true⟩ = equatorialBeltLen ℓ ∧
    subshellDegeneracy ⟨N, ℓ, false⟩ = equatorialBeltLen (ℓ - 1) ∧
    subshellDegeneracy ⟨N, ℓ, true⟩ - subshellDegeneracy ⟨N, ℓ, false⟩ = 2 ∧
    (2 * ℓ + 1) * (2 * ℓ + 3) - (2 * ℓ - 1) * (2 * ℓ + 1) =
      2 * (equatorialBeltLen ℓ + equatorialBeltLen (ℓ - 1)) := by
  have hne : ℓ ≠ 0 := by omega
  refine ⟨?_, ?_, ?_, ?_⟩
  · simp [subshellDegeneracy, equatorialBeltLen, hne]
    omega
  · simp [subshellDegeneracy, equatorialBeltLen, hne]
    omega
  · simp [subshellDegeneracy, hne]
  · rw [jwCasimir_spinOrbit_diff_nat hℓ]
    unfold equatorialBeltLen
    omega

/-- Across the four Borromean spin–orbit intruder shells `ℓ ∈ [3, 4, 5, 6]` (`1f_{7/2}, 1g_{9/2},
1h_{11/2}, 1i_{13/2}`), both `subshellDegeneracy ⟨ℓ, ℓ, true⟩` and `equatorialBeltLen ℓ` evaluate to
`[8, 10, 12, 14]`, and Mayer–Jensen cumulative closures agree termwise with `beltMagicClosure`
(`[2, 8, 20, 28, 50, 82, 126]`). -/
theorem mayerJensen_and_equatorialBelt_closures_agree :
    ([3, 4, 5, 6].map fun ℓ => subshellDegeneracy ⟨ℓ, ℓ, true⟩) = [8, 10, 12, 14] ∧
    ([3, 4, 5, 6].map equatorialBeltLen) = [8, 10, 12, 14] ∧
    (List.range 7).map mayerJensenCumulative = (List.range 7).map beltMagicClosure ∧
    (List.range 7).map beltMagicClosure = [2, 8, 20, 28, 50, 82, 126] := by
  decide

end RibbonBeltUnification

/-! ## §2. Scale Homogeneity (`S_leak`), Exact `(41/676, 4/53)` Window, & Proton-`q₀` Placement -/

section ScaleWindowAndPlacement

/-- **Scale Homogeneity of `twiceNilssonCentroidEnergy` (`[CommRing R]`):**
Rescaling `(ω, C, D) ↦ (V₀ * ω, V₀ * C, V₀ * D)` multiplies every subshell energy and splitting by
`V₀`. -/
theorem twiceNilssonCentroidEnergy_scale {R : Type*} [CommRing R]
    (V₀ ω C D : R) (s : NuclearSubshell) :
    twiceNilssonCentroidEnergy (V₀ * ω) (V₀ * C) (V₀ * D) s =
      V₀ * twiceNilssonCentroidEnergy ω C D s := by
  unfold twiceNilssonCentroidEnergy
  split_ifs <;> ring

/-- **Cone Invariance Under Positive Energy Units (`qou-frso` Scale Indeterminacy):**
Over any strict ordered commutative ring, rescaling `(ω, C, D)` by any energy carrier `0 < V₀`
preserves both `InMayerJensenIntruderCone` and `InZeroFPSevenMagicGapChamber`: magic-closure
ordering fixes neither the overall MeV unit `V₀` nor its `A`-dependence. -/
theorem spinOrbit_cones_scale_invariant {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] {V₀ ω C D : R} (hV : 0 < V₀) :
    (InMayerJensenIntruderCone ω C D ↔
      InMayerJensenIntruderCone (V₀ * ω) (V₀ * C) (V₀ * D)) ∧
    (InZeroFPSevenMagicGapChamber ω C D ↔
      InZeroFPSevenMagicGapChamber (V₀ * ω) (V₀ * C) (V₀ * D)) := by
  refine ⟨⟨?_, ?_⟩, ⟨?_, ?_⟩⟩
  · intro hc
    refine ⟨mul_pos hV hc.c_pos, mul_nonneg hV.le hc.d_nonneg, ?_, ?_, ?_, ?_, ?_⟩
    · have hm := mul_lt_mul_of_pos_left hc.facet_h9_lt_g9 hV; linarith
    · have hm := mul_lt_mul_of_pos_left hc.facet_f5_lt_g9 hV; linarith
    · have hm := mul_lt_mul_of_pos_left hc.facet_f5_lt_j15 hV; linarith
    · have hm := mul_lt_mul_of_pos_left hc.facet_p1_lt_j15 hV; linarith
    · have hm := mul_lt_mul_of_pos_left hc.facet_p1_lt_i11 hV; linarith
  · intro hc
    refine ⟨(pos_iff_pos_of_mul_pos hc.c_pos).mp hV, ?_, ?_, ?_, ?_, ?_, ?_⟩
    · by_contra hlt; push_neg at hlt
      have hm : V₀ * D < 0 := mul_neg_of_pos_of_neg hV hlt
      linarith [hc.d_nonneg]
    · exact lt_of_mul_lt_mul_left (by linarith [hc.facet_h9_lt_g9]) hV.le
    · exact lt_of_mul_lt_mul_left (by linarith [hc.facet_f5_lt_g9]) hV.le
    · exact lt_of_mul_lt_mul_left (by linarith [hc.facet_f5_lt_j15]) hV.le
    · exact lt_of_mul_lt_mul_left (by linarith [hc.facet_p1_lt_j15]) hV.le
    · exact lt_of_mul_lt_mul_left (by linarith [hc.facet_p1_lt_i11]) hV.le
  · intro hc
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · have hm := mul_lt_mul_of_pos_left hc.facet_1 hV; linarith
    · have hm := mul_lt_mul_of_pos_left hc.facet_2 hV; linarith
    · have hm := mul_lt_mul_of_pos_left hc.facet_3 hV; linarith
    · have hm := mul_lt_mul_of_pos_left hc.facet_4 hV; linarith
    · have hm := mul_lt_mul_of_pos_left hc.facet_5 hV; linarith
    · have hm := mul_lt_mul_of_pos_left hc.facet_6 hV; linarith
  · intro hc
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · exact lt_of_mul_lt_mul_left (by linarith [hc.facet_1]) hV.le
    · exact lt_of_mul_lt_mul_left (by linarith [hc.facet_2]) hV.le
    · exact lt_of_mul_lt_mul_left (by linarith [hc.facet_3]) hV.le
    · exact lt_of_mul_lt_mul_left (by linarith [hc.facet_4]) hV.le
    · exact lt_of_mul_lt_mul_left (by linarith [hc.facet_5]) hV.le
    · exact lt_of_mul_lt_mul_left (by linarith [hc.facet_6]) hV.le

/-- **Exact Rational Projection Window of `InZeroFPSevenMagicGapChamber` (`cum ≤ 184`):**
Every `(ω, C, D)` in the `7/7` zero-false-positive hexagonal chamber satisfies
`41 / 676 < C / ω < 4 / 53` (`≈ (0.060651, 0.075472)`) and
`1 / 53 < D / ω < 11 / 430` (`≈ (0.018868, 0.025581)`). -/
theorem inZeroFPSevenMagicGapChamber_projection_bounds
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {ω C D : K} (hc : InZeroFPSevenMagicGapChamber ω C D) :
    (41 / 676 : K) < C / ω ∧ C / ω < (4 / 53 : K) ∧
    (1 / 53 : K) < D / ω ∧ D / ω < (11 / 430 : K) := by
  obtain ⟨hω, _, _⟩ := hc.pos
  have h1 := hc.facet_1
  have h2 := hc.facet_2
  have h3 := hc.facet_3
  have h4 := hc.facet_4
  have h6 := hc.facet_6
  refine ⟨?_, ?_, ?_, ?_⟩
  · -- 47 * (14C + 6D) - 6 * (-3C + 47D) = 676 C > 41 ω
    rw [lt_div_iff₀ hω]
    linarith
  · -- 33 * (12C + 5D) - 5 * (5C + 33D) = 371 C < 28 ω, and 28 / 371 = 4 / 53
    rw [div_lt_iff₀ hω]
    linarith
  · -- 12 * (5C + 33D) - 5 * (12C + 5D) = 371 D > 7 ω, and 7 / 371 = 1 / 53
    rw [lt_div_iff₀ hω]
    linarith
  · -- 3 * (8C + 18D) + 8 * (-3C + 47D) = 430 D < 11 ω
    rw [div_lt_iff₀ hω]
    linarith

/-- **Proton-`q₀` Coupling Placement Theorem (`110997 / 100000 ≤ q ≤ 110998 / 100000`):**
Over any strict ordered field `[Field K] [LinearOrder K] [IsStrictOrderedRing K]`, for any
`q, ρ : K` with `110997 / 100000 ≤ q ≤ 110998 / 100000`, `0 ≤ ρ`, and `ρ² = kenyonRhoSq q`:
1. `43 / 39 < q < 19 / 17` (inside `FramingSpinOrbitDiracScale`'s `upto = 140` `7/7` window), and
   both bare Dirac half-coupling `(q - 1) / 2` (with `D = (q - 1) / 4`) and Turaev–Viro hinge
   half-coupling `turaevViroHinge q / 2` (with `D = turaevViroHinge q / 4`) lie strictly inside
   `InMayerJensenIntruderCone 1 C D` (all `7` major shells strictly separated across `N_osc = 0..7`).
2. Both `(q - 1) / 2 < 41 / 676` and `turaevViroHinge q / 2 < 41 / 676`, so neither bare half-coupling
   lies in the extended `cum ≤ 184` chamber `InZeroFPSevenMagicGapChamber 1 C D` for any `D`.
3. The Kenyon `q`-tetrahedral conductance ratio satisfies `12203 / 10000 < ρ < 12205 / 10000`, and
   the Kenyon-weighted coupling `C_K := ρ * ((q - 1) / 2)` at Nilsson centrifugal flatness
   `D_N := 11 / 500` lies strictly inside **both** `InMayerJensenIntruderCone 1 C_K D_N` and
   `InZeroFPSevenMagicGapChamber 1 C_K D_N`. -/
theorem protonPin_spinOrbit_couplings_placement
    {K : Type*} [Field K] [LinearOrder K] [IsStrictOrderedRing K]
    {q ρ : K}
    (hq_lo : (110997 / 100000 : K) ≤ q) (hq_hi : q ≤ (110998 / 100000 : K))
    (hρ0 : 0 ≤ ρ) (hρsq : ρ ^ 2 = kenyonRhoSq q) :
    (43 / 39 : K) < q ∧ q < (19 / 17 : K) ∧
    InMayerJensenIntruderCone (1 : K) ((q - 1) / 2) ((q - 1) / 4) ∧
    InMayerJensenIntruderCone (1 : K) (turaevViroHinge q / 2) (turaevViroHinge q / 4) ∧
    (q - 1) / 2 < (41 / 676 : K) ∧
    turaevViroHinge q / 2 < (41 / 676 : K) ∧
    (∀ D : K, ¬ InZeroFPSevenMagicGapChamber (1 : K) ((q - 1) / 2) D) ∧
    (∀ D : K, ¬ InZeroFPSevenMagicGapChamber (1 : K) (turaevViroHinge q / 2) D) ∧
    (12203 / 10000 : K) < ρ ∧ ρ < (12205 / 10000 : K) ∧
    InMayerJensenIntruderCone (1 : K) (ρ * ((q - 1) / 2)) (11 / 500) ∧
    InZeroFPSevenMagicGapChamber (1 : K) (ρ * ((q - 1) / 2)) (11 / 500) := by
  have hqpos : 0 < q := lt_of_lt_of_le (by norm_num) hq_lo
  have h3u : IsUnit (qThree q) :=
    isUnit_iff_ne_zero.mpr (by unfold qThree; rw [Ring.inverse_eq_inv']; positivity)
  have h4u : IsUnit (qFour q) :=
    isUnit_iff_ne_zero.mpr (by unfold qFour; rw [Ring.inverse_eq_inv']; positivity)
  have ⟨hsimp_rho, _, _, htv_gt', htv_lt'⟩ :=
    kenyonRho_turaevViro_q0_window_evaluation (by linarith only [hq_lo])
      (by linarith only [hq_hi])
      (isUnit_iff_ne_zero.mpr hqpos.ne') h3u h4u hρ0 hρsq
  have htv_gt : (1 / 10 : K) < turaevViroHinge q := by linarith only [htv_gt']
  have htv_lt : turaevViroHinge q < (11 / 100 : K) := by linarith only [htv_lt']
  simp only [Ring.inverse_eq_inv', inv_pow] at hsimp_rho
  let qL : K := 110997 / 100000
  let qU : K := 110998 / 100000
  have hq43 : (43 / 39 : K) < q := lt_of_lt_of_le (by norm_num) hq_lo
  have hq19 : q < (19 / 17 : K) := lt_of_le_of_lt hq_hi (by norm_num)
  have hmj_dirac : InMayerJensenIntruderCone (1 : K) ((q - 1) / 2) ((q - 1) / 4) := by
    refine ⟨by linarith only [hq_lo, hq_hi], by linarith only [hq_lo, hq_hi],
      by linarith only [hq_lo, hq_hi], by linarith only [hq_lo, hq_hi],
      by linarith only [hq_lo, hq_hi], by linarith only [hq_lo, hq_hi],
      by linarith only [hq_lo, hq_hi]⟩
  generalize htv_gen : turaevViroHinge q = η at htv_gt htv_lt ⊢
  clear htv_gen
  have hmj_tv : InMayerJensenIntruderCone (1 : K) (η / 2) (η / 4) := by
    refine ⟨by linarith only [htv_gt, htv_lt], by linarith only [htv_gt, htv_lt],
      by linarith only [htv_gt, htv_lt], by linarith only [htv_gt, htv_lt],
      by linarith only [htv_gt, htv_lt], by linarith only [htv_gt, htv_lt],
      by linarith only [htv_gt, htv_lt]⟩
  have hcd_lt : (q - 1) / 2 < (41 / 676 : K) := by linarith only [hq_hi]
  have hctv_lt : η / 2 < (41 / 676 : K) := by linarith only [htv_lt]
  have hno_dirac : ∀ D : K, ¬ InZeroFPSevenMagicGapChamber (1 : K) ((q - 1) / 2) D := by
    intro D hc
    obtain ⟨hlo, _, _, _⟩ := inZeroFPSevenMagicGapChamber_projection_bounds hc
    rw [div_one] at hlo
    exact lt_asymm hcd_lt hlo
  have hno_tv : ∀ D : K, ¬ InZeroFPSevenMagicGapChamber (1 : K) (η / 2) D := by
    intro D hc
    obtain ⟨hlo, _, _, _⟩ := inZeroFPSevenMagicGapChamber_projection_bounds hc
    rw [div_one] at hlo
    exact lt_asymm hctv_lt hlo
  -- Tight rational bounds `(12203 / 10000) < ρ < (12205 / 10000)` via `ρ² = 1 + (q² + (q²)⁻¹)⁻¹`
  have hq_pos : 0 < q := lt_of_lt_of_le (by norm_num) hq_lo
  have hq2_pos : 0 < q ^ 2 := pow_pos hq_pos 2
  have hq2_le : q ^ 2 ≤ qU ^ 2 := pow_le_pow_left₀ hq_pos.le hq_hi 2
  have hq2_ge : qL ^ 2 ≤ q ^ 2 := pow_le_pow_left₀ (by norm_num [qL]) hq_lo 2
  have hq2i_le : (q ^ 2)⁻¹ ≤ (qL ^ 2)⁻¹ := inv_anti₀ (by norm_num [qL]) hq2_ge
  have hq2i_ge : (qU ^ 2)⁻¹ ≤ (q ^ 2)⁻¹ := inv_anti₀ hq2_pos hq2_le
  have hs2_ub : q ^ 2 + (q ^ 2)⁻¹ ≤ qU ^ 2 + (qL ^ 2)⁻¹ := add_le_add hq2_le hq2i_le
  have hs2_lb : qL ^ 2 + (qU ^ 2)⁻¹ ≤ q ^ 2 + (q ^ 2)⁻¹ := add_le_add hq2_ge hq2i_ge
  have hs2_pos : 0 < q ^ 2 + (q ^ 2)⁻¹ := lt_of_lt_of_le (by norm_num [qL, qU]) hs2_lb
  have hrho2_ge : 1 + (qU ^ 2 + (qL ^ 2)⁻¹)⁻¹ ≤ ρ ^ 2 := by
    rw [hρsq, hsimp_rho]
    exact add_le_add_left (inv_anti₀ hs2_pos hs2_ub) 1
  have hrho2_le : ρ ^ 2 ≤ 1 + (qL ^ 2 + (qU ^ 2)⁻¹)⁻¹ := by
    rw [hρsq, hsimp_rho]
    exact add_le_add_left (inv_anti₀ (by norm_num [qL, qU]) hs2_lb) 1
  clear hρsq hsimp_rho
  have hρ_gt : (12203 / 10000 : K) < ρ := by
    by_contra hle
    push_neg at hle
    have hsq : ρ ^ 2 ≤ (12203 / 10000 : K) ^ 2 := pow_le_pow_left₀ hρ0 hle 2
    have hlt_num : (12203 / 10000 : K) ^ 2 < 1 + (qU ^ 2 + (qL ^ 2)⁻¹)⁻¹ := by
      norm_num [qL, qU]
    exact not_le_of_gt hlt_num (le_trans hrho2_ge hsq)
  have hρ_lt : ρ < (12205 / 10000 : K) := by
    by_contra hge
    push_neg at hge
    have hsq : (12205 / 10000 : K) ^ 2 ≤ ρ ^ 2 :=
      pow_le_pow_left₀ (by norm_num) hge 2
    have hgt_num : 1 + (qL ^ 2 + (qU ^ 2)⁻¹)⁻¹ < (12205 / 10000 : K) ^ 2 := by
      norm_num [qL, qU]
    exact not_le_of_gt hgt_num (le_trans hsq hrho2_le)
  -- Bounds on `C_K := ρ * ((q - 1) / 2)`
  have hcK_gt : (12203 / 10000 : K) * ((qL - 1) / 2) < ρ * ((q - 1) / 2) := by
    have h1 : (12203 / 10000 : K) * ((qL - 1) / 2) < ρ * ((qL - 1) / 2) :=
      mul_lt_mul_of_pos_right hρ_gt (by norm_num [qL])
    have hle_q : (qL - 1) / 2 ≤ (q - 1) / 2 :=
      div_le_div_of_nonneg_right (sub_le_sub_right hq_lo 1) (by norm_num)
    have h2 : ρ * ((qL - 1) / 2) ≤ ρ * ((q - 1) / 2) :=
      mul_le_mul_of_nonneg_left hle_q hρ0
    exact lt_of_lt_of_le h1 h2
  have hcK_lt : ρ * ((q - 1) / 2) < (12205 / 10000 : K) * ((qU - 1) / 2) := by
    have hle_q : (q - 1) / 2 ≤ (qU - 1) / 2 :=
      div_le_div_of_nonneg_right (sub_le_sub_right hq_hi 1) (by norm_num)
    have h1 : ρ * ((q - 1) / 2) ≤ ρ * ((qU - 1) / 2) :=
      mul_le_mul_of_nonneg_left hle_q hρ0
    have h2 : ρ * ((qU - 1) / 2) < (12205 / 10000 : K) * ((qU - 1) / 2) :=
      mul_lt_mul_of_pos_right hρ_lt (by norm_num [qU])
    exact lt_of_le_of_lt h1 h2
  let cL : K := (12203 / 10000) * ((qL - 1) / 2)
  let cU : K := (12205 / 10000) * ((qU - 1) / 2)
  have hcL_val : (67098 / 1000000 : K) < cL := by norm_num [cL, qL]
  have hcU_val : cU < (67116 / 1000000 : K) := by norm_num [cU, qU]
  have hcK_lo : (67098 / 1000000 : K) < ρ * ((q - 1) / 2) := lt_trans hcL_val hcK_gt
  have hcK_hi : ρ * ((q - 1) / 2) < (67116 / 1000000 : K) := lt_trans hcK_lt hcU_val
  generalize hcK_gen : ρ * ((q - 1) / 2) = cK at hcK_lo hcK_hi ⊢
  clear hcK_gen
  have hmj_K : InMayerJensenIntruderCone (1 : K) cK (11 / 500) := by
    refine ⟨by linarith only [hcK_lo, hcK_hi], by norm_num,
      by linarith only [hcK_lo, hcK_hi], by linarith only [hcK_lo, hcK_hi],
      by linarith only [hcK_lo, hcK_hi], by linarith only [hcK_lo, hcK_hi],
      by linarith only [hcK_lo, hcK_hi]⟩
  have hch_K : InZeroFPSevenMagicGapChamber (1 : K) cK (11 / 500) := by
    refine ⟨by linarith only [hcK_lo, hcK_hi], by linarith only [hcK_lo, hcK_hi],
      by linarith only [hcK_lo, hcK_hi], by linarith only [hcK_lo, hcK_hi],
      by linarith only [hcK_lo, hcK_hi], by linarith only [hcK_lo, hcK_hi]⟩
  exact ⟨hq43, hq19, hmj_dirac, hmj_tv, hcd_lt, hctv_lt, hno_dirac, hno_tv,
    hρ_gt, hρ_lt, hmj_K, hch_K⟩

/-- **Master Package (`framing_spinOrbit_belt_scale_package`, `qou-frso`):**
Bundles (i) parameter-free strand-twist cancellation in the Jones–Wenzl `2ℓ + 1` ribbon ratio,
(ii) exact equivalence between intruder occupancy `subshellDegeneracy ⟨N, ℓ, true⟩` and `#10835`'s
equatorial belt perimeter `equatorialBeltLen ℓ = 2(ℓ + 1)`, the anti-aligned partner
`equatorialBeltLen (ℓ - 1)`, their difference `2`, the Casimir difference, the values
`[8, 10, 12, 14]` at `ℓ ∈ [3, 4, 5, 6]`, and the termwise agreement of the cumulative closures
with `[2, 8, 20, 28, 50, 82, 126]` (`mayerJensen_and_equatorialBelt_closures_agree`),
(iii) positive-scale homogeneity of the centroid-subtracted splittings
(`twiceNilssonCentroidEnergy_scale`) and invariance of both cones under `0 < V₀`
(`spinOrbit_cones_scale_invariant`, `S_leak` radial energy-unit indeterminacy), and exact hexagonal
projection bounds `41 / 676 < C / ω < 4 / 53`. The placement of the bare Dirac, Turaev–Viro
hinge and Kenyon-weighted couplings at the input `q₀` is an evaluation, not part of the package
(owner card 2026-12-07: theorems stay symbolic in `q`; see
`protonPin_spinOrbit_couplings_placement`, kept only as that evaluation). -/
theorem framing_spinOrbit_belt_scale_package.{u} :
    (∀ {R : Type u} [CommRing R] (u_strand A : Rˣ) {ℓ : ℕ},
      1 ≤ ℓ →
      (u_strand * ribbonTwistJWUnit A (2 * ℓ + 1)) *
          (u_strand * ribbonTwistJWUnit A (2 * ℓ - 1))⁻¹ =
        (A ^ 4) ^ (2 * ℓ + 1)) ∧
    ((∀ N : ℕ, ∀ {ℓ : ℕ}, 1 ≤ ℓ →
        subshellDegeneracy ⟨N, ℓ, true⟩ = equatorialBeltLen ℓ ∧
        subshellDegeneracy ⟨N, ℓ, false⟩ = equatorialBeltLen (ℓ - 1) ∧
        subshellDegeneracy ⟨N, ℓ, true⟩ - subshellDegeneracy ⟨N, ℓ, false⟩ = 2 ∧
        (2 * ℓ + 1) * (2 * ℓ + 3) - (2 * ℓ - 1) * (2 * ℓ + 1) =
          2 * (equatorialBeltLen ℓ + equatorialBeltLen (ℓ - 1))) ∧
      ([3, 4, 5, 6].map fun ℓ => subshellDegeneracy ⟨ℓ, ℓ, true⟩) = [8, 10, 12, 14] ∧
      ([3, 4, 5, 6].map equatorialBeltLen) = [8, 10, 12, 14] ∧
      (List.range 7).map mayerJensenCumulative = (List.range 7).map beltMagicClosure ∧
      (List.range 7).map beltMagicClosure = [2, 8, 20, 28, 50, 82, 126]) ∧
    (∀ {R : Type u} [CommRing R] (V₀ ω C D : R) (s : NuclearSubshell),
      twiceNilssonCentroidEnergy (V₀ * ω) (V₀ * C) (V₀ * D) s =
        V₀ * twiceNilssonCentroidEnergy ω C D s) ∧
    (∀ {R : Type u} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] {V₀ ω C D : R},
      0 < V₀ →
      (InMayerJensenIntruderCone ω C D ↔
        InMayerJensenIntruderCone (V₀ * ω) (V₀ * C) (V₀ * D)) ∧
      (InZeroFPSevenMagicGapChamber ω C D ↔
        InZeroFPSevenMagicGapChamber (V₀ * ω) (V₀ * C) (V₀ * D))) ∧
    (∀ {K : Type u} [Field K] [LinearOrder K] [IsStrictOrderedRing K] {ω C D : K},
      InZeroFPSevenMagicGapChamber ω C D →
      (41 / 676 : K) < C / ω ∧ C / ω < (4 / 53 : K) ∧
      (1 / 53 : K) < D / ω ∧ D / ω < (11 / 430 : K)) := by
  refine ⟨?_, ⟨?_, mayerJensen_and_equatorialBelt_closures_agree⟩, ?_, ?_, ?_⟩
  · intro R _ u_strand A ℓ hℓ
    exact dressedRibbonTwist_spinOrbit_ratio_eq u_strand A hℓ
  · intro N ℓ hℓ
    exact intruderSubshell_eq_equatorialBelt N hℓ
  · intro R _ V₀ ω C D s
    exact twiceNilssonCentroidEnergy_scale V₀ ω C D s
  · intro R _ _ _ V₀ ω C D hV
    exact spinOrbit_cones_scale_invariant hV
  · intro K _ _ _ ω C D hc
    exact inZeroFPSevenMagicGapChamber_projection_bounds hc

end ScaleWindowAndPlacement

end QOU.Nuclear.FramingSpinOrbitBeltScaleBridge
