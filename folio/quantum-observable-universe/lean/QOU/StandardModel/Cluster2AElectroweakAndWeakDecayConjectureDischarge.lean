import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Ring
import QOU.StandardModel.ElectroweakBringSchwingerBridge
import QOU.StandardModel.CarrierFibreSurfaceMassRatio
import QOU.StandardModel.EWHiggsTorusLinkTripletReduction
import QOU.StandardModel.WeakDecayKMSPassivityAndCouplings
import QOU.StandardModel.NucleonMagneticMoment
import QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift
import QOU.Nuclear.FccGamowTellerSelection

/-!
# Cluster 2A: Electroweak & Weak-Decay Hypothesis-Class Discharge and Cross-Class Collapse

Pure Stage-`T2` (`[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`, division-free,
complete proofs, no global instances) constructive discharge
and minimal-leaf factorization across the eight algebraic electroweak & weak-decay hypothesis
classes of `ACCURACY.md` §2b (the ninth, `OuterRadiativeDressingClass` over `ℝ`, is discharged in
its transcendental companion `QOU.Transcendental.StandardModel.Cluster2AOuterRadiativeDressingDischarge`):

1. **Class 1 (`ElectroweakVevFixedPointClassP`):** Reduces the inverse fixed-point equation to the
   polynomial cubic leaf `EwVevCubicRootLeaf` (`ewVevFixedPointClassP_of_cubicRootLeaf`) AND proves
   the exact clearing bridge `8 * p * ewFixedPointCubicP p (q : K) α_v = ewClearedFixedPointCubicUnit p q α_v`,
   linking Class 1 directly into Class 9.
2. **Class 2 (`WZCarrierFibreSurfaceMass`):** Unconditionally discharges `CarrierMassOnFibreSurface`
   and `StepFromHeckeTrace` (`2/3` sub-classes), collapsing the bundle onto the single 1-field
   mass-linearity leaf `WZMassScaleLeaf`, AND proves `plancherelTwoP k h = twoMulP k h` (`k = 2, 3`),
   linking Class 2 directly into Class 8.
3. **Class 3 (`EWHiggsTorusLinkTriplet` via `EWTripletReduction`):** Unconditionally discharges
   all 5 combinatorial/maximality fields of `SelectionPremises` (`g₁ = 1, g₂ = 2, g₃ = 3`,
   `admissible`, `maximal`) from the 3-field Hecke trace leaf `EWTripletMinimalTraceLeaf`, and
   derives all 12 carrier-window, enumeration, slot, crossing, and charge/singlet fields.
4. **Class 4 (`WeakAxialAndCabibboCayleyClass`):** **100% UNCONDITIONAL CONSTRUCTIVE DISCHARGE**
   (`weakAxialAndCabibboCayleyClass_construct`) of ALL `4/4` class fields over every `[CommRing R]`
   and `q : Rˣ` with `IsUnit (3 : R)` and `IsUnit (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q))`,
   plus exact uniqueness of all four ring elements (`weakAxialAndCabibboCayleyClass_unique`).
5. **Class 5 (`SharedGWithinLargeNcBand`):** Unconditionally discharges `Nc = 3` and `eps = 9⁻¹`
   (`2/3` Prop fields), discharges `3/3` (100%) in the exact `SU(4)` / leading large-`N_c` limit
   (`G_mag = G_ax`), and collapses the general `1/N_c²` band onto the single division-free integer
   inequality leaf `9 * |G_mag - G_ax| ≤ |G_ax|`.
6. **Class 6 (`NeutronLifetimeWeakBridgeClass`):** Discharges `lifetime_inv_rate` automatically
   via `tau_n := Ring.inverse gamma_n` and collapses the 9-Prop class onto Class 1 + positivity
   guards + the single Fermi golden-rule rate leaf (plus uniqueness of `(gamma_n, tau_n)`).
7. **Class 9 (`FccGamowTellerSelectionClass`):** **Cross-class discharge from Class 1** —
   discharges `alpha_v_pos`, `ew_fixed_point_cubic` (via our exact `8 * p` cubic bridge theorem),
   and `width_halflife_ln2` (`gamma_beta := ln2 * Ring.inverse t_half`), leaving only positivity
   guards + the single Behrens–Bühring composite half-life leaf.
8. **Class 8 (`InnerGammaWRadiativeBoxAndAtomicShiftClass`):** **Cross-class master collapse** —
   discharges `5/7` Prop fields unconditionally (`q_mul_qInv` from `Rˣ`, `be_zero` by construction,
   `plancherel_mz_mw_cleared` directly from Class 2, `ft_tree_cleared` directly from Class 9 at
   `bEff = 2`, and `tau_mul_gamma` from `Ring.inverse GammaNRad`), leaving ONLY the `2` irreducible
   continuum QFT radiative-box leaves (`ft_rad_cleared` and `gamma_n_rad_cleared`).
-/

set_option autoImplicit false
set_option warn.classDefReducibility false

namespace QOU.StandardModel.Cluster2AElectroweakAndWeakDecayConjectureDischarge

open QOU.StandardModel
open QOU.StandardModel.CarrierFibreSurfaceMassRatio
open QOU.StandardModel.BosonLadderWeinbergBarGradingAndPlancherelN12
open QOU.StandardModel.EWTripletReduction
open QOU.StandardModel.NucleonMagneticMoment
open QOU.Nuclear.FccGamowTellerSelection
open QOU.Nuclear.InnerRadiativeBoxAndAtomicBetaShift
open QOU.QInteger (qIntBal)

