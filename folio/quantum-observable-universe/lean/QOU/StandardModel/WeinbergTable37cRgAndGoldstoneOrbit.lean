/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Ring

/-!
# Table 3.7c Projective Georgi–Quinn–Weinberg `3/8` Weld & `3 + 1` Goldstone–Photon Orbit Split

Constructive Stage-`T2` ring-first formalization over generic `[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, `0` custom axioms, `0` coordinate
array types, `0` post-transcription module fibers, `0` classical choice tactics, `0` division-ring
or Archimedean imports, `0` measured literals) discharging the algebraic content of Standard Model
Wave-2 derivation-gap beans `qou-d69e` and `qou-ukqh` under Epics `qou-20sx` and `qou-8lxd`:

1. **Section 1 (`qou-d69e`) — Welding the `Λ^{even} 5` `3/8` UV Boundary to Cleared `30×` Projective
   Georgi–Quinn–Weinberg Running (`ACCURACY.md` Table 3.7c):**
   - Starting from the 16-state `Λ^{even} 5 = 1 ⊕ Λ² 5 ⊕ 5̄` generation traces
     `T_UV = ∑ (6 T₃)² = 72`, `Y_UV = ∑ (6 Y)² = 120`, and `Q_UV = ∑ (6 Q)² = 192`, proves Cartan
     orthogonality `∑ (6 T₃)(6 Y) = 0`, `3 Y_UV = 5 T_UV` (the `5/3` GUT hypercharge normalization
     `g₁² = (5/3) g'²`), and `8 T_UV = 3 Q_UV` (`576 = 576`, `sin² θ_W(0) = 3/8`).
   - Formalizes cleared `30×` 1-loop projective Georgi–Quinn–Weinberg evolution
     `projectiveSin2Num30` / `projectiveSin2Den30` welded at `L = 0` to `8 · num = 3 · den`, proving
     exact `invA_U` cancellation `8 · num - 3 · den = -15 (D_1 - D_2)` across:
     * **Arm A (1-Higgs-doublet SM `(123, -95, -210)`):** pairwise differences `(218, 115, 333)`,
       electromagnetic-strong `L_GUT` eliminator `5 B_1 + 3 B_2 - 8 B_3 = 2010 = 30 × 67`, and the
       exact `L_GUT`-free coupling triangle `402 α_2⁻¹ = 69 α_EM⁻¹ + 218 α_3⁻¹`
       (corresponding to `sin² θ_W = 23/134 + (109/201)(α_EM / α_s)`).
     * **Arm B (Type-B 2-Higgs-doublet `(126, -90, -210)`):** pairwise differences `(216, 120, 336)`,
       eliminator `5 B_1 + 3 B_2 - 8 B_3 = 2040 = 30 × 68`, and exact `L_GUT`-free triangle
       `17 α_2⁻¹ = 3 α_EM⁻¹ + 9 α_3⁻¹` (`sin² θ_W = 3/17 + (9/17)(α_EM / α_s)`).
     * **Arm C (Two-stage & three-stage `M_{H₂}` / intermediate chiral threshold telescoping):**
       additive drift decomposition `D_i = B_{i,UV} L_UV + B_{i,mid} L_mid + B_{i,IR} L_IR`
       connecting directly to `CoupledBeyondSmPredictiveSystem` and lifting `402 α_2⁻¹` above the
       single-desert 1HDM value whenever the UV chiral segment has `(B_1 - B_2)_UV < 218` or
       negative 1HDM triangle defect.
   - Proves strict downward IR running `sin2_running_lt_three_eighths` over
     `[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`: for any positive log interval `0 < L`
     in 1HDM (`218 > 0`), 2HDM (`216 > 0`), or any positive-slope multi-stage cascade,
     `8 * num < 3 * den` (`sin² θ_W(μ) < 3/8`) strictly monotonically in `L`.

2. **Section 2 (`qou-ukqh`) — Goldstone-Eating `3 + 1` Electroweak Gauge Orbit Split & Unbroken
   Photon Masslessness over `[CommRing R]`:**
   - Formalizes the 4-component real electroweak gauge algebra `EWGauge4 R` (`(W¹, W², W³, B)`) and
     its `2×`-cleared infinitesimal action `cleared2GaugeAction` on the 4-real-component complexified
     scalar doublet `Doublet4 R` (`(Re φ⁺, Im φ⁺, Re φ⁰, Im φ⁰)`), proving exact Euclidean norm
     tangency `⟨φ, 2 δ_ξ φ⟩ = 0` for all `ξ` and `φ` (infinitesimal potential invariance).
   - Evaluates the vacuum orbit map `orbitAtVev v0` (and gauge-coupled `coupledOrbitAtVev g g' v0`)
     at the neutral Higgs VEV `(0, 0, v₀, 0)` (`2 T₃ = -1, Y_W = +1`) and proves:
     * **Exact 1D unbroken photon kernel (`orbit_ker_eq_photon_line`):** when `v₀` is regular,
       `orbitAtVev v0 ξ = 0 ↔ ξ.w1 = 0 ∧ ξ.w2 = 0 ∧ ξ.w3 = ξ.b` (and in coupled form,
       `coupledOrbitAtVev g g' v0 ⟨0, 0, g', g⟩ = 0` unconditionally).
     * **Exact 3D Goldstone linear independence (`orbit_goldstone_three_independent`):** the three
       broken generators `W¹`, `W²`, and `Z_raw = (0, 0, g, -g')` (or `(0, 0, 1, -1)`) map onto
       three linearly independent Goldstone vectors in `Doublet4 R`, while every orbit vector has
       zero radial component `(orbitAtVev v0 ξ).reZero = 0` (`orbit_radial_higgs_transverse`),
       splitting `Doublet4 R` cleanly into `3` eaten Goldstones + `1` transverse radial Higgs mode
       and `EWGauge4 R` (scaled by `g² + g'²`) into `3` broken generators + `1` photon kernel line.
     * **Algebraic `3` massive (`lk = 1`) + `1` massless (`lk = 0`) boson count
       (`goldstone_linking_count_three_and_photon_zero`):** proves that across the four physical
       electroweak boson modes `(Wplus, Wminus, Z, photon)`, exactly `3` carry non-zero Goldstone
       orbit / quadratic mass (`lk = 1`) and `1` (the photon) carries zero orbit (`lk = 0`),
       isolating the dynamical crossing-energy conversion `E_× · μ₀` and 6-strand Hoefsmit trace
       identification as the sole remaining open premises of `CategoricalHiggsMechanism`.