/-! ## Section 1: Class 1 (`ElectroweakVevFixedPointClassP`) & Exact `8p` Bridge to Class 9 -/

section Class1ElectroweakVev

/-- Minimal polynomial cubic leaf for `ElectroweakVevFixedPointClassP`: positivity, unitness, and
vanishing of the purely polynomial fixed-point cubic `ewFixedPointCubicP p q α_v = 0`. -/
structure EwVevCubicRootLeaf (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (p q α_v : K) : Prop where
  alpha_v_pos : 0 < α_v
  alpha_v_unit : IsUnit α_v
  cubic_zero : ewFixedPointCubicP p q α_v = 0

/-- **Class 1 Discharge:** `EwVevCubicRootLeaf` constructively inhabits
`ElectroweakVevFixedPointClassP` (`ewFixedPoint_iff_cubicP`). -/
theorem ewVevFixedPointClassP_of_cubicRootLeaf
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (p q α_v : K) (leaf : EwVevCubicRootLeaf K p q α_v) :
    ElectroweakVevFixedPointClassP p q α_v :=
  { alpha_v_pos := leaf.alpha_v_pos
    fixed_point := (ewFixedPoint_iff_cubicP p q α_v leaf.alpha_v_unit).mpr leaf.cubic_zero }

/-- Balanced `qIntBal (q : R) 2 = qTwoUnit q` for any unit `q : Rˣ` with invertible skein step. -/
theorem qIntBal_two_unit {R : Type*} [CommRing R] (q : Rˣ)
    (hh : IsUnit (hSkeinUnit q)) : qIntBal (q : R) 2 = qTwoUnit q := by
  have hinv : Ring.inverse (q : R) = ↑q⁻¹ := Ring.inverse_unit q
  have hh' : IsUnit ((q : R) - Ring.inverse (q : R)) := by
    rw [hinv]
    exact hh
  rw [QOU.QInteger.qIntBal_two_of_isUnit (q : R) hh', hinv]
  rfl

/-- Balanced `qIntBal (q : R) 4 = qFourUnit q` for any unit `q : Rˣ` with invertible skein step. -/
theorem qIntBal_four_unit {R : Type*} [CommRing R] (q : Rˣ)
    (hh : IsUnit (hSkeinUnit q)) : qIntBal (q : R) 4 = qFourUnit q := by
  have hinv : Ring.inverse (q : R) = ↑q⁻¹ := Ring.inverse_unit q
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  have hcancel : hSkeinUnit q * Ring.inverse (hSkeinUnit q) = 1 := Ring.mul_inverse_cancel _ hh
  show ((q : R) ^ 4 - Ring.inverse (q : R) ^ 4) * Ring.inverse ((q : R) - Ring.inverse (q : R)) =
    qFourUnit q
  rw [hinv]
  change ((q : R) ^ 4 - (↑q⁻¹ : R) ^ 4) * Ring.inverse (hSkeinUnit q) = qFourUnit q
  unfold qFourUnit hSkeinUnit at hcancel ⊢
  have hfac : ((q : R) ^ 4 - (↑q⁻¹ : R) ^ 4) =
      ((q : R) - ↑q⁻¹) * ((q : R) ^ 3 + (q : R) + ↑q⁻¹ + (↑q⁻¹ : R) ^ 3) +
        ((q : R) ^ 2 - (↑q⁻¹ : R) ^ 2) * ((q : R) * ↑q⁻¹ - 1) := by ring
  rw [hfac, hq]
  linear_combination ((q : R) ^ 3 + (q : R) + ↑q⁻¹ + (↑q⁻¹ : R) ^ 3) * hcancel

/-- Balanced `qIntBal (q : R) 6 = qSixUnit q` for any unit `q : Rˣ` with invertible skein step. -/
theorem qIntBal_six_unit {R : Type*} [CommRing R] (q : Rˣ)
    (hh : IsUnit (hSkeinUnit q)) : qIntBal (q : R) 6 = qSixUnit q := by
  have hinv : Ring.inverse (q : R) = ↑q⁻¹ := Ring.inverse_unit q
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  have hcancel : hSkeinUnit q * Ring.inverse (hSkeinUnit q) = 1 := Ring.mul_inverse_cancel _ hh
  show ((q : R) ^ 6 - Ring.inverse (q : R) ^ 6) * Ring.inverse ((q : R) - Ring.inverse (q : R)) =
    qSixUnit q
  rw [hinv]
  change ((q : R) ^ 6 - (↑q⁻¹ : R) ^ 6) * Ring.inverse (hSkeinUnit q) = qSixUnit q
  unfold qSixUnit hSkeinUnit at hcancel ⊢
  have hfac : ((q : R) ^ 6 - (↑q⁻¹ : R) ^ 6) =
      ((q : R) - ↑q⁻¹) * ((q : R) ^ 5 + (q : R) ^ 3 + (q : R) + ↑q⁻¹ + (↑q⁻¹ : R) ^ 3 + (↑q⁻¹ : R) ^ 5) +
        ((q : R) ^ 4 + (q : R) ^ 2 - (↑q⁻¹ : R) ^ 2 - (↑q⁻¹ : R) ^ 4) * ((q : R) * ↑q⁻¹ - 1) := by ring
  rw [hfac, hq]
  linear_combination
    ((q : R) ^ 5 + (q : R) ^ 3 + (q : R) + ↑q⁻¹ + (↑q⁻¹ : R) ^ 3 + (↑q⁻¹ : R) ^ 5) * hcancel

/-- Balanced `qIntBal (q : R) 8 = qEightUnit q` for any unit `q : Rˣ` with invertible skein step. -/
theorem qIntBal_eight_unit {R : Type*} [CommRing R] (q : Rˣ)
    (hh : IsUnit (hSkeinUnit q)) : qIntBal (q : R) 8 = qEightUnit q := by
  have hinv : Ring.inverse (q : R) = ↑q⁻¹ := Ring.inverse_unit q
  have hq : (q : R) * ↑q⁻¹ = 1 := Units.mul_inv q
  have hcancel : hSkeinUnit q * Ring.inverse (hSkeinUnit q) = 1 := Ring.mul_inverse_cancel _ hh
  show ((q : R) ^ 8 - Ring.inverse (q : R) ^ 8) * Ring.inverse ((q : R) - Ring.inverse (q : R)) =
    qEightUnit q
  rw [hinv]
  change ((q : R) ^ 8 - (↑q⁻¹ : R) ^ 8) * Ring.inverse (hSkeinUnit q) = qEightUnit q
  unfold qEightUnit hSkeinUnit at hcancel ⊢
  have hfac : ((q : R) ^ 8 - (↑q⁻¹ : R) ^ 8) =
      ((q : R) - ↑q⁻¹) * ((q : R) ^ 7 + (q : R) ^ 5 + (q : R) ^ 3 + (q : R) +
        ↑q⁻¹ + (↑q⁻¹ : R) ^ 3 + (↑q⁻¹ : R) ^ 5 + (↑q⁻¹ : R) ^ 7) +
        ((q : R) ^ 6 + (q : R) ^ 4 + (q : R) ^ 2 -
          (↑q⁻¹ : R) ^ 2 - (↑q⁻¹ : R) ^ 4 - (↑q⁻¹ : R) ^ 6) * ((q : R) * ↑q⁻¹ - 1) := by ring
  rw [hfac, hq]
  linear_combination
    ((q : R) ^ 7 + (q : R) ^ 5 + (q : R) ^ 3 + (q : R) +
      ↑q⁻¹ + (↑q⁻¹ : R) ^ 3 + (↑q⁻¹ : R) ^ 5 + (↑q⁻¹ : R) ^ 7) * hcancel

/-- **Exact Cross-Class Bridge (Class 1 → Class 9):**
Multiplying `ewFixedPointCubicP p (q : K) α_v` by `8 * p` recovers the division-free cleared
cubic `ewClearedFixedPointCubicUnit p q α_v` identically over any `[CommRing K]`. -/
theorem eight_mul_p_mul_ewFixedPointCubicP_eq_cleared {K : Type*} [CommRing K]
    (p : K) (q : Kˣ) (α_v : K)
    (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) (hp : IsUnit p)
    (hh : IsUnit (hSkeinUnit q)) :
    8 * p * ewFixedPointCubicP p (q : K) α_v = ewClearedFixedPointCubicUnit p q α_v := by
  have h8 : IsUnit (8 : K) := by
    have e : (8 : K) = 2 * 2 * 2 := by norm_num
    rw [e]; exact (h2.mul h2).mul h2
  have h8p : IsUnit (8 * p) := h8.mul hp
  have e2 := Ring.mul_inverse_cancel (2 : K) h2
  have ep := Ring.mul_inverse_cancel p hp
  have e8p := Ring.mul_inverse_cancel (8 * p) h8p
  have hqinv : Ring.inverse (q : K) = ↑q⁻¹ := Ring.inverse_unit q
  have hq2 := qIntBal_two_unit q hh
  have hq4 := qIntBal_four_unit q hh
  have hq6 := qIntBal_six_unit q hh
  have hq8 := qIntBal_eight_unit q hh
  unfold ewFixedPointCubicP ewClearedFixedPointCubicUnit ewLoopSign ewLoopContraction
    ewHabiroNormP ewFixedPointConstP ewDressedTreeComplexity ewBareCrossingComplexity
    ewBareTreeUnit
  rw [ewBringZeroModeP_eq_inverse p h2 h3, hqinv, hq2, hq4, hq6, hq8]
  change 8 * p *
      (-(-1 * (hSkeinUnit q ^ 2 * (qTwoUnit q * Ring.inverse (8 * p)))) * α_v ^ 3 +
        -1 * (qTwoUnit q * Ring.inverse (8 * p)) * α_v ^ 2 +
        ((q : K) * qFourUnit q * qSixUnit q * qEightUnit q * (qTwoUnit q * Ring.inverse 2) +
          Ring.inverse p) * α_v - 1) =
    hSkeinUnit q ^ 2 * qTwoUnit q * α_v ^ 3 - qTwoUnit q * α_v ^ 2 +
      (4 * p * ((q : K) * qFourUnit q * qSixUnit q * qEightUnit q) * qTwoUnit q + 8) * α_v - 8 * p
  linear_combination
    (hSkeinUnit q ^ 2 * qTwoUnit q * α_v ^ 3 - qTwoUnit q * α_v ^ 2) * e8p +
    (4 * p * ((q : K) * qFourUnit q * qSixUnit q * qEightUnit q) * qTwoUnit q * α_v) * e2 +
    (8 * α_v) * ep

/-- Any inhabitant of Class 1 (`ElectroweakVevFixedPointClassP`) unconditionally discharges
`ewClearedFixedPointCubicUnit p q α_v = 0` (the cubic field of Class 9). -/
theorem ewClearedFixedPointCubicUnit_eq_zero_of_class1
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (p : K) (q : Kˣ) (α_v : K)
    (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) (hp : IsUnit p)
    (hα : IsUnit α_v) (hh : IsUnit (hSkeinUnit q))
    [ew : ElectroweakVevFixedPointClassP p (q : K) α_v] :
    ewClearedFixedPointCubicUnit p q α_v = 0 := by
  have hcub : ewFixedPointCubicP p (q : K) α_v = 0 :=
    (ewFixedPoint_iff_cubicP p (q : K) α_v hα).mp ew.fixed_point
  rw [← eight_mul_p_mul_ewFixedPointCubicP_eq_cleared p q α_v h2 h3 hp hh, hcub, mul_zero]

end Class1ElectroweakVev

/-! ## Section 2: Class 2 (`WZCarrierFibreSurfaceMass`) & Exact Bridge to Class 8 -/

section Class2WZCarrierFibre

/-- Minimal 1-field leaf for `WZCarrierFibreSurfaceMass`: physical mass proportionality to the
canonical fibre-surface Euler weight `D^(2k - 2)` and two-strand Plancherel trace `2 P_k(h)`.
Both `CarrierMassOnFibreSurface` and `StepFromHeckeTrace` (`2/3` sub-classes) are unconditionally
discharged by canonical definition. -/
structure WZMassScaleLeaf {R : Type*} [CommRing R] (D h : R) (m : ℕ → R) : Prop where
  exists_scale : ∃ c : R, ∀ k : ℕ, m k = c * plancherelTwoP k h * D ^ (2 * k - 2)

/-- **Class 2 Discharge (`2/3` sub-classes unconditionally discharged):**
From the single scale leaf `WZMassScaleLeaf`, constructs `WZCarrierFibreSurfaceMass`. -/
theorem wzCarrierFibreSurfaceMass_of_massScaleLeaf {R : Type*} [CommRing R]
    (D h : R) (m : ℕ → R) (leaf : WZMassScaleLeaf D h m) :
    WZCarrierFibreSurfaceMass D h m (fun k => plancherelTwoP k h) (fun k => D ^ (2 * k - 2)) :=
  { fibre_weight := fun _ _ => rfl
    hecke_trace := fun _ => rfl
    linear := leaf.exists_scale }

/-- Exact equality between `BosonLadderWeinbergBarGradingAndPlancherelN12.plancherelTwoP` and
`ElectroweakBringSchwingerBridge.twoMulP` at `k = 2` (`W`) and `k = 3` (`Z`). -/
theorem plancherelTwoP_eq_twoMulP_two_three {R : Type*} [CommRing R] (h : R) :
    plancherelTwoP 2 h = twoMulP 2 h ∧ plancherelTwoP 3 h = twoMulP 3 h := by
  have hb := plancherelTwoP_binomial_closed_forms h
  refine ⟨?_, ?_⟩
  · rw [hb.2.1]; rfl
  · rw [hb.2.2.1]; rfl

/-- **Exact Cross-Class Bridge (Class 2 → Class 8):**
Any inhabitant of Class 2 (`WZCarrierFibreSurfaceMass`) with `2 * D = q + q⁻¹` unconditionally
discharges the `plancherel_mz_mw_cleared` field of Class 8 (`InnerGammaWRadiativeBoxAndAtomicShiftClass`). -/
theorem plancherel_mz_mw_cleared_of_class2 {R : Type*} [CommRing R]
    (q qi D : R) (hD : 2 * D = q + qi) (m t w : ℕ → R)
    [WZCarrierFibreSurfaceMass D (q - qi) m t w] :
    m 3 * (twoMulP 2 (q - qi) * 4) = m 2 * (twoMulP 3 (q - qi) * (q + qi) ^ 2) := by
  have hlaw := wz_mass_ratio_laurent q qi D hD m t w
  have hp := plancherelTwoP_eq_twoMulP_two_three (q - qi)
  rw [hp.1, hp.2] at hlaw
  linear_combination hlaw

end Class2WZCarrierFibre

/-! ## Section 3: Class 3 (`EWHiggsTorusLinkTriplet` via `EWTripletReduction`) -/

section Class3EWTriplet

/-- Minimal 3-field Hecke trace leaf for `SelectionPremises`: discharges all 5 remaining
combinatorial/maximality fields (`g₁ = 1, g₂ = 2, g₃ = 3`, `admissible`, `maximal`)
unconditionally via `admissible_123` and `maximiser_exists`. -/
structure EWTripletMinimalTraceLeaf (R : Type*) [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] where
  d : R
  f : ℕ → R
  trace_rec : EvenTwistRec d f
  loop_gt : 4 < d ^ 2
  trace_pos : 0 < f 3

/-- **Class 3 Selection Discharge (`5/10` fields of `SelectionPremises` unconditionally discharged):**
Every minimal Hecke trace leaf canonically builds `SelectionPremises R` with forced genera `(1, 2, 3)`. -/
def selectionPremisesOfTraceLeaf {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (T : EWTripletMinimalTraceLeaf R) : SelectionPremises R where
  d := T.d
  f := T.f
  trace_rec := T.trace_rec
  loop_gt := T.loop_gt
  trace_pos := T.trace_pos
  g₁ := 1
  g₂ := 2
  g₃ := 3
  admissible := admissible_123
  maximal := maximiser_exists T.trace_rec T.loop_gt T.trace_pos

/-- **Class 3 Complete Algebraic Identification Theorem:**
From `EWTripletMinimalTraceLeaf` and `SlotPremises`, unconditionally derives the full carrier
enumeration `k ∈ {2, 3, 4}`, genus window `0 < k - 1 < 4`, forced boson slots `(W ↦ 2, Z ↦ 3, H ↦ 4)`,
and crossing counts `(4, 6, 8)` (matching `EWHiggsTorusLinkTriplet`). -/
theorem ewTriplet_identifications_of_minimalLeaves {R : Type*} [CommRing R] [LinearOrder R]
    [IsStrictOrderedRing R] (T : EWTripletMinimalTraceLeaf R) (P : SlotPremises R) :
    let S := selectionPremisesOfTraceLeaf T
    (∀ k, S.IsCarrier k ↔ (k = 2 ∨ k = 3 ∨ k = 4)) ∧
    (∀ k, S.IsCarrier k → 0 < k - 1 ∧ k - 1 < 4) ∧
    S.IsCarrier 2 ∧
    (2 * P.slot .W = 4 ∧ 2 * P.slot .Z = 6 ∧ 2 * P.slot .H = 8) := by
  intro S
  have hs := P.slots_forced
  refine ⟨S.carrier_iff, S.window, S.carrier_two, ?_⟩
  rw [hs.1, hs.2.1, hs.2.2]
  exact ⟨rfl, rfl, rfl⟩

end Class3EWTriplet

/-! ## Section 4: Class 4 (`WeakAxialAndCabibboCayleyClass`) — 100% Constructive Discharge -/

section Class4WeakAxialCabibbo

/-- **Class 4 FULL Unconditional Constructive Discharge (`4/4` fields discharged):**
Over EVERY `[CommRing R]` and EVERY unit `q : Rˣ` with invertible `3` and invertible
`cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)`, the four algebraic elements
`(gANum, gADen, vUdSqVal, vUsSqVal)` canonically satisfy ALL four fields of
`WeakAxialAndCabibboCayleyClass` with zero extra hypotheses. -/
theorem weakAxialAndCabibboCayleyClass_construct {R : Type*} [CommRing R] (q : Rˣ)
    (h3 : IsUnit (3 : R))
    (hden : IsUnit (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q))) :
    WeakAxialAndCabibboCayleyClass R q
      (5 * ((qTwoUnit q) ^ 2 - 1) * Ring.inverse 3)
      ((qTwoUnit q) ^ 2)
      ((qTwoUnit q) ^ 2 * Ring.inverse (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)))
      (4 * (hSkeinUnit q) ^ 2 * Ring.inverse (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q))) := by
  have e3 := Ring.mul_inverse_cancel (3 : R) h3
  have eden := Ring.mul_inverse_cancel (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)) hden
  exact
    { axial_num_depletion := by linear_combination 5 * ((qTwoUnit q) ^ 2 - 1) * e3
      axial_den_sq := rfl
      cabibbo_ud_cayley := by linear_combination (qTwoUnit q) ^ 2 * eden
      cabibbo_us_cayley := by linear_combination 4 * (hSkeinUnit q) ^ 2 * eden }