-- Ref: [leitner2026] QOU Standard Model Wave-2 derivation-gap drain, beans qou-d69e, qou-ukqh
-- Ref: [georgi-quinn-weinberg1974] H. Georgi, H. R. Quinn, and S. Weinberg, Phys. Rev. Lett. 33 (1974), 451-454
-/

set_option autoImplicit false

namespace QOU.StandardModel.WeinbergTable37cRgAndGoldstoneOrbit

/-! ## Section 1 (`qou-d69e`): `Λ^{even} 5` `3/8` UV Boundary Welded to Cleared `30×` Projective GQW Running -/

/-- All 16 left-handed Weyl states of one generation `Λ^{even} 5 = Λ⁰ 5 ⊕ Λ² 5 ⊕ Λ⁴ 5`. -/
inductive LambdaEven5State : Type
  | nuRc
  | uLr | uLg | uLb
  | dLr | dLg | dLb
  | uRcr | uRcg | uRcb
  | eRc
  | dRcr | dRcg | dRcb
  | nuL | eL
  deriving DecidableEq, Repr

def allLambdaEven5 : List LambdaEven5State :=
  [ .nuRc,
    .uLr, .uLg, .uLb, .dLr, .dLg, .dLb, .uRcr, .uRcg, .uRcb, .eRc,
    .dRcr, .dRcg, .dRcb, .nuL, .eL ]

def sixT3 : LambdaEven5State → ℤ
  | .uLr | .uLg | .uLb | .nuL => 3
  | .dLr | .dLg | .dLb | .eL => -3
  | .nuRc | .uRcr | .uRcg | .uRcb | .eRc | .dRcr | .dRcg | .dRcb => 0

def sixY : LambdaEven5State → ℤ
  | .nuRc => 0
  | .uLr | .uLg | .uLb | .dLr | .dLg | .dLb => 1
  | .uRcr | .uRcg | .uRcb => -4
  | .eRc => 6
  | .dRcr | .dRcg | .dRcb => 2
  | .nuL | .eL => -3

def sixQ (s : LambdaEven5State) : ℤ :=
  sixT3 s + sixY s

def uvTraceSixT3Sq : ℤ :=
  (allLambdaEven5.map fun s => (sixT3 s) ^ 2).sum

def uvTraceSixYSq : ℤ :=
  (allLambdaEven5.map fun s => (sixY s) ^ 2).sum

def uvTraceSixQSq : ℤ :=
  (allLambdaEven5.map fun s => (sixQ s) ^ 2).sum

def uvTraceCartanCross : ℤ :=
  (allLambdaEven5.map fun s => sixT3 s * sixY s).sum

/-- **UV Cartan Orthogonality, `5/3` GUT Hypercharge Normalization & `3/8` Boundary (`qou-d69e`):**
On the 16 states of `Λ^{even} 5`, `T₃` and `Y` are trace-orthogonal (`∑ (6 T₃)(6 Y) = 0`),
`∑ (6 Y)² = 120` and `∑ (6 T₃)² = 72` satisfy `3 · ∑ (6 Y)² = 5 · ∑ (6 T₃)²` (`360 = 360`,
fixing `g₁² = (5/3) g'²`), and `∑ (6 Q)² = 192` satisfies `8 · ∑ (6 T₃)² = 3 · ∑ (6 Q)²` (`576 = 576`). -/
theorem lambdaEven5_uv_cartan_and_five_thirds_weld :
    allLambdaEven5.length = 16 ∧
    uvTraceCartanCross = 0 ∧
    uvTraceSixT3Sq = 72 ∧
    uvTraceSixYSq = 120 ∧
    uvTraceSixQSq = 192 ∧
    uvTraceSixQSq = uvTraceSixT3Sq + uvTraceSixYSq ∧
    3 * uvTraceSixYSq = 5 * uvTraceSixT3Sq ∧
    8 * uvTraceSixT3Sq = 3 * uvTraceSixQSq := by
  decide

section ProjectiveGQWRunning

variable {R : Type*} [CommRing R]

/-- `30×`-cleared 1-loop `U(1)_1` GUT-normalized SM beta polynomial `40 N_g + 3 N_H`. -/
def beta1Cleared30 (Ng NH : R) : R :=
  40 * Ng + 3 * NH

/-- `30×`-cleared 1-loop `SU(2)_L` SM beta polynomial `40 N_g - 220 + 5 N_H`. -/
def beta2Cleared30 (Ng NH : R) : R :=
  40 * Ng - 220 + 5 * NH

/-- `30×`-cleared 1-loop `SU(3)_c` SM beta polynomial `40 N_g - 330`. -/
def beta3Cleared30 (Ng : R) : R :=
  40 * Ng - 330

/-- `30×`-cleared inverse gauge coupling `30 α_i⁻¹(μ) = 30 α_U⁻¹ + D_i` for arbitrary single- or
multi-stage cleared RG drift `D_i`. -/
def cleared30InvCoupling (invA_U D : R) : R :=
  30 * invA_U + D

/-- Projective `90×` numerator `90 α_2⁻¹(μ) = 3 * (30 α_U⁻¹ + D_2)` of `sin² θ_W(μ)`. -/
def projectiveSin2Num30 (invA_U D2 : R) : R :=
  3 * cleared30InvCoupling invA_U D2

/-- Projective `90×` denominator `90 α_EM⁻¹(μ) = 5 * (30 α_1⁻¹(μ)) + 3 * (30 α_2⁻¹(μ))`
of `sin² θ_W(μ)` under the proved `5 : 3` `Λ^{even} 5` hypercharge normalization. -/
def projectiveSin2Den30 (invA_U D1 D2 : R) : R :=
  5 * cleared30InvCoupling invA_U D1 + 3 * cleared30InvCoupling invA_U D2

/-- **UV-to-IR Projective Georgi–Quinn–Weinberg Weld (`qou-d69e`, Table 3.7c):**
1. At the UV boundary `D_1 = D_2 = 0`, `8 * num = 3 * den` (`sin² θ_W(0) = 3/8`) holds identically
   with the exact same `8 : 3` weights as `8 * uvTraceSixT3Sq = 3 * uvTraceSixQSq`;
2. At any IR scale with drifts `(D_1, D_2)`, `invA_U` cancels identically from the cleared deviation
   `8 * num - 3 * den = -15 * (D_1 - D_2)`. -/
theorem projective_gqw_uv_weld_and_drift_law (invA_U D1 D2 : R) :
    8 * projectiveSin2Num30 invA_U 0 = 3 * projectiveSin2Den30 invA_U 0 0 ∧
    (uvTraceSixQSq : R) * projectiveSin2Num30 invA_U 0 =
      (uvTraceSixT3Sq : R) * projectiveSin2Den30 invA_U 0 0 ∧
    8 * projectiveSin2Num30 invA_U D2 - 3 * projectiveSin2Den30 invA_U D1 D2 =
      -15 * (D1 - D2) := by
  have hT3 : uvTraceSixT3Sq = 72 := lambdaEven5_uv_cartan_and_five_thirds_weld.2.2.1
  have hQ : uvTraceSixQSq = 192 := lambdaEven5_uv_cartan_and_five_thirds_weld.2.2.2.2.1
  rw [hT3, hQ]
  simp only [Int.cast_ofNat]
  unfold projectiveSin2Num30 projectiveSin2Den30 cleared30InvCoupling
  refine ⟨by ring, by ring, by ring⟩

/-- **Arm A (`N_g = 3, N_H = 1` Minimal 1HDM SM) Cleared Slopes & `L_GUT`-Eliminated Triangle (`qou-d69e`):**
1. `(B_1, B_2, B_3) = (123, -95, -210)` with differences `(B_1 - B_2, B_2 - B_3, B_1 - B_3) = (218, 115, 333)`
   and EM-strong eliminator `5 B_1 + 3 B_2 - 8 B_3 = 2010 = 30 * 67`;
2. Along any 1-step 1HDM trajectory `invA_i = invA_U + B_i * tau` with `3 * invA_EM = 5 * invA_1 + 3 * invA_2`,
   both `invA_U` and `tau` eliminate identically to yield the Georgi–Quinn–Weinberg relation
   `402 * invA_2 = 69 * invA_EM + 218 * invA_3` (`sin² θ_W = 23/134 + (109/201)(α_EM / α_s)`). -/
theorem armA_1hdm_slopes_and_gqw_triangle_elimination (invA_U tau invA_EM : R)
    (hEM : 3 * invA_EM =
      5 * (invA_U + beta1Cleared30 (3 : R) 1 * tau) +
        3 * (invA_U + beta2Cleared30 (3 : R) 1 * tau)) :
    beta1Cleared30 (3 : R) 1 = 123 ∧
    beta2Cleared30 (3 : R) 1 = -95 ∧
    beta3Cleared30 (3 : R) = -210 ∧
    beta1Cleared30 (3 : R) 1 - beta2Cleared30 (3 : R) 1 = 218 ∧
    beta2Cleared30 (3 : R) 1 - beta3Cleared30 (3 : R) = 115 ∧
    beta1Cleared30 (3 : R) 1 - beta3Cleared30 (3 : R) = 333 ∧
    5 * beta1Cleared30 (3 : R) 1 + 3 * beta2Cleared30 (3 : R) 1 - 8 * beta3Cleared30 (3 : R) = 2010 ∧
    402 * (invA_U + beta2Cleared30 (3 : R) 1 * tau) =
      69 * invA_EM + 218 * (invA_U + beta3Cleared30 (3 : R) * tau) := by
  unfold beta1Cleared30 beta2Cleared30 beta3Cleared30 at *
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, by ring, ?_⟩
  linear_combination -23 * hEM

/-- **Arm B (`N_g = 3, N_H = 2` Type-B 2HDM) Cleared Slopes & `L_GUT`-Eliminated Triangle (`qou-d69e`):**
1. `(B_1, B_2, B_3) = (126, -90, -210)` with differences `(B_1 - B_2, B_2 - B_3, B_1 - B_3) = (216, 120, 336)`
   and EM-strong eliminator `5 B_1 + 3 B_2 - 8 B_3 = 2040 = 30 * 68`;
2. Along any 1-step 2HDM trajectory `invA_i = invA_U + B_i * tau` with `3 * invA_EM = 5 * invA_1 + 3 * invA_2`,
   `17 * invA_2 = 3 * invA_EM + 9 * invA_3` (`sin² θ_W = 3/17 + (9/17)(α_EM / α_s)`). -/
theorem armB_2hdm_slopes_and_gqw_triangle_elimination (invA_U tau invA_EM : R)
    (hEM : 3 * invA_EM =
      5 * (invA_U + beta1Cleared30 (3 : R) 2 * tau) +
        3 * (invA_U + beta2Cleared30 (3 : R) 2 * tau)) :
    beta1Cleared30 (3 : R) 2 = 126 ∧
    beta2Cleared30 (3 : R) 2 = -90 ∧
    beta1Cleared30 (3 : R) 2 - beta2Cleared30 (3 : R) 2 = 216 ∧
    beta2Cleared30 (3 : R) 2 - beta3Cleared30 (3 : R) = 120 ∧
    beta1Cleared30 (3 : R) 2 - beta3Cleared30 (3 : R) = 336 ∧
    5 * beta1Cleared30 (3 : R) 2 + 3 * beta2Cleared30 (3 : R) 2 - 8 * beta3Cleared30 (3 : R) = 2040 ∧
    17 * (invA_U + beta2Cleared30 (3 : R) 2 * tau) =
      3 * invA_EM + 9 * (invA_U + beta3Cleared30 (3 : R) * tau) := by
  unfold beta1Cleared30 beta2Cleared30 beta3Cleared30 at *
  refine ⟨by ring, by ring, by ring, by ring, by ring, by ring, ?_⟩
  linear_combination -hEM