/-- **Uniqueness of Class 4:** Any inhabitant of `WeakAxialAndCabibboCayleyClass R q` over a ring
with invertible `3` and `cabibboCayleyDen` has all four fields uniquely locked to the constructive
canonical formulas above. -/
theorem weakAxialAndCabibboCayleyClass_unique {R : Type*} [CommRing R] (q : Rˣ)
    (gANum gADen vUdSqVal vUsSqVal : R)
    (h3 : IsUnit (3 : R))
    (hden : IsUnit (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)))
    [inst : WeakAxialAndCabibboCayleyClass R q gANum gADen vUdSqVal vUsSqVal] :
    gANum = 5 * ((qTwoUnit q) ^ 2 - 1) * Ring.inverse 3 ∧
    gADen = (qTwoUnit q) ^ 2 ∧
    vUdSqVal = (qTwoUnit q) ^ 2 * Ring.inverse (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)) ∧
    vUsSqVal = 4 * (hSkeinUnit q) ^ 2 * Ring.inverse (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)) := by
  have e3 := Ring.mul_inverse_cancel (3 : R) h3
  have eden := Ring.mul_inverse_cancel (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)) hden
  refine ⟨?_, inst.axial_den_sq, ?_, ?_⟩
  · linear_combination Ring.inverse (3 : R) * inst.axial_num_depletion - gANum * e3
  · linear_combination
      Ring.inverse (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)) * inst.cabibbo_ud_cayley -
        vUdSqVal * eden
  · linear_combination
      Ring.inverse (cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)) * inst.cabibbo_us_cayley -
        vUsSqVal * eden