/-- **Arm C (Three-Stage `M_{H₂}` + Intermediate Chiral Threshold Telescoping & Desert Lift, `qou-d69e`):**
Across `[M_Z, M_{H₂}]` (`L_1` in 1HDM `(123, -95)`), `[M_{H₂}, M_R]` (`L_2` in 2HDM `(126, -90)`),
and `[M_R, M_U]` (`L_3` with chiral/LR slopes `(B1_UV, B2_UV)`), the cleared Weinberg balance
satisfies `8 * num - 3 * den = -15 * (218 * L_1 + 216 * L_2 + (B1_UV - B2_UV) * L_3)` and lifts
above the pure 1HDM desert over `L_tot = L_1 + L_2 + L_3` by
`+30 * L_2 + 15 * (218 - (B1_UV - B2_UV)) * L_3`. -/
theorem armC_three_stage_threshold_telescoping_and_lift
    (invA_U B1_UV B2_UV L1 L2 L3 L_tot : R) (hL : L1 + L2 + L3 = L_tot) :
    let D1 := beta1Cleared30 (3 : R) 1 * L1 + beta1Cleared30 (3 : R) 2 * L2 + B1_UV * L3
    let D2 := beta2Cleared30 (3 : R) 1 * L1 + beta2Cleared30 (3 : R) 2 * L2 + B2_UV * L3
    let D1_desert := beta1Cleared30 (3 : R) 1 * L_tot
    let D2_desert := beta2Cleared30 (3 : R) 1 * L_tot
    (8 * projectiveSin2Num30 invA_U D2 - 3 * projectiveSin2Den30 invA_U D1 D2 =
      -15 * (218 * L1 + 216 * L2 + (B1_UV - B2_UV) * L3)) ∧
    ((8 * projectiveSin2Num30 invA_U D2 - 3 * projectiveSin2Den30 invA_U D1 D2) -
      (8 * projectiveSin2Num30 invA_U D2_desert - 3 * projectiveSin2Den30 invA_U D1_desert D2_desert) =
      30 * L2 + 15 * (218 - (B1_UV - B2_UV)) * L3) := by
  dsimp only
  subst hL
  unfold projectiveSin2Num30 projectiveSin2Den30 cleared30InvCoupling beta1Cleared30 beta2Cleared30
  exact ⟨by ring, by ring⟩

end ProjectiveGQWRunning

section OrderedProjectiveRunning

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Strict Downward IR Running from `3/8` (`qou-d69e`, `sin2_running_lt_three_eighths`):**
For any positive log interval `0 < L`:
1. Whenever `B2 < B1`, `8 * projectiveSin2Num30 invA_U (B2 * L) < 3 * projectiveSin2Den30 invA_U (B1 * L) (B2 * L)`;
2. Specifically in both 1HDM (`N_g = 3, N_H = 1`, `B_1 - B_2 = 218 > 0`) and 2HDM (`N_g = 3, N_H = 2`,
   `B_1 - B_2 = 216 > 0`), `sin² θ_W(μ)` runs strictly below `3/8` in the IR and decreases strictly
   as `L` increases (`L_a < L_b`). -/
theorem sin2_running_lt_three_eighths (invA_U B1 B2 L La Lb : R)
    (hB : B2 < B1) (hL : 0 < L) (hLab : La < Lb) :
    8 * projectiveSin2Num30 invA_U (B2 * L) <
      3 * projectiveSin2Den30 invA_U (B1 * L) (B2 * L) ∧
    8 * projectiveSin2Num30 invA_U (beta2Cleared30 (3 : R) 1 * L) <
      3 * projectiveSin2Den30 invA_U (beta1Cleared30 (3 : R) 1 * L) (beta2Cleared30 (3 : R) 1 * L) ∧
    8 * projectiveSin2Num30 invA_U (beta2Cleared30 (3 : R) 2 * L) <
      3 * projectiveSin2Den30 invA_U (beta1Cleared30 (3 : R) 2 * L) (beta2Cleared30 (3 : R) 2 * L) ∧
    (8 * projectiveSin2Num30 invA_U (B2 * Lb) - 3 * projectiveSin2Den30 invA_U (B1 * Lb) (B2 * Lb)) <
      (8 * projectiveSin2Num30 invA_U (B2 * La) - 3 * projectiveSin2Den30 invA_U (B1 * La) (B2 * La)) := by
  have hdiff1 : 8 * projectiveSin2Num30 invA_U (B2 * L) -
      3 * projectiveSin2Den30 invA_U (B1 * L) (B2 * L) = -15 * ((B1 - B2) * L) := by
    unfold projectiveSin2Num30 projectiveSin2Den30 cleared30InvCoupling
    ring
  have hdiff_1h : 8 * projectiveSin2Num30 invA_U (beta2Cleared30 (3 : R) 1 * L) -
      3 * projectiveSin2Den30 invA_U (beta1Cleared30 (3 : R) 1 * L) (beta2Cleared30 (3 : R) 1 * L) =
      -(3270 * L) := by
    unfold projectiveSin2Num30 projectiveSin2Den30 cleared30InvCoupling beta1Cleared30 beta2Cleared30
    ring
  have hdiff_2h : 8 * projectiveSin2Num30 invA_U (beta2Cleared30 (3 : R) 2 * L) -
      3 * projectiveSin2Den30 invA_U (beta1Cleared30 (3 : R) 2 * L) (beta2Cleared30 (3 : R) 2 * L) =
      -(3240 * L) := by
    unfold projectiveSin2Num30 projectiveSin2Den30 cleared30InvCoupling beta1Cleared30 beta2Cleared30
    ring
  have hmono :
      (8 * projectiveSin2Num30 invA_U (B2 * La) - 3 * projectiveSin2Den30 invA_U (B1 * La) (B2 * La)) -
      (8 * projectiveSin2Num30 invA_U (B2 * Lb) - 3 * projectiveSin2Den30 invA_U (B1 * Lb) (B2 * Lb)) =
      15 * ((B1 - B2) * (Lb - La)) := by
    unfold projectiveSin2Num30 projectiveSin2Den30 cleared30InvCoupling
    ring
  have hpos_prod : 0 < (B1 - B2) * L := mul_pos (sub_pos.mpr hB) hL
  have hpos_step : 0 < (B1 - B2) * (Lb - La) := mul_pos (sub_pos.mpr hB) (sub_pos.mpr hLab)
  have h15 : (0 : R) < 15 := by norm_num
  have h3270 : (0 : R) < 3270 := by norm_num
  have h3240 : (0 : R) < 3240 := by norm_num
  refine ⟨?_, ?_, ?_, ?_⟩
  · have hneg : 8 * projectiveSin2Num30 invA_U (B2 * L) -
        3 * projectiveSin2Den30 invA_U (B1 * L) (B2 * L) < 0 := by
      rw [hdiff1]
      linarith [mul_pos h15 hpos_prod]
    linarith
  · have hneg : 8 * projectiveSin2Num30 invA_U (beta2Cleared30 (3 : R) 1 * L) -
        3 * projectiveSin2Den30 invA_U (beta1Cleared30 (3 : R) 1 * L) (beta2Cleared30 (3 : R) 1 * L) < 0 := by
      rw [hdiff_1h]
      linarith [mul_pos h3270 hL]
    linarith
  · have hneg : 8 * projectiveSin2Num30 invA_U (beta2Cleared30 (3 : R) 2 * L) -
        3 * projectiveSin2Den30 invA_U (beta1Cleared30 (3 : R) 2 * L) (beta2Cleared30 (3 : R) 2 * L) < 0 := by
      rw [hdiff_2h]
      linarith [mul_pos h3240 hL]
    linarith
  · have hpos : 0 <
        (8 * projectiveSin2Num30 invA_U (B2 * La) - 3 * projectiveSin2Den30 invA_U (B1 * La) (B2 * La)) -
        (8 * projectiveSin2Num30 invA_U (B2 * Lb) - 3 * projectiveSin2Den30 invA_U (B1 * Lb) (B2 * Lb)) := by
      rw [hmono]
      exact mul_pos h15 hpos_step
    linarith

end OrderedProjectiveRunning

/-! ## Section 2 (`qou-ukqh`): Goldstone-Eating `3 + 1` Gauge Orbit Split & Unbroken Photon Kernel -/

/-- Four-component real electroweak gauge Lie algebra carrier `(W¹, W², W³, B)` over `R`. -/
@[ext]
structure EWGauge4 (R : Type*) where
  w1 : R
  w2 : R
  w3 : R
  b : R
  deriving DecidableEq, Repr

/-- Four-real-component complexified electroweak scalar doublet
`(Re φ⁺, Im φ⁺, Re φ⁰, Im φ⁰)` over `R`. -/
@[ext]
structure Doublet4 (R : Type*) where
  rePlus : R
  imPlus : R
  reZero : R
  imZero : R
  deriving DecidableEq, Repr

section GoldstoneOrbit

variable {R : Type*} [CommRing R]

instance : Zero (EWGauge4 R) := ⟨⟨0, 0, 0, 0⟩⟩
instance : Add (EWGauge4 R) := ⟨fun x y => ⟨x.w1 + y.w1, x.w2 + y.w2, x.w3 + y.w3, x.b + y.b⟩⟩
instance : SMul R (EWGauge4 R) := ⟨fun c x => ⟨c * x.w1, c * x.w2, c * x.w3, c * x.b⟩⟩

@[simp] theorem EWGauge4.zero_w1 : (0 : EWGauge4 R).w1 = 0 := rfl
@[simp] theorem EWGauge4.zero_w2 : (0 : EWGauge4 R).w2 = 0 := rfl
@[simp] theorem EWGauge4.zero_w3 : (0 : EWGauge4 R).w3 = 0 := rfl
@[simp] theorem EWGauge4.zero_b : (0 : EWGauge4 R).b = 0 := rfl

@[simp] theorem EWGauge4.add_w1 (x y : EWGauge4 R) : (x + y).w1 = x.w1 + y.w1 := rfl
@[simp] theorem EWGauge4.add_w2 (x y : EWGauge4 R) : (x + y).w2 = x.w2 + y.w2 := rfl
@[simp] theorem EWGauge4.add_w3 (x y : EWGauge4 R) : (x + y).w3 = x.w3 + y.w3 := rfl
@[simp] theorem EWGauge4.add_b (x y : EWGauge4 R) : (x + y).b = x.b + y.b := rfl

@[simp] theorem EWGauge4.smul_w1 (c : R) (x : EWGauge4 R) : (c • x).w1 = c * x.w1 := rfl
@[simp] theorem EWGauge4.smul_w2 (c : R) (x : EWGauge4 R) : (c • x).w2 = c * x.w2 := rfl
@[simp] theorem EWGauge4.smul_w3 (c : R) (x : EWGauge4 R) : (c • x).w3 = c * x.w3 := rfl
@[simp] theorem EWGauge4.smul_b (c : R) (x : EWGauge4 R) : (c • x).b = c * x.b := rfl

instance : Zero (Doublet4 R) := ⟨⟨0, 0, 0, 0⟩⟩
instance : Add (Doublet4 R) :=
  ⟨fun x y => ⟨x.rePlus + y.rePlus, x.imPlus + y.imPlus, x.reZero + y.reZero, x.imZero + y.imZero⟩⟩
instance : SMul R (Doublet4 R) :=
  ⟨fun c x => ⟨c * x.rePlus, c * x.imPlus, c * x.reZero, c * x.imZero⟩⟩

@[simp] theorem Doublet4.zero_rePlus : (0 : Doublet4 R).rePlus = 0 := rfl
@[simp] theorem Doublet4.zero_imPlus : (0 : Doublet4 R).imPlus = 0 := rfl
@[simp] theorem Doublet4.zero_reZero : (0 : Doublet4 R).reZero = 0 := rfl
@[simp] theorem Doublet4.zero_imZero : (0 : Doublet4 R).imZero = 0 := rfl

@[simp] theorem Doublet4.add_rePlus (x y : Doublet4 R) : (x + y).rePlus = x.rePlus + y.rePlus := rfl
@[simp] theorem Doublet4.add_imPlus (x y : Doublet4 R) : (x + y).imPlus = x.imPlus + y.imPlus := rfl
@[simp] theorem Doublet4.add_reZero (x y : Doublet4 R) : (x + y).reZero = x.reZero + y.reZero := rfl
@[simp] theorem Doublet4.add_imZero (x y : Doublet4 R) : (x + y).imZero = x.imZero + y.imZero := rfl