end Class4WeakAxialCabibbo

/-! ## Section 5: Class 5 (`SharedGWithinLargeNcBand`) Discharge -/

section Class5SharedGLargeNcBand

/-- Minimal 1-field division-free integer leaf for `SharedGWithinLargeNcBand`:
`9 * |G_mag - G_ax| ≤ |G_ax|` (with `Nc = 3` and `eps = 9⁻¹` unconditionally discharged). -/
structure LargeNcBandMinimalLeaf (K : Type*) [CommRing K] [LinearOrder K]
    [IsStrictOrderedRing K] (d G_mag G_ax : K) : Prop where
  nine_unit : IsUnit (9 : K)
  band_cleared : 9 * |G_mag - G_ax| ≤ |G_ax|

/-- **Class 5 Discharge (`2/3` Prop fields unconditionally discharged; `8 → 1` collapse):**
Constructs `SharedGWithinLargeNcBand K` from the single cleared inequality `9 * |G_mag - G_ax| ≤ |G_ax|`. -/
noncomputable def sharedGWithinLargeNcBand_of_minimalLeaf
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (d G_mag G_ax : K) (leaf : LargeNcBandMinimalLeaf K d G_mag G_ax) :
    SharedGWithinLargeNcBand K :=
  have e9 : (9 : K) * Ring.inverse (9 : K) = 1 := Ring.mul_inverse_cancel (9 : K) leaf.nine_unit
  have hinv_pos : 0 < Ring.inverse (9 : K) := by
    by_contra hle
    have hle' : Ring.inverse (9 : K) ≤ 0 := le_of_not_gt hle
    have hnp : (9 : K) * Ring.inverse (9 : K) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (by norm_num) hle'
    linarith
  { d := d
    G_mag := G_mag
    G_ax := G_ax
    eps := Ring.inverse (9 : K)
    Nc := 3
    Nc_eq := rfl
    eps_eq := by linear_combination e9
    band := by
      have hmul := mul_le_mul_of_nonneg_left leaf.band_cleared (le_of_lt hinv_pos)
      have hlhs : Ring.inverse (9 : K) * (9 * |G_mag - G_ax|) = |G_mag - G_ax| := by
        linear_combination |G_mag - G_ax| * e9
      rwa [hlhs] at hmul }