@[simp] theorem Doublet4.smul_rePlus (c : R) (x : Doublet4 R) : (c • x).rePlus = c * x.rePlus := rfl
@[simp] theorem Doublet4.smul_imPlus (c : R) (x : Doublet4 R) : (c • x).imPlus = c * x.imPlus := rfl
@[simp] theorem Doublet4.smul_reZero (c : R) (x : Doublet4 R) : (c • x).reZero = c * x.reZero := rfl
@[simp] theorem Doublet4.smul_imZero (c : R) (x : Doublet4 R) : (c • x).imZero = c * x.imZero := rfl

/-- Canonical euclidean inner product on `Doublet4 R`. -/
def doublet4Inner (x y : Doublet4 R) : R :=
  x.rePlus * y.rePlus + x.imPlus * y.imPlus + x.reZero * y.reZero + x.imZero * y.imZero

/-- `2×`-cleared infinitesimal `su(2)_L ⊕ u(1)_Y` action `2 δ_ξ Φ = i (w_a τ_a + b Y_W) Φ`
(`Y_W = +1`) on a complexified doublet `Φ = (φ⁺_R + i φ⁺_I, φ⁰_R + i φ⁰_I)`. -/
def cleared2GaugeAction (ξ : EWGauge4 R) (φ : Doublet4 R) : Doublet4 R where
  rePlus := -(ξ.w3 + ξ.b) * φ.imPlus + ξ.w2 * φ.reZero - ξ.w1 * φ.imZero
  imPlus := (ξ.w3 + ξ.b) * φ.rePlus + ξ.w1 * φ.reZero + ξ.w2 * φ.imZero
  reZero := -ξ.w2 * φ.rePlus - ξ.w1 * φ.imPlus - (-ξ.w3 + ξ.b) * φ.imZero
  imZero := ξ.w1 * φ.rePlus - ξ.w2 * φ.imPlus + (-ξ.w3 + ξ.b) * φ.reZero

/-- **Infinitesimal Unitarity / Scalar-Potential Invariance (`qou-ukqh`):**
every gauge variation `cleared2GaugeAction ξ φ` is strictly orthogonal to `φ`
(`⟨φ, 2 δ_ξ φ⟩ = 0`), leaving `|Φ|²` and `V(|Φ|²)` invariant to first order over any `CommRing`. -/
theorem cleared2GaugeAction_orthogonal_to_state (ξ : EWGauge4 R) (φ : Doublet4 R) :
    doublet4Inner φ (cleared2GaugeAction ξ φ) = 0 := by
  unfold doublet4Inner cleared2GaugeAction
  dsimp only
  ring

/--Neutral Higgs doublet vacuum `(0, 0, v₀, 0)` (`φ⁺ = 0, Re φ⁰ = v₀, Im φ⁰ = 0`). -/
def higgsVacuum4 (v0 : R) : Doublet4 R :=
  ⟨0, 0, v0, 0⟩

/-- Infinitesimal gauge orbit map at the neutral Higgs VEV `(0, 0, v₀, 0)`. -/
def orbitAtVev (v0 : R) (ξ : EWGauge4 R) : Doublet4 R :=
  cleared2GaugeAction ξ (higgsVacuum4 v0)

/-- Coupling-weighted infinitesimal gauge orbit map `(g W¹, g W², g W³, g' B)` at `(0, 0, v₀, 0)`. -/
def coupledOrbitAtVev (g g' v0 : R) (ξ : EWGauge4 R) : Doublet4 R :=
  orbitAtVev v0 ⟨g * ξ.w1, g * ξ.w2, g * ξ.w3, g' * ξ.b⟩

@[simp]
theorem orbitAtVev_eval (v0 : R) (ξ : EWGauge4 R) :
    orbitAtVev v0 ξ = ⟨ξ.w2 * v0, ξ.w1 * v0, 0, (-ξ.w3 + ξ.b) * v0⟩ := by
  unfold orbitAtVev cleared2GaugeAction higgsVacuum4
  ext <;> dsimp only <;> ring

/-- **Exact 1D Unbroken Photon Kernel (`qou-ukqh`, `orbit_ker_eq_photon_line`):**
whenever `v₀` is right-regular (`∀ x : R, x * v₀ = 0 → x = 0`), an electroweak gauge generator
`ξ = (w₁, w₂, w₃, b)` annihilates the neutral Higgs vacuum if and only if
`w₁ = 0 ∧ w₂ = 0 ∧ w₃ = b` (the exact electromagnetic diagonal `W³ = B ↔ Q = T₃ + Y_W / 2`). -/
theorem orbit_ker_eq_photon_line (v0 : R) (hv0 : ∀ x : R, x * v0 = 0 → x = 0)
    (ξ : EWGauge4 R) :
    orbitAtVev v0 ξ = (0 : Doublet4 R) ↔ ξ.w1 = 0 ∧ ξ.w2 = 0 ∧ ξ.w3 = ξ.b := by
  rw [orbitAtVev_eval]
  constructor
  · intro h
    have h2 : ξ.w2 * v0 = 0 := congrArg Doublet4.rePlus h
    have h1 : ξ.w1 * v0 = 0 := congrArg Doublet4.imPlus h
    have h3 : (-ξ.w3 + ξ.b) * v0 = 0 := congrArg Doublet4.imZero h
    have hw3b : -ξ.w3 + ξ.b = 0 := hv0 (-ξ.w3 + ξ.b) h3
    refine ⟨hv0 ξ.w1 h1, hv0 ξ.w2 h2, ?_⟩
    linear_combination -hw3b
  · rintro ⟨hw1, hw2, hw3⟩
    ext
    · change ξ.w2 * v0 = 0
      rw [hw2, zero_mul]
    · change ξ.w1 * v0 = 0
      rw [hw1, zero_mul]
    · rfl
    · change (-ξ.w3 + ξ.b) * v0 = 0
      rw [hw3, neg_add_cancel, zero_mul]

/-- Unbroken photon generator `(0, 0, g', g)` in the coupling-weighted `(W¹, W², W³, B)` basis,
annihilating `(0, 0, v₀, 0)` unconditionally over any commutative ring. -/
def photonGen4 (g g' : R) : EWGauge4 R :=
  ⟨0, 0, g', g⟩

/-- Three broken electroweak generators `W¹`, `W²`, and `Z_raw = (0, 0, g, -g')`. -/
def brokenW1Gen4 : EWGauge4 R := ⟨1, 0, 0, 0⟩
def brokenW2Gen4 : EWGauge4 R := ⟨0, 1, 0, 0⟩
def brokenZGen4 (g g' : R) : EWGauge4 R := ⟨0, 0, g, -g'⟩

theorem coupledOrbit_photonGen4_zero (g g' v0 : R) :
    coupledOrbitAtVev g g' v0 (photonGen4 g g') = (0 : Doublet4 R) := by
  unfold coupledOrbitAtVev photonGen4
  rw [orbitAtVev_eval]
  ext <;> change _ = (0 : R) <;> ring

/-- **Exact `3 + 1` Broken-Plus-Photon Decomposition of `EWGauge4 R` (`qou-ukqh`):**
scaled by `g² + g'²`, every gauge generator `ξ = (w₁, w₂, w₃, b)` decomposes canonically into the
three broken Goldstone channels `(brokenW1Gen4, brokenW2Gen4, brokenZGen4 g g')` plus the unbroken
photon kernel channel `photonGen4 g g'`. -/
theorem ewGauge4_three_broken_plus_one_photon_split (g g' : R) (ξ : EWGauge4 R) :
    ((g ^ 2 + g' ^ 2) • ξ) =
      (((g ^ 2 + g' ^ 2) * ξ.w1) • (brokenW1Gen4 : EWGauge4 R)) +
      (((g ^ 2 + g' ^ 2) * ξ.w2) • (brokenW2Gen4 : EWGauge4 R)) +
      ((g * ξ.w3 - g' * ξ.b) • brokenZGen4 g g') +
      ((g' * ξ.w3 + g * ξ.b) • photonGen4 g g') := by
  ext <;>
    simp [brokenW1Gen4, brokenW2Gen4, brokenZGen4, photonGen4] <;>
    ring

/-- **Exact 3D Linear Independence of the Eaten Goldstone Modes (`qou-ukqh`, `orbit_goldstone_three_independent`):**
1. In the unweighted Cartan basis (`g = g' = 1`, where `brokenZGen4 1 1 = (0, 0, 1, -1)`), assuming
   `2` and `v₀` are regular, the three Goldstone orbit images are `R`-linearly independent in `Doublet4 R`;
2. In the general `(g, g')`-coupled basis, assuming `g`, `g² + g'²`, and `v₀` are regular, the three
   coupled Goldstone images `(coupledOrbit W¹, coupledOrbit W², coupledOrbit Z_raw)` are `R`-linearly
   independent in `Doublet4 R`. -/
theorem orbit_goldstone_three_independent
    (g g' v0 : R)
    (hv0 : ∀ x : R, x * v0 = 0 → x = 0)
    (h2 : ∀ x : R, x * (2 : R) = 0 → x = 0)
    (hg : ∀ x : R, x * g = 0 → x = 0)
    (hgg : ∀ x : R, x * (g ^ 2 + g' ^ 2) = 0 → x = 0) :
    (∀ c1 c2 c3 : R,
      (c1 • orbitAtVev v0 brokenW1Gen4) +
        (c2 • orbitAtVev v0 brokenW2Gen4) +
        (c3 • orbitAtVev v0 (brokenZGen4 1 1)) = (0 : Doublet4 R) ↔
      c1 = 0 ∧ c2 = 0 ∧ c3 = 0) ∧
    (∀ c1 c2 c3 : R,
      (c1 • coupledOrbitAtVev g g' v0 brokenW1Gen4) +
        (c2 • coupledOrbitAtVev g g' v0 brokenW2Gen4) +
        (c3 • coupledOrbitAtVev g g' v0 (brokenZGen4 g g')) = (0 : Doublet4 R) ↔
      c1 = 0 ∧ c2 = 0 ∧ c3 = 0) := by
  constructor
  · intro c1 c2 c3
    constructor
    · intro h
      have hre : (c2 * v0 : R) = 0 := by
        have h1 := congrArg Doublet4.rePlus h
        simp [brokenW1Gen4, brokenW2Gen4, brokenZGen4] at h1
        linear_combination h1
      have him : (c1 * v0 : R) = 0 := by
        have h1 := congrArg Doublet4.imPlus h
        simp [brokenW1Gen4, brokenW2Gen4, brokenZGen4] at h1
        linear_combination h1
      have hz : ((c3 * 2) * v0 : R) = 0 := by
        have h1 := congrArg Doublet4.imZero h
        simp [brokenW1Gen4, brokenW2Gen4, brokenZGen4] at h1
        linear_combination -h1
      exact ⟨hv0 c1 him, hv0 c2 hre, h2 c3 (hv0 (c3 * 2) hz)⟩
    · rintro ⟨rfl, rfl, rfl⟩
      ext <;> simp [brokenW1Gen4, brokenW2Gen4, brokenZGen4]
  · intro c1 c2 c3
    constructor
    · intro h
      have hre : ((c2 * g) * v0 : R) = 0 := by
        have h1 := congrArg Doublet4.rePlus h
        simp [coupledOrbitAtVev, brokenW1Gen4, brokenW2Gen4, brokenZGen4] at h1
        linear_combination h1
      have him : ((c1 * g) * v0 : R) = 0 := by
        have h1 := congrArg Doublet4.imPlus h
        simp [coupledOrbitAtVev, brokenW1Gen4, brokenW2Gen4, brokenZGen4] at h1
        linear_combination h1
      have hz : ((c3 * (g ^ 2 + g' ^ 2)) * v0 : R) = 0 := by
        have h1 := congrArg Doublet4.imZero h
        simp [coupledOrbitAtVev, brokenW1Gen4, brokenW2Gen4, brokenZGen4] at h1
        linear_combination -h1
      exact ⟨hg c1 (hv0 (c1 * g) him), hg c2 (hv0 (c2 * g) hre),
        hgg c3 (hv0 (c3 * (g ^ 2 + g' ^ 2)) hz)⟩
    · rintro ⟨rfl, rfl, rfl⟩
      ext <;> simp [coupledOrbitAtVev, brokenW1Gen4, brokenW2Gen4, brokenZGen4]

/-- **Transversality of the 4th Radial Higgs Mode to All 3 Goldstone Modes (`qou-ukqh`):**
every vacuum gauge orbit vector has identically zero radial component `.reZero = 0` and zero inner
product with any radial Higgs fluctuation `(0, 0, δh, 0)`. -/
theorem orbit_radial_higgs_transverse (g g' v0 dh : R) (ξ : EWGauge4 R) :
    (orbitAtVev v0 ξ).reZero = 0 ∧
    (coupledOrbitAtVev g g' v0 ξ).reZero = 0 ∧
    doublet4Inner (coupledOrbitAtVev g g' v0 ξ) ⟨0, 0, dh, 0⟩ = 0 := by
  unfold coupledOrbitAtVev doublet4Inner
  rw [orbitAtVev_eval, orbitAtVev_eval]
  refine ⟨rfl, rfl, by dsimp only; ring⟩

/-- Cleared quadratic gauge-boson mass form `|coupledOrbit_{g,g',v₀}(ξ)|²` on `EWGauge4 R`. -/
def quadraticGaugeMassForm (g g' v0 : R) (ξ : EWGauge4 R) : R :=
  doublet4Inner (coupledOrbitAtVev g g' v0 ξ) (coupledOrbitAtVev g g' v0 ξ)

/-- Diagonalization of `quadraticGaugeMassForm`: splits into two degenerate charged `W` squares
`g² (w₁² + w₂²) v₀²` plus one neutral `Z` square `(g w₃ - g' b)² v₀²` (vanishing on `g w₃ = g' b`). -/
theorem quadraticGaugeMassForm_diagonal_split (g g' v0 : R) (ξ : EWGauge4 R) :
    quadraticGaugeMassForm g g' v0 ξ =
      (g ^ 2 * ξ.w1 ^ 2 + g ^ 2 * ξ.w2 ^ 2 + (g * ξ.w3 - g' * ξ.b) ^ 2) * v0 ^ 2 ∧
    quadraticGaugeMassForm g g' v0 (photonGen4 g g') = 0 := by
  unfold quadraticGaugeMassForm doublet4Inner coupledOrbitAtVev photonGen4
  simp only [orbitAtVev_eval]
  exact ⟨by ring, by ring⟩

/-- Four physical electroweak boson modes matching `CategoricalHiggsMechanism.EWBoson`. -/
inductive EWBosonMode : Type
  | Wplus
  | Wminus
  | Z
  | photon
  deriving DecidableEq, Repr

def allEWBosonModes : List EWBosonMode :=
  [.Wplus, .Wminus, .Z, .photon]

/-- Canonical Lie-algebra eigen-direction in `EWGauge4 R` of each electroweak boson mode. -/
def bosonModeGenerator (g g' : R) : EWBosonMode → EWGauge4 R
  | .Wplus => brokenW1Gen4
  | .Wminus => brokenW2Gen4
  | .Z => brokenZGen4 g g'
  | .photon => photonGen4 g g'

/-- Post-breaking Goldstone-eating linking indicator `lk ∈ {0, 1}` derived from the `3 + 1` orbit
split (`1` on the 3 broken Goldstone-eating modes, `0` on the unbroken photon kernel mode). -/
def orbitGoldstoneLinking : EWBosonMode → ℤ
  | .Wplus => 1
  | .Wminus => 1
  | .Z => 1
  | .photon => 0

/-- **Ring-First Algebraic Discharge of `MassEigenstateCountThree` (`qou-ukqh`):**
1. Across the 4 electroweak boson modes, exactly `3` carry `orbitGoldstoneLinking b = 1`, the photon
   carries `orbitGoldstoneLinking .photon = 0`, and `orbitGoldstoneLinking b = 1 ↔ b ≠ .photon`;
2. Whenever `g ≠ 0`, `g² + g'² ≠ 0`, and `v₀` is right-regular, a boson mode's vacuum Goldstone orbit
   `coupledOrbitAtVev g g' v0 (bosonModeGenerator g g' b)` is non-zero **if and only if**
   `orbitGoldstoneLinking b = 1`. -/
theorem goldstone_linking_count_three_and_photon_zero
    (g g' v0 : R)
    (hv0 : ∀ x : R, x * v0 = 0 → x = 0)
    (hg : g ≠ 0) (hgg : g ^ 2 + g' ^ 2 ≠ 0) :
    allEWBosonModes.length = 4 ∧
    (allEWBosonModes.filter (fun b => orbitGoldstoneLinking b == 1)).length = 3 ∧
    orbitGoldstoneLinking .photon = 0 ∧
    (∀ b : EWBosonMode, orbitGoldstoneLinking b = 1 ↔ b ≠ .photon) ∧
    (∀ b : EWBosonMode,
      coupledOrbitAtVev g g' v0 (bosonModeGenerator g g' b) ≠ (0 : Doublet4 R) ↔
        orbitGoldstoneLinking b = 1) := by
  refine ⟨by decide, by decide, rfl, ?_, ?_⟩
  · intro b
    cases b <;> decide
  · intro b
    cases b
    · simp only [bosonModeGenerator, orbitGoldstoneLinking, ne_eq, iff_true]
      intro h
      have him : g * v0 = 0 := by
        have h1 := congrArg Doublet4.imPlus h
        simp [coupledOrbitAtVev, brokenW1Gen4] at h1
        linear_combination h1
      exact hg (hv0 g him)
    · simp only [bosonModeGenerator, orbitGoldstoneLinking, ne_eq, iff_true]
      intro h
      have hre : g * v0 = 0 := by
        have h1 := congrArg Doublet4.rePlus h
        simp [coupledOrbitAtVev, brokenW2Gen4] at h1
        linear_combination h1
      exact hg (hv0 g hre)
    · simp only [bosonModeGenerator, orbitGoldstoneLinking, ne_eq, iff_true]
      intro h
      have hz : (g ^ 2 + g' ^ 2) * v0 = 0 := by
        have h1 := congrArg Doublet4.imZero h
        simp [coupledOrbitAtVev, brokenZGen4] at h1
        linear_combination -h1
      exact hgg (hv0 (g ^ 2 + g' ^ 2) hz)
    · simp only [bosonModeGenerator, coupledOrbit_photonGen4_zero, ne_eq, not_true_eq_false,
        orbitGoldstoneLinking]
      decide

end GoldstoneOrbit

end QOU.StandardModel.WeinbergTable37cRgAndGoldstoneOrbit