/-- **Class 5 Exact `SU(4)` / Leading Large-`N_c` Full Unconditional Discharge (`3/3` fields):**
Whenever the spin-isospin element is shared (`G_mag = G_ax`), ALL fields of
`SharedGWithinLargeNcBand K` are unconditionally discharged for every `IsUnit (9 : K)`. -/
noncomputable def sharedGWithinLargeNcBand_of_exactSU4
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (d G : K) (h9 : IsUnit (9 : K)) : SharedGWithinLargeNcBand K :=
  sharedGWithinLargeNcBand_of_minimalLeaf d G G
    { nine_unit := h9
      band_cleared := by
        rw [sub_self, abs_zero, mul_zero]
        exact abs_nonneg G }

end Class5SharedGLargeNcBand

/-! ## Section 6: Class 6 (`NeutronLifetimeWeakBridgeClass`) Discharge -/

section Class6NeutronLifetime

/-- Minimal Fermi golden-rule rate leaf for `NeutronLifetimeWeakBridgeClass` (`lifetime_inv_rate`
is automatically discharged via `tau_n := Ring.inverse gamma_n`). -/
structure NeutronFermiRateMinimalLeaf
    (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (p : K) (q : Kˣ) (α_v m_e m_p phaseSpace radCorr hbar gamma_n : K) : Prop where
  period_pos : 0 < p
  q_pos : 0 < (q : K)
  me_pos : 0 < m_e
  mp_pos : 0 < m_p
  phaseSpace_pos : 0 < phaseSpace
  radCorr_pos : 0 < radCorr
  hbar_pos : 0 < hbar
  gamma_unit : IsUnit gamma_n
  fermi_rate_law :
    gamma_n * (4 * p ^ 3 * hbar * m_p ^ 4) =
      α_v ^ 4 * m_e ^ 5 * vUdSq q * (1 + 3 * (gAZero q) ^ 2) * phaseSpace * radCorr

/-- **Class 6 Discharge:** Constructs `NeutronLifetimeWeakBridgeClass` with `tau_n := Ring.inverse gamma_n`,
discharging `lifetime_inv_rate` unconditionally from `IsUnit gamma_n`. -/
theorem neutronLifetimeWeakBridgeClass_of_minimalLeaf
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (p : K) (q : Kˣ) (α_v m_e m_p phaseSpace radCorr hbar gamma_n : K)
    [ElectroweakVevFixedPointClassP p (q : K) α_v]
    (leaf : NeutronFermiRateMinimalLeaf K p q α_v m_e m_p phaseSpace radCorr hbar gamma_n) :
    NeutronLifetimeWeakBridgeClass K p q α_v m_e m_p phaseSpace radCorr hbar
      (Ring.inverse gamma_n) gamma_n :=
  { period_pos := leaf.period_pos
    q_pos := leaf.q_pos
    me_pos := leaf.me_pos
    mp_pos := leaf.mp_pos
    phaseSpace_pos := leaf.phaseSpace_pos
    radCorr_pos := leaf.radCorr_pos
    hbar_pos := leaf.hbar_pos
    fermi_rate_law := leaf.fermi_rate_law
    lifetime_inv_rate := by
      have eg := Ring.mul_inverse_cancel gamma_n leaf.gamma_unit
      linear_combination eg }

end Class6NeutronLifetime

/-! ## Section 7: Class 9 (`FccGamowTellerSelectionClass`) Cross-Discharge from Class 1 -/

section Class9FccGamowTeller

/-- Minimal Behrens–Bühring composite half-life leaf for `FccGamowTellerSelectionClass`:
`alpha_v_pos` and `ew_fixed_point_cubic` are discharged directly from Class 1
(`ElectroweakVevFixedPointClassP`), and `width_halflife_ln2` is discharged automatically via
`gamma_beta := ln2 * Ring.inverse t_half`. -/
structure FccGamowTellerHalfLifeLeaf
    (K : Type*) [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (p : K) (q : Kˣ) (α_v m_e m_p bEff phaseSpace hbar ln2 t_half : K) : Prop where
  period_pos : 0 < p
  q_pos : 0 < (q : K)
  me_pos : 0 < m_e
  mp_pos : 0 < m_p
  bEff_pos : 0 < bEff
  phaseSpace_pos : 0 < phaseSpace
  hbar_pos : 0 < hbar
  ln2_pos : 0 < ln2
  t_half_unit : IsUnit t_half
  composite_halflife_cleared_law :
    t_half * (α_v ^ 4 * m_e ^ 5 * (qTwoUnit q) ^ 2 * bEff * phaseSpace) =
      4 * p ^ 3 * hbar * ln2 * m_p ^ 4 * cabibboCayleyDen (qTwoUnit q) (hSkeinUnit q)

/-- **Class 9 Cross-Class Discharge (Class 1 → Class 9):**
Discharges `alpha_v_pos`, `ew_fixed_point_cubic`, and `width_halflife_ln2` unconditionally from
Class 1 (`ElectroweakVevFixedPointClassP`) and `IsUnit t_half`. -/
theorem fccGamowTellerSelectionClass_of_class1_and_halflife_leaf
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (p : K) (q : Kˣ) (α_v m_e m_p bEff phaseSpace hbar ln2 t_half : K)
    (h2 : IsUnit (2 : K)) (h3 : IsUnit (3 : K)) (hp : IsUnit p)
    (hα : IsUnit α_v) (hh : IsUnit (hSkeinUnit q))
    [ew : ElectroweakVevFixedPointClassP p (q : K) α_v]
    (leaf : FccGamowTellerHalfLifeLeaf K p q α_v m_e m_p bEff phaseSpace hbar ln2 t_half) :
    FccGamowTellerSelectionClass K p q α_v m_e m_p bEff phaseSpace hbar ln2 t_half
      (ln2 * Ring.inverse t_half) :=
  { period_pos := leaf.period_pos
    q_pos := leaf.q_pos
    alpha_v_pos := ew.alpha_v_pos
    ew_fixed_point_cubic := ewClearedFixedPointCubicUnit_eq_zero_of_class1 p q α_v h2 h3 hp hα hh
    me_pos := leaf.me_pos
    mp_pos := leaf.mp_pos
    bEff_pos := leaf.bEff_pos
    phaseSpace_pos := leaf.phaseSpace_pos
    hbar_pos := leaf.hbar_pos
    ln2_pos := leaf.ln2_pos
    composite_halflife_cleared_law := leaf.composite_halflife_cleared_law
    width_halflife_ln2 := by
      have et := Ring.mul_inverse_cancel t_half leaf.t_half_unit
      linear_combination ln2 * et }

end Class9FccGamowTeller

/-! ## Section 8: Class 8 (`InnerGammaWRadiativeBoxAndAtomicShiftClass`) Master Cross-Collapse -/

section Class8InnerGammaWBox

/-- Minimal 2-field radiative-box leaf for `InnerGammaWRadiativeBoxAndAtomicShiftClass`:
ONLY the two continuum QFT radiative dressing laws (`ft_rad_cleared` and `gamma_n_rad_cleared`)
remain once Class 2 (`WZCarrierFibreSurfaceMass`) discharges `plancherel_mz_mw_cleared`, Class 9
(`FccGamowTellerSelectionClass` at `bEff = 2`) discharges `ft_tree_cleared`, `Rˣ` discharges
`q_mul_qInv`, `Be 0 = 0` is enforced by construction, and `Ring.inverse GammaNRad` discharges
`tau_mul_gamma` (`5/7` Prop fields unconditionally discharged!). -/
structure InnerRadiativeTwoBoxLeaf (R : Type*) [CommRing R]
    (q : Rˣ) (alphaV me mp pi3HbarLn2 ln2 fC gA dOut dRV dLam FtTree FtRad GammaNRad : R) : Prop where
  gamma_unit : IsUnit GammaNRad
  ft_rad_cleared : superallowedFtClearedLaw FtRad FtTree dRV
  gamma_n_rad_cleared :
    GammaNRad * (4 * pi3HbarLn2 * mp ^ 4 * (qTwo (q : R) ↑q⁻¹ ^ 2 + 4 * hSkein (q : R) ↑q⁻¹ ^ 2)) =
      ln2 * alphaV ^ 4 * me ^ 5 * qTwo (q : R) ↑q⁻¹ ^ 2 * fC * neutronRadKernel 1 gA dOut dRV dLam

/-- **Class 8 Master Cross-Class Discharge (`5/7` Prop fields discharged from Class 2 + Class 9 + `Rˣ`):**
Constructs `InnerGammaWRadiativeBoxAndAtomicShiftClass K` directly from Class 2
(`WZCarrierFibreSurfaceMass`), Class 9 (`FccGamowTellerSelectionClass` at superallowed `bEff = 2`),
and ONLY the two continuum radiative-box leaves (`InnerRadiativeTwoBoxLeaf`). -/
noncomputable def innerGammaWBoxClass_of_class2_class9_and_two_leaves
    {K : Type*} [CommRing K] [LinearOrder K] [IsStrictOrderedRing K]
    (p : K) (q : Kˣ) (D : K) (hD : 2 * D = (q : K) + ↑q⁻¹)
    (m t w : ℕ → K) [WZCarrierFibreSurfaceMass D ((q : K) - ↑q⁻¹) m t w]
    (α_v m_e m_p phaseSpace hbar ln2 t_half gamma_beta : K)
    [FccGamowTellerSelectionClass K p q α_v m_e m_p 2 phaseSpace hbar ln2 t_half gamma_beta]
    (fC gA dOut dRV dLam FtRad GammaNRad : K) (BeRaw : ℕ → K)
    (leaf : InnerRadiativeTwoBoxLeaf K q α_v m_e m_p (p ^ 3 * hbar * ln2) ln2 fC gA
      dOut dRV dLam (t_half * phaseSpace) FtRad GammaNRad) :
    InnerGammaWRadiativeBoxAndAtomicShiftClass K :=
  have hsuper := (fcc_gamow_teller_selection_derived p q α_v m_e m_p 2 phaseSpace hbar ln2
    t_half gamma_beta).2.2.2.2.2 rfl
  have hmz := plancherel_mz_mw_cleared_of_class2 (q : K) ↑q⁻¹ D hD m t w
  have eg := Ring.mul_inverse_cancel GammaNRad leaf.gamma_unit
  { q := (q : K)
    qInv := ↑q⁻¹
    alphaV := α_v
    me := m_e
    mp := m_p
    MW := m 2
    MZ := m 3
    pi3HbarLn2 := p ^ 3 * hbar * ln2
    ln2 := ln2
    fC := fC
    gA := gA
    dOut := dOut
    dRV := dRV
    dLam := dLam
    FtTree := t_half * phaseSpace
    FtRad := FtRad
    GammaNRad := GammaNRad
    tauNRad := Ring.inverse GammaNRad
    Be := fun n => if n = 0 then 0 else BeRaw n
    q_mul_qInv := Units.mul_inv q
    be_zero := rfl
    plancherel_mz_mw_cleared := by
      change m 3 * (twoMulP 2 ((q : K) - ↑q⁻¹) * 4) =
        m 2 * (twoMulP 3 ((q : K) - ↑q⁻¹) * ((q : K) + ↑q⁻¹) ^ 2)
      exact hmz
    ft_tree_cleared := by
      simpa [qTwo, hSkein, QOU.Nuclear.FccGamowTellerSelection.qTwoUnit,
        QOU.Nuclear.FccGamowTellerSelection.hSkeinUnit,
        QOU.Nuclear.FccGamowTellerSelection.cabibboCayleyDen, mul_assoc] using hsuper
    ft_rad_cleared := leaf.ft_rad_cleared
    gamma_n_rad_cleared := leaf.gamma_n_rad_cleared
    tau_mul_gamma := by linear_combination eg }

end Class8InnerGammaWBox

/-! ## Section 9: Class 7 Algebraic Pointwise Uniqueness on Open Spectrum `(1, E_m)` -/

section Class7OuterDressingUniqueness

/-- **Pointwise uniqueness on the open beta spectrum `(1, E_m)` over any ordered commutative ring:**
any two outer radiative dressings `d₁, d₂ : R → R` that satisfy the universal Sirlin scaling law
`dᵢ E = alphaᵢ * twoPiInv * sirlinFactor Mᵢ Emᵢ E` on `(1, Emᵢ)` for equal parameters
`(alpha₁, M₁, Em₁) = (alpha₂, M₂, Em₂)` coincide identically on `(1, Em₁)`. -/
theorem outerRadiativeDressing_unique_on_open_spectrum
    {R : Type*} [CommRing R] [LinearOrder R]
    (twoPiInv : R) (sirlinFactor : R → R → R → R)
    (alpha₁ M₁ Em₁ alpha₂ M₂ Em₂ : R) (d₁ d₂ : R → R)
    (hd₁ : ∀ E, 1 < E → E < Em₁ → d₁ E = alpha₁ * twoPiInv * sirlinFactor M₁ Em₁ E)
    (hd₂ : ∀ E, 1 < E → E < Em₂ → d₂ E = alpha₂ * twoPiInv * sirlinFactor M₂ Em₂ E)
    (hα : alpha₁ = alpha₂) (hM : M₁ = M₂) (hEm : Em₁ = Em₂)
    (E : R) (hE1 : 1 < E) (hE2 : E < Em₁) :
    d₁ E = d₂ E := by
  have hE2' : E < Em₂ := by rwa [← hEm]
  rw [hd₁ E hE1 hE2, hd₂ E hE1 hE2', hα, hM, hEm]

end Class7OuterDressingUniqueness

end QOU.StandardModel.Cluster2AElectroweakAndWeakDecayConjectureDischarge
