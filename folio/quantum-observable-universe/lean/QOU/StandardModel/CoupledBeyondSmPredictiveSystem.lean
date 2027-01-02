/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under CC BY 4.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.Core.OperatorAndMultipoleCompleteness

set_option autoImplicit false

/-!
# Coupled QOU Beyond-SM Multi-Threshold RG & Typed Neutral-Atomic Comparison-Boundary Predictive System (`w8a6`)

Purely algebraic, division-free, radical-free, array-free Stage-`T2` (`[CommRing R]` and
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`, `0` `sorry`, `0` custom axioms,
`0` `ℝ`/`ℂ`/`ℚ` imports, `0` `Float`, `0` `Matrix`, `0` `ModuleCat`, `0` `[Field]` binders,
`0` `field_simp`, `0` `classical`) formalization of the coupled beyond-Standard-Model and
neutral-atomic comparison-boundary operators:

1. **§1. Coupled 3-Stage Gauge + Bottom–Tau Yukawa + Dimension-5 Weinberg Running Algebra
   (`M_Z → M_{H₂} → M_{4C} → M_R → Λ_{EWB}`):**
   - Formalizes the `30×`-cleared one-loop gauge beta jump across the Type-B second reflection
     Higgs-doublet decoupling threshold `M_{H₂}` (`N_H : 1 → 2` at `N_g = 3`:
     `(123, -95, -210) → (126, -90, -210)`, shifting `B_1 - B_2` from `218` to `216`), exact
     three-stage projective Georgi–Quinn–Weinberg telescoping across `L_1 + L_2 + L_3 = L_tot`
     (and four-stage sub-threshold splitting across `M_{4C}`), and strict monotonicity of cleared
     `sin² θ_W(M_Z)` in the decoupling log-height `L_1 = ln(M_{H₂} / M_Z)`.
   - Couples the `M_{H₂}` gauge jump simultaneously to the `20×`-cleared bottom-to-tau top-Yukawa
     anomalous-dimension flip (`c_top : -3/2 → +1/2`, jump `+40 y_t²`, cleared two-stage exponent
     `3 I_IR - I_UV = 4 I_IR - I_tot`) and the one-loop dimension-5 Weinberg Majorana neutrino
     operator `(L_L H)²` shift between 1HDM (`-3 g_2² + 4 λ_H + 6 y_t² + 6 y_b² - y_τ²`) and
     Type-II 2HDM (`-3 g_2² + 6 y_t² + y_τ²` on `(L_L H_u)²` without 1HDM self-quartic `4 λ_H`
     double-counting or `H_d` bottom trace `6 y_b²`), proving exact `15×`-cleared `SU(2)_L`
     (`-3 g_2²`) elimination in both regimes and exact two-stage additive telescoping.

2. **§2. Typed `BareNuclearEnergy → NeutralAtomicEnergy` Comparison-Boundary Operator for Both
   `Q_{β⁻}` and `Q_α` & Division-Free Thomas–Fermi–Scott Superadditivity:**
   - Importing `QOU.Core.OperatorAndMultipoleCompleteness`, defines `bareNuclearQAlpha` and
     `neutralAtomicQAlpha` on the nominal energy carriers `BareNuclearEnergy R` and
     `NeutralAtomicEnergy R`, proving `alpha_atomic_qalpha_decomposition` for `2 ≤ Z`:
     attaching `Z`, `Z - 2`, and `2` electrons via `toNeutralAtom` cancels all `Z` electron rest
     masses `((Z - 2) m_e + 2 m_e = Z m_e)` identically and shifts `Q_α` by
     `B_e(Z - 2) + B_e(2) - B_e(Z)`.
   - Proves the opposite-sign comparison-boundary dichotomy over `[IsStrictOrderedRing R]`:
     strictly increasing, strictly superadditive atomic binding (`B_e(Z) < B_e(Z + 1)` and
     `B_e(Z - 2) + B_e(2) < B_e(Z)`) simultaneously lifts neutral-atom `Q_{β⁻}` above bare-nuclear
     `Q_{β⁻}` and lowers neutral-atom `Q_α` below bare-nuclear `Q_α`.
   - Proves integer-power polynomial convexity (`(Z - 2)² + 2² < Z²` and `(Z - 2)³ + 2³ < Z³`
     for `2 < Z`) together with exact cube-root-cleared superadditivity
     `B_e(Z - 2) + B_e(2) < B_e(Z)` and strict step positivity `B_e(Z) < B_e(Z + 1)` for the full
     Hartree–Thomas–Fermi–Scott–Dirac–Schwinger functional
     `E_h (2 c_num r⁷ - c_den r⁶ + 2 c_ds r⁵)` over `[IsStrictOrderedRing R]`.

-- Ref: [leitner2026] thm:coupled-qou-beyond-sm-predictive-system — Wave-8 Coupled Predictive Closure (w8a6)
-- Ref: [georgi-quinn-weinberg1974] H. Georgi, H. R. Quinn, and S. Weinberg, Phys. Rev. Lett. 33 (1974), 451-454
-- Ref: [pendleton-ross1981] B. Pendleton and G. G. Ross, Phys. Lett. B 98 (1981), 291-294
-- Ref: [chetyrkin-kniehl-steinhauser1997] K. G. Chetyrkin, B. A. Kniehl, and M. Steinhauser, Phys. Rev. Lett. 79 (1997), 2184-2187
-- Ref: [babu-leung-pantaleone1993] K. S. Babu, C. N. Leung, and J. Pantaleone, Phys. Lett. B 319 (1993), 191-195
-- Ref: [antusch-drees-kersten-lindner-ratz2001] S. Antusch, M. Drees, J. Kersten, M. Lindner, and M. Ratz, Phys. Lett. B 519 (2001), 238-242
-- Ref: [thomas1927-tf] L. H. Thomas, Proc. Cambridge Philos. Soc. 23 (1927), 542-548
-- Ref: [froman1957] P. O. Froman, Mat. Fys. Skr. Dan. Vid. Selsk. 1, no. 3 (1957), 1-76
-/

namespace QOU.StandardModel.CoupledBeyondSmPredictiveSystem

open QOU.Core.OperatorAndMultipoleCompleteness

/-! ## §1. Coupled 3-Stage Gauge + Bottom–Tau Yukawa + Dimension-5 Weinberg Running Algebra -/

section CoupledThreeStageBeyondSmAlgebra

/-- `30×`-cleared 1-loop `U(1)_Y` SM beta polynomial `30 * ((4/3) N_g + (1/10) N_H) = 40 N_g + 3 N_H`. -/
def smBeta1Cleared30 {R : Type*} [CommRing R] (Ng NH : R) : R :=
  40 * Ng + 3 * NH

/-- `30×`-cleared 1-loop `SU(2)_L` SM beta polynomial `30 * (-22/3 + (4/3) N_g + (1/6) N_H) = 40 N_g - 220 + 5 N_H`. -/
def smBeta2Cleared30 {R : Type*} [CommRing R] (Ng NH : R) : R :=
  40 * Ng - 220 + 5 * NH

/-- `30×`-cleared 1-loop `SU(3)_c` SM beta polynomial `30 * (-11 + (4/3) N_g) = 40 N_g - 330`. -/
def smBeta3Cleared30 {R : Type*} [CommRing R] (Ng : R) : R :=
  40 * Ng - 330

/-- Three-stage one-loop evolved inverse gauge coupling across `[M_R, Λ_EWB]` (`L3`),
`[M_{H₂}, M_R]` (`L2`), and `[M_Z, M_{H₂}]` (`L1`). -/
def threeStageInvCoupling {R : Type*} [CommRing R]
    (inv_aU b_3 L3 b_2 L2 b_1 L1 : R) : R :=
  inv_aU + b_3 * L3 + b_2 * L2 + b_1 * L1

/-- Projective `sin² θ_W(M_Z)` numerator `3 * α_2⁻¹(M_Z)` under three-stage running. -/
def threeStageWeinbergNum {R : Type*} [CommRing R]
    (inv_aU b2_3 L3 b2_2 L2 b2_1 L1 : R) : R :=
  3 * threeStageInvCoupling inv_aU b2_3 L3 b2_2 L2 b2_1 L1

/-- Projective `sin² θ_W(M_Z)` denominator `5 * α_1⁻¹(M_Z) + 3 * α_2⁻¹(M_Z) = 3 * α_EM⁻¹(M_Z)`
under three-stage running. -/
def threeStageWeinbergDen {R : Type*} [CommRing R]
    (inv_aU b1_3 b2_3 L3 b1_2 b2_2 L2 b1_1 b2_1 L1 : R) : R :=
  5 * threeStageInvCoupling inv_aU b1_3 L3 b1_2 L2 b1_1 L1 +
    3 * threeStageInvCoupling inv_aU b2_3 L3 b2_2 L2 b2_1 L1

/-- **`30×`-Cleared Gauge Slope Shift Across Heavy-Doublet Decoupling `M_{H₂}` (`N_H : 1 → 2`):**
At `N_g = 3`, decoupling `H₂` shifts `(B_1, B_2, B_3)` from `(123, -95, -210)` (`B_1 - B_2 = 218`)
to `(126, -90, -210)` (`B_1 - B_2 = 216`), with generation-independent jumps
`(ΔB_1, ΔB_2, Δ(B_1 - B_2), 5 ΔB_1 + 3 ΔB_2) = (3, 5, -2, 30)`. -/
theorem h2_decoupling_cleared30_gauge_slope_shift {R : Type*} [CommRing R] (Ng : R) :
    (smBeta1Cleared30 (3 : R) 1 = 123 ∧
      smBeta2Cleared30 (3 : R) 1 = -95 ∧
      smBeta3Cleared30 (3 : R) = -210 ∧
      smBeta1Cleared30 (3 : R) 1 - smBeta2Cleared30 (3 : R) 1 = 218) ∧
    (smBeta1Cleared30 (3 : R) 2 = 126 ∧
      smBeta2Cleared30 (3 : R) 2 = -90 ∧
      smBeta1Cleared30 (3 : R) 2 - smBeta2Cleared30 (3 : R) 2 = 216) ∧
    (smBeta1Cleared30 Ng 2 - smBeta1Cleared30 Ng 1 = 3 ∧
      smBeta2Cleared30 Ng 2 - smBeta2Cleared30 Ng 1 = 5 ∧
      (smBeta1Cleared30 Ng 2 - smBeta2Cleared30 Ng 2) -
        (smBeta1Cleared30 Ng 1 - smBeta2Cleared30 Ng 1) = -2 ∧
      5 * (smBeta1Cleared30 Ng 2 - smBeta1Cleared30 Ng 1) +
        3 * (smBeta2Cleared30 Ng 2 - smBeta2Cleared30 Ng 1) = 30) := by
  unfold smBeta1Cleared30 smBeta2Cleared30 smBeta3Cleared30
  refine ⟨⟨by ring, by ring, by ring, by ring⟩, ⟨by ring, by ring, by ring⟩,
    ⟨by ring, by ring, by ring, by ring⟩⟩

/-- **Three-Stage Projective Georgi–Quinn–Weinberg Identity & Sub-Threshold Telescoping (`[CommRing R]`):**
1. `inv_aU` cancels identically in `8 * num - 3 * den`, reducing to the three-stage additive sum
   `-15 * ((b1_3 - b2_3) * L3 + (b1_2 - b2_2) * L2 + (b1_1 - b2_1) * L1)`;
2. Splitting the intermediate 2HDM interval `L2 = L2_above_4C + L2_below_4C` at the Pati–Salam
   color-lepton threshold `M_{4C}` telescopes without remainder;
3. Holding `L1 + L2 = L_IR` fixed, inserting a 1HDM segment `[M_Z, M_{H₂}]` of length `L1` below
   the 2HDM segment `[M_{H₂}, M_R]` of length `L2` shifts `8 * num - 3 * den` relative to a pure
   2HDM run (`L1 = 0, L2 = L_IR`) by `-30 * L1` (`-15 * (218 - 216) * L1`). -/
theorem three_stage_gqw_telescoping_and_h2_shift {R : Type*} [CommRing R]
    (inv_aU Ng b1_3 b2_3 L3 L2a L2b L2 L1 L_IR : R)
    (hL2 : L2 = L2a + L2b) (hIR : L1 + L2 = L_IR) :
    (8 * threeStageWeinbergNum inv_aU b2_3 L3 (smBeta2Cleared30 Ng 2) L2 (smBeta2Cleared30 Ng 1) L1 -
      3 * threeStageWeinbergDen inv_aU b1_3 b2_3 L3
        (smBeta1Cleared30 Ng 2) (smBeta2Cleared30 Ng 2) L2
        (smBeta1Cleared30 Ng 1) (smBeta2Cleared30 Ng 1) L1 =
      -15 * ((b1_3 - b2_3) * L3 +
        (smBeta1Cleared30 Ng 2 - smBeta2Cleared30 Ng 2) * L2 +
        (smBeta1Cleared30 Ng 1 - smBeta2Cleared30 Ng 1) * L1)) ∧
    (threeStageInvCoupling inv_aU b1_3 L3 (smBeta1Cleared30 Ng 2) L2a (smBeta1Cleared30 Ng 1) L1 +
        smBeta1Cleared30 Ng 2 * L2b =
      threeStageInvCoupling inv_aU b1_3 L3 (smBeta1Cleared30 Ng 2) L2 (smBeta1Cleared30 Ng 1) L1) ∧
    ((8 * threeStageWeinbergNum inv_aU b2_3 L3 (smBeta2Cleared30 Ng 2) L2 (smBeta2Cleared30 Ng 1) L1 -
        3 * threeStageWeinbergDen inv_aU b1_3 b2_3 L3
          (smBeta1Cleared30 Ng 2) (smBeta2Cleared30 Ng 2) L2
          (smBeta1Cleared30 Ng 1) (smBeta2Cleared30 Ng 1) L1) -
      (8 * threeStageWeinbergNum inv_aU b2_3 L3 (smBeta2Cleared30 Ng 2) L_IR (smBeta2Cleared30 Ng 1) 0 -
        3 * threeStageWeinbergDen inv_aU b1_3 b2_3 L3
          (smBeta1Cleared30 Ng 2) (smBeta2Cleared30 Ng 2) L_IR
          (smBeta1Cleared30 Ng 1) (smBeta2Cleared30 Ng 1) 0) =
      -30 * L1) := by
  refine ⟨?_, ?_, ?_⟩
  · unfold threeStageWeinbergNum threeStageWeinbergDen threeStageInvCoupling
    ring
  · subst hL2
    unfold threeStageInvCoupling
    ring
  · subst hIR
    unfold threeStageWeinbergNum threeStageWeinbergDen threeStageInvCoupling
      smBeta1Cleared30 smBeta2Cleared30
    ring

/-- **Strict Monotonicity of Three-Stage Projective `sin² θ_W(M_Z)` in `L_{H₂}` (`[IsStrictOrderedRing R]`):**
For any two splits `L1_a + L2_a = L_IR` and `L1_b + L2_b = L_IR` with `L1_a < L1_b` (lifting the
heavy-doublet decoupling threshold `M_{H₂}` to a higher Sweedler rung), the cleared Weinberg balance
`8 * num - 3 * den` decreases strictly by `30 * (L1_b - L1_a) > 0`. -/
theorem three_stage_weinberg_strict_monotonicity_in_LH2
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (inv_aU Ng b1_3 b2_3 L3 L1_a L2_a L1_b L2_b L_IR : R)
    (ha : L1_a + L2_a = L_IR) (hb : L1_b + L2_b = L_IR) (hlt : L1_a < L1_b) :
    (8 * threeStageWeinbergNum inv_aU b2_3 L3 (smBeta2Cleared30 Ng 2) L2_a (smBeta2Cleared30 Ng 1) L1_a -
      3 * threeStageWeinbergDen inv_aU b1_3 b2_3 L3
        (smBeta1Cleared30 Ng 2) (smBeta2Cleared30 Ng 2) L2_a
        (smBeta1Cleared30 Ng 1) (smBeta2Cleared30 Ng 1) L1_a) -
    (8 * threeStageWeinbergNum inv_aU b2_3 L3 (smBeta2Cleared30 Ng 2) L2_b (smBeta2Cleared30 Ng 1) L1_b -
      3 * threeStageWeinbergDen inv_aU b1_3 b2_3 L3
        (smBeta1Cleared30 Ng 2) (smBeta2Cleared30 Ng 2) L2_b
        (smBeta1Cleared30 Ng 1) (smBeta2Cleared30 Ng 1) L1_b) =
      30 * (L1_b - L1_a) ∧
    (8 * threeStageWeinbergNum inv_aU b2_3 L3 (smBeta2Cleared30 Ng 2) L2_b (smBeta2Cleared30 Ng 1) L1_b -
      3 * threeStageWeinbergDen inv_aU b1_3 b2_3 L3
        (smBeta1Cleared30 Ng 2) (smBeta2Cleared30 Ng 2) L2_b
        (smBeta1Cleared30 Ng 1) (smBeta2Cleared30 Ng 1) L1_b) <
    (8 * threeStageWeinbergNum inv_aU b2_3 L3 (smBeta2Cleared30 Ng 2) L2_a (smBeta2Cleared30 Ng 1) L1_a -
      3 * threeStageWeinbergDen inv_aU b1_3 b2_3 L3
        (smBeta1Cleared30 Ng 2) (smBeta2Cleared30 Ng 2) L2_a
        (smBeta1Cleared30 Ng 1) (smBeta2Cleared30 Ng 1) L1_a) := by
  have hdiff :
      (8 * threeStageWeinbergNum inv_aU b2_3 L3 (smBeta2Cleared30 Ng 2) L2_a (smBeta2Cleared30 Ng 1) L1_a -
        3 * threeStageWeinbergDen inv_aU b1_3 b2_3 L3
          (smBeta1Cleared30 Ng 2) (smBeta2Cleared30 Ng 2) L2_a
          (smBeta1Cleared30 Ng 1) (smBeta2Cleared30 Ng 1) L1_a) -
      (8 * threeStageWeinbergNum inv_aU b2_3 L3 (smBeta2Cleared30 Ng 2) L2_b (smBeta2Cleared30 Ng 1) L1_b -
        3 * threeStageWeinbergDen inv_aU b1_3 b2_3 L3
          (smBeta1Cleared30 Ng 2) (smBeta2Cleared30 Ng 2) L2_b
          (smBeta1Cleared30 Ng 1) (smBeta2Cleared30 Ng 1) L1_b) =
        30 * (L1_b - L1_a) := by
    unfold threeStageWeinbergNum threeStageWeinbergDen threeStageInvCoupling
      smBeta1Cleared30 smBeta2Cleared30
    linear_combination 3240 * hb - 3240 * ha
  exact ⟨hdiff, by linarith⟩

/-- Cleared-by-`20` bottom-minus-tau 1-loop anomalous dimension in 1HDM (`c_top = -3/2`). -/
def cleared20BottomTauDiff1HDM {R : Type*} [CommRing R]
    (ytSq ybSq ytauSq g3Sq g1Sq : R) : R :=
  10 * (-3 * ytSq + 3 * (ybSq - ytauSq) - 16 * g3Sq + 4 * g1Sq)

/-- Cleared-by-`20` bottom-minus-tau 1-loop anomalous dimension in Type-II 2HDM (`c_top = +1/2`). -/
def cleared20BottomTauDiff2HDM {R : Type*} [CommRing R]
    (ytSq ybSq ytauSq g3Sq g1Sq : R) : R :=
  10 * (ytSq + 3 * (ybSq - ytauSq) - 16 * g3Sq + 4 * g1Sq)

/-- Cleared-by-`20` 1-loop top-Yukawa anomalous dimension `20 γ_t = 90 y_t² - 160 g_3² - 45 g_2² - 17 g_1²`
(shared across 1HDM and Type-II 2HDM since `t_R` couples exclusively to `H_u`). -/
def cleared20TopGamma {R : Type*} [CommRing R]
    (g1Sq g2Sq g3Sq ytSq : R) : R :=
  90 * ytSq - 160 * g3Sq - 45 * g2Sq - 17 * g1Sq

/-- Third-generation `(3, 3)` Majorana dimension-5 Weinberg-operator 1-loop anomalous dimension
in the 1HDM EFT below `M_{H₂}` (`ℒ ⊃ -λ_H (H† H)²`, `λ_AKLR = 4 λ_H`). -/
def weinbergDim5Gamma3_1HDM {R : Type*} [CommRing R]
    (g2Sq lamH ytSq ybSq ytauSq : R) : R :=
  -3 * g2Sq + 4 * lamH + 6 * ytSq + 6 * ybSq - ytauSq

/-- Third-generation `(3, 3)` Majorana dimension-5 Weinberg-operator 1-loop anomalous dimension
`(L_L H_u)²` in the Type-II 2HDM EFT above `M_{H₂}` (`H_u` trace `6 y_t²`, zero `H_d` bottom trace
`6 y_b²`, zero 1HDM self-quartic `4 λ_H` double-counting, and lepton wave-function `+y_τ²`). -/
def weinbergDim5Gamma3_2HDM {R : Type*} [CommRing R]
    (g2Sq ytSq ytauSq : R) : R :=
  -3 * g2Sq + 6 * ytSq + ytauSq

/-- Cleared-by-`4` 1-loop tau-Yukawa anomalous dimension in 1HDM (`4 γ_{y_τ}^{(1HDM)}`). -/
def cleared4TauGamma1HDM {R : Type*} [CommRing R]
    (g1Sq g2Sq ytSq ybSq ytauSq : R) : R :=
  12 * ytSq + 12 * ybSq + 10 * ytauSq - 9 * g2Sq - 9 * g1Sq

/-- Cleared-by-`4` 1-loop tau-Yukawa anomalous dimension in Type-II 2HDM (`4 γ_{y_τ}^{(2HDM)}`,
where `H_d` carries zero top-quark loop). -/
def cleared4TauGamma2HDM {R : Type*} [CommRing R]
    (g1Sq g2Sq ybSq ytauSq : R) : R :=
  12 * ybSq + 10 * ytauSq - 9 * g2Sq - 9 * g1Sq

/-- **Coupled Bottom–Tau Yukawa & Dimension-5 Weinberg-Operator Threshold Algebra (`[CommRing R]`):**
1. Across `M_{H₂}`, `20 Δβ_{b/τ}` jumps by `+40 y_t²` (`c_top : -3/2 → +1/2`), and for
   `iIR + iUV = iTot`, the cleared downward exponent satisfies `3 iIR - iUV = 4 iIR - iTot`;
2. Across `M_{H₂}`, `γ_{κ,3}` shifts by `4 λ_H + 6 y_b² - 2 y_τ²`;
3. Multiplying by `15` eliminates **both** `y_t²` and the `SU(2)_L` gauge term `-3 g_2²` identically
   against `20 γ_t` in **both** 1HDM and Type-II 2HDM regimes;
4. Two-stage integrated Weinberg exponent telescopes additively across `L_1 + L_2 = L_IR`, while
   two-way `2(4 γ_{y_τ}) - 4 γ_{κ,3}` cancels `y_t²` and `y_b²` in 1HDM and isolates `-24 y_t²` in
   Type-II 2HDM (`y_τ` on `H_d` vs `κ` on `H_u`). -/
theorem coupled_yukawa_and_weinberg_dim5_threshold_algebra {R : Type*} [CommRing R]
    (g1Sq g2Sq g3Sq lamH ytSq ybSq ytauSq iIR iUV iTot g_IR g_UV L1 L2 : R)
    (hi : iIR + iUV = iTot) :
    (cleared20BottomTauDiff2HDM ytSq ybSq ytauSq g3Sq g1Sq -
        cleared20BottomTauDiff1HDM ytSq ybSq ytauSq g3Sq g1Sq = 40 * ytSq ∧
      3 * iIR - iUV = 4 * iIR - iTot) ∧
    (weinbergDim5Gamma3_1HDM g2Sq lamH ytSq ybSq ytauSq -
        weinbergDim5Gamma3_2HDM g2Sq ytSq ytauSq =
      4 * lamH + 6 * ybSq - 2 * ytauSq) ∧
    (15 * weinbergDim5Gamma3_1HDM g2Sq lamH ytSq ybSq ytauSq =
        cleared20TopGamma g1Sq g2Sq g3Sq ytSq +
          160 * g3Sq + 17 * g1Sq + 60 * lamH + 90 * ybSq - 15 * ytauSq ∧
      15 * weinbergDim5Gamma3_2HDM g2Sq ytSq ytauSq =
        cleared20TopGamma g1Sq g2Sq g3Sq ytSq +
          160 * g3Sq + 17 * g1Sq + 15 * ytauSq) ∧
    (2 * cleared4TauGamma1HDM g1Sq g2Sq ytSq ybSq ytauSq -
        4 * weinbergDim5Gamma3_1HDM g2Sq lamH ytSq ybSq ytauSq =
      24 * ytauSq - 16 * lamH - 6 * g2Sq - 18 * g1Sq ∧
      2 * cleared4TauGamma2HDM g1Sq g2Sq ybSq ytauSq -
        4 * weinbergDim5Gamma3_2HDM g2Sq ytSq ytauSq =
      -24 * ytSq + 24 * ybSq + 16 * ytauSq - 6 * g2Sq - 18 * g1Sq ∧
      (g_IR * L1 + g_UV * L2) - g_UV * (L1 + L2) = (g_IR - g_UV) * L1) := by
  unfold cleared20BottomTauDiff2HDM cleared20BottomTauDiff1HDM cleared20TopGamma
    weinbergDim5Gamma3_1HDM weinbergDim5Gamma3_2HDM cleared4TauGamma1HDM cleared4TauGamma2HDM
  refine ⟨⟨by ring, by linear_combination -hi⟩, by ring, ⟨by ring, by ring⟩,
    ⟨by ring, by ring, by ring⟩⟩

end CoupledThreeStageBeyondSmAlgebra

/-! ## §2. Typed `BareNuclearEnergy → NeutralAtomicEnergy` Comparison-Boundary Operator (`Q_{β⁻}` & `Q_α`) -/

section TypedNeutralAtomicComparisonBoundary

/-- Bare nuclear `α`-decay release energy
`Q_α^{nuc} = E_{nuc}(A, Z) - E_{nuc}(A - 4, Z - 2) - E_{nuc}(4, 2)`. -/
def bareNuclearQAlpha {R : Type*} [CommRing R]
    (E_parent E_daughter E_he4 : BareNuclearEnergy R) : R :=
  E_parent.val - E_daughter.val - E_he4.val

/-- Neutral-atom mass-table `α`-decay release energy
`Q_α^{atom} = M_{atom}(A, Z) - M_{atom}(A - 4, Z - 2) - M_{atom}(4, 2)`. -/
def neutralAtomicQAlpha {R : Type*} [CommRing R]
    (M_parent M_daughter M_he4 : NeutralAtomicEnergy R) : R :=
  M_parent.val - M_daughter.val - M_he4.val

/-- **Typed Bare-vs-Neutral `Q_α` Comparison-Boundary Decomposition (`[CommRing R]`):**
For every parent atomic number `2 ≤ Z`, mapping bare nuclear parent `(A, Z)`, daughter
`(A - 4, Z - 2)`, and `⁴He` `(4, 2)` energies into `NeutralAtomicEnergy R` via `toNeutralAtom`
cancels all `Z` electron rest masses `((Z - 2) m_e + 2 m_e = Z m_e)` identically and shifts `Q_α`
by the atomic electron-shell rearrangement `B_e(Z - 2) + B_e(2) - B_e(Z)`. -/
theorem alpha_atomic_qalpha_decomposition {R : Type*} [CommRing R]
    (E_parent E_daughter E_he4 : BareNuclearEnergy R) (Z : ℕ) (hZ : 2 ≤ Z)
    (m_e B_elec_Z B_elec_Zm2 B_elec_2 : R) :
    neutralAtomicQAlpha
        (toNeutralAtom E_parent Z m_e B_elec_Z)
        (toNeutralAtom E_daughter (Z - 2) m_e B_elec_Zm2)
        (toNeutralAtom E_he4 2 m_e B_elec_2) =
      bareNuclearQAlpha E_parent E_daughter E_he4 + (B_elec_Zm2 + B_elec_2 - B_elec_Z) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_le hZ
  have hk : 2 + k - 2 = k := by omega
  unfold neutralAtomicQAlpha toNeutralAtom bareNuclearQAlpha
  rw [hk]
  push_cast
  ring

/-- **Strict Lowering of Neutral-Atom `Q_α` Under Superadditive Atomic Binding (`[IsStrictOrderedRing R]`):**
Whenever `B_e(Z - 2) + B_e(2) < B_e(Z)` (`2 ≤ Z`), neutral-atom `Q_α^{atom}` lies strictly below
bare-nuclear `Q_α^{nuc}`. -/
theorem alpha_atomic_qalpha_lt_bare
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E_parent E_daughter E_he4 : BareNuclearEnergy R) (Z : ℕ) (hZ : 2 ≤ Z)
    (m_e B_elec_Z B_elec_Zm2 B_elec_2 : R)
    (hSuper : B_elec_Zm2 + B_elec_2 < B_elec_Z) :
    neutralAtomicQAlpha
        (toNeutralAtom E_parent Z m_e B_elec_Z)
        (toNeutralAtom E_daughter (Z - 2) m_e B_elec_Zm2)
        (toNeutralAtom E_he4 2 m_e B_elec_2) <
      bareNuclearQAlpha E_parent E_daughter E_he4 := by
  rw [alpha_atomic_qalpha_decomposition E_parent E_daughter E_he4 Z hZ m_e B_elec_Z B_elec_Zm2 B_elec_2]
  linarith

/-- **Opposite-Sign Neutral-Atomic Comparison-Boundary Dichotomy (`Q_{β⁻}` Upward vs `Q_α` Downward):**
For any strictly increasing (`B_e(Z) < B_e(Z + 1)`) and superadditive (`B_e(Z - 2) + B_e(2) < B_e(Z)`)
atomic electron binding functional at `2 ≤ Z`, `toNeutralAtom` strictly **increases** predicted
neutral-atom `Q_{β⁻}` while strictly **decreasing** predicted neutral-atom `Q_α`. -/
theorem opposite_sign_atomic_boundary_dichotomy
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E_parent E_beta_dau E_alpha_dau E_he4 : BareNuclearEnergy R) (Z : ℕ) (hZ : 2 ≤ Z)
    (m_e B_elec_Z B_elec_Z1 B_elec_Zm2 B_elec_2 : R)
    (hInc : B_elec_Z < B_elec_Z1)
    (hSuper : B_elec_Zm2 + B_elec_2 < B_elec_Z) :
    bareNuclearQBeta E_parent E_beta_dau m_e <
      neutralAtomicQBeta (toNeutralAtom E_parent Z m_e B_elec_Z)
        (toNeutralAtom E_beta_dau (Z + 1) m_e B_elec_Z1) ∧
    neutralAtomicQAlpha
        (toNeutralAtom E_parent Z m_e B_elec_Z)
        (toNeutralAtom E_alpha_dau (Z - 2) m_e B_elec_Zm2)
        (toNeutralAtom E_he4 2 m_e B_elec_2) <
      bareNuclearQAlpha E_parent E_alpha_dau E_he4 :=
  ⟨isobaric_atomic_qbeta_gt_bare E_parent E_beta_dau Z m_e B_elec_Z B_elec_Z1 hInc,
    alpha_atomic_qalpha_lt_bare E_parent E_alpha_dau E_he4 Z hZ m_e B_elec_Z B_elec_Zm2 B_elec_2 hSuper⟩

/-- **Integer-Power Polynomial Convexity / Superadditivity Bounds (`[IsStrictOrderedRing R]`):**
For any `z : R` with `2 < z` (`Z ≥ 3`) and positive leading weight `0 < c`:
1. `z² - ((z - 2)² + 2²) = 4 (z - 2) > 0`, so `(z - 2)² + 2² < z²`;
2. `z³ - ((z - 2)³ + 2³) = 6 z (z - 2) > 0`, so `c * (z - 2)³ + c * 2³ < c * z³`. -/
theorem polynomial_atomic_binding_superadditivity
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (c z : R) (hc : 0 < c) (hz : 2 < z) :
    z ^ 2 - ((z - 2) ^ 2 + 2 ^ 2) = 4 * (z - 2) ∧
    (z - 2) ^ 2 + 2 ^ 2 < z ^ 2 ∧
    z ^ 3 - ((z - 2) ^ 3 + 2 ^ 3) = 6 * z * (z - 2) ∧
    c * (z - 2) ^ 3 + c * 2 ^ 3 < c * z ^ 3 := by
  have hz_pos : 0 < z := by linarith
  have hzm2 : 0 < z - 2 := sub_pos.mpr hz
  have hsq : z ^ 2 - ((z - 2) ^ 2 + 2 ^ 2) = 4 * (z - 2) := by ring
  have hcu : z ^ 3 - ((z - 2) ^ 3 + 2 ^ 3) = 6 * z * (z - 2) := by ring
  have hcu_pos : 0 < 6 * z * (z - 2) := mul_pos (mul_pos (by norm_num) hz_pos) hzm2
  have hcdiff : c * z ^ 3 - (c * (z - 2) ^ 3 + c * 2 ^ 3) = c * (6 * z * (z - 2)) := by
    linear_combination c * hcu
  have hc_pos : 0 < c * (6 * z * (z - 2)) := mul_pos hc hcu_pos
  exact ⟨hsq, by linarith, hcu, by linarith⟩

/-- Cleared Hartree–Thomas–Fermi–Scott–Dirac–Schwinger neutral-atom electron binding energy at
cube-root witness `r` (`r³ = Z`):
`2 c_den · B_e^{TFSD}(Z) = E_h · (2 c_num · r⁷ - c_den · r⁶ + 2 c_ds · r⁵)`,
encoding `B_e(Z) = E_h ( (c_num / c_den) Z^{7/3} - (1/2) Z² + (c_ds / c_den) Z^{5/3} )`
with zero division (recovering 2-term Thomas–Fermi–Scott at `c_ds = 0`). -/
def tfsdAtomicCleared {R : Type*} [CommRing R] (E_h c_num c_den c_ds r : R) : R :=
  E_h * (2 * c_num * r ^ 7 - c_den * r ^ 6 + 2 * c_ds * r ^ 5)

/-- **Exact Division-Free Cube-Root Superadditivity Identity for `B_e^{TFSD}` (`[CommRing R]`):**
Whenever `r_par³ = r_dau³ + r_he³` (`Z = (Z - 2) + 2`), the `Z^{7/3}` (`r⁷`) and `Z^{5/3}` (`r⁵`)
terms dominate the subadditive `-½ Z²` (`-c_den r⁶`) Scott core term via the exact polynomial
decomposition:
`B_e(r_par) - B_e(r_dau) - B_e(r_he) = E_h * [ 2 c_num (r_dau⁶ (r_par - r_dau) + r_he⁶ (r_par - r_he))
  + 2 (2 r_par c_num - c_den) r_dau³ r_he³
  + 2 c_ds ((r_par² - r_dau²) r_dau³ + (r_par² - r_he²) r_he³) ]`. -/
theorem tfsd_cube_sum_superadditivity_identity {R : Type*} [CommRing R]
    (E_h c_num c_den c_ds r_par r_dau r_he : R)
    (h_cube : r_par ^ 3 = r_dau ^ 3 + r_he ^ 3) :
    tfsdAtomicCleared E_h c_num c_den c_ds r_par -
      tfsdAtomicCleared E_h c_num c_den c_ds r_dau -
      tfsdAtomicCleared E_h c_num c_den c_ds r_he =
    E_h * (2 * c_num * (r_dau ^ 6 * (r_par - r_dau) + r_he ^ 6 * (r_par - r_he)) +
      2 * (2 * r_par * c_num - c_den) * r_dau ^ 3 * r_he ^ 3 +
      2 * c_ds * ((r_par ^ 2 - r_dau ^ 2) * r_dau ^ 3 + (r_par ^ 2 - r_he ^ 2) * r_he ^ 3)) := by
  unfold tfsdAtomicCleared
  linear_combination
    E_h * (2 * c_num * r_par * (r_par ^ 3 + r_dau ^ 3 + r_he ^ 3) -
      c_den * (r_par ^ 3 + r_dau ^ 3 + r_he ^ 3) +
      2 * c_ds * r_par ^ 2) * h_cube

/-- Strict cube-root ordering from `r_par³ = r_dau³ + r_he³` with positive cube-root witnesses. -/
theorem cube_sum_strict_lt_bounds
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    {r_par r_dau r_he : R}
    (hdau : 0 < r_dau) (hhe : 0 < r_he) (hpar : 0 < r_par)
    (h_cube : r_par ^ 3 = r_dau ^ 3 + r_he ^ 3) :
    r_dau < r_par ∧ r_he < r_par := by
  have hdau_lt : r_dau < r_par := by
    by_contra hge
    push_neg at hge
    have hdiff_nn : 0 ≤ r_dau - r_par := sub_nonneg.mpr hge
    have hquad_pos : 0 < r_dau ^ 2 + r_dau * r_par + r_par ^ 2 := by positivity
    have hcube_ge : r_par ^ 3 ≤ r_dau ^ 3 := by
      have hfac : r_dau ^ 3 - r_par ^ 3 = (r_dau - r_par) * (r_dau ^ 2 + r_dau * r_par + r_par ^ 2) := by
        ring
      have hnn : 0 ≤ r_dau ^ 3 - r_par ^ 3 := by
        rw [hfac]
        exact mul_nonneg hdiff_nn (le_of_lt hquad_pos)
      linarith
    have hhe3_pos : 0 < r_he ^ 3 := by positivity
    linarith
  have hhe_lt : r_he < r_par := by
    by_contra hge
    push_neg at hge
    have hdiff_nn : 0 ≤ r_he - r_par := sub_nonneg.mpr hge
    have hquad_pos : 0 < r_he ^ 2 + r_he * r_par + r_par ^ 2 := by positivity
    have hcube_ge : r_par ^ 3 ≤ r_he ^ 3 := by
      have hfac : r_he ^ 3 - r_par ^ 3 = (r_he - r_par) * (r_he ^ 2 + r_he * r_par + r_par ^ 2) := by
        ring
      have hnn : 0 ≤ r_he ^ 3 - r_par ^ 3 := by
        rw [hfac]
        exact mul_nonneg hdiff_nn (le_of_lt hquad_pos)
      linarith
    have hdau3_pos : 0 < r_dau ^ 3 := by positivity
    linarith
  exact ⟨hdau_lt, hhe_lt⟩

/-- **Strict Hartree–Thomas–Fermi–Scott–Dirac–Schwinger Superadditivity & Neutral-Atom `Q_α` Lowering
(`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]`):**
Whenever `0 < E_h`, `0 < c_num`, `c_den ≤ 2 * r_par * c_num` (in particular whenever `1 ≤ r_par` and
`c_den ≤ 2 * c_num`, i.e. `c_TF ≥ 1/2`), `0 ≤ c_ds`, `0 < r_dau`, `0 < r_he`, `0 < r_par`, and
`r_par³ = r_dau³ + r_he³`, we have:
1. `B_e^{TFSD}(Z - 2) + B_e^{TFSD}(2) < B_e^{TFSD}(Z)`;
2. Consequently, for `2 ≤ Z`, `neutralAtomicQAlpha < bareNuclearQAlpha`. -/
theorem tfsd_superadditive_and_lowers_neutral_qalpha
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E_parent E_daughter E_he4 : BareNuclearEnergy R) (Z : ℕ) (hZ : 2 ≤ Z)
    (m_e E_h c_num c_den c_ds r_par r_dau r_he : R)
    (hEh : 0 < E_h) (hcnum : 0 < c_num) (hctf : c_den ≤ 2 * r_par * c_num) (hcds : 0 ≤ c_ds)
    (hdau : 0 < r_dau) (hhe : 0 < r_he) (hpar : 0 < r_par)
    (h_cube : r_par ^ 3 = r_dau ^ 3 + r_he ^ 3) :
    tfsdAtomicCleared E_h c_num c_den c_ds r_dau +
      tfsdAtomicCleared E_h c_num c_den c_ds r_he <
      tfsdAtomicCleared E_h c_num c_den c_ds r_par ∧
    neutralAtomicQAlpha
      (toNeutralAtom E_parent Z m_e (tfsdAtomicCleared E_h c_num c_den c_ds r_par))
      (toNeutralAtom E_daughter (Z - 2) m_e (tfsdAtomicCleared E_h c_num c_den c_ds r_dau))
      (toNeutralAtom E_he4 2 m_e (tfsdAtomicCleared E_h c_num c_den c_ds r_he)) <
      bareNuclearQAlpha E_parent E_daughter E_he4 := by
  obtain ⟨hdau_lt, hhe_lt⟩ := cube_sum_strict_lt_bounds hdau hhe hpar h_cube
  have hid := tfsd_cube_sum_superadditivity_identity E_h c_num c_den c_ds r_par r_dau r_he h_cube
  have hsub_dau : 0 < r_par - r_dau := sub_pos.mpr hdau_lt
  have hsub_he : 0 < r_par - r_he := sub_pos.mpr hhe_lt
  have hdau6 : 0 < r_dau ^ 6 := by positivity
  have hhe6 : 0 < r_he ^ 6 := by positivity
  have hdau3 : 0 < r_dau ^ 3 := by positivity
  have hhe3 : 0 < r_he ^ 3 := by positivity
  have hterm1 : 0 < 2 * c_num * (r_dau ^ 6 * (r_par - r_dau) + r_he ^ 6 * (r_par - r_he)) := by
    have hsum_pos : 0 < r_dau ^ 6 * (r_par - r_dau) + r_he ^ 6 * (r_par - r_he) :=
      add_pos (mul_pos hdau6 hsub_dau) (mul_pos hhe6 hsub_he)
    have h2c : 0 < 2 * c_num := by linarith
    exact mul_pos h2c hsum_pos
  have hterm2 : 0 ≤ 2 * (2 * r_par * c_num - c_den) * r_dau ^ 3 * r_he ^ 3 := by
    have hcoef_nn : 0 ≤ 2 * (2 * r_par * c_num - c_den) := by linarith
    exact mul_nonneg (mul_nonneg hcoef_nn (le_of_lt hdau3)) (le_of_lt hhe3)
  have hsq_dau : 0 < r_par ^ 2 - r_dau ^ 2 := by
    have hf : r_par ^ 2 - r_dau ^ 2 = (r_par - r_dau) * (r_par + r_dau) := by ring
    rw [hf]
    exact mul_pos hsub_dau (add_pos hpar hdau)
  have hsq_he : 0 < r_par ^ 2 - r_he ^ 2 := by
    have hf : r_par ^ 2 - r_he ^ 2 = (r_par - r_he) * (r_par + r_he) := by ring
    rw [hf]
    exact mul_pos hsub_he (add_pos hpar hhe)
  have hterm3 : 0 ≤ 2 * c_ds * ((r_par ^ 2 - r_dau ^ 2) * r_dau ^ 3 + (r_par ^ 2 - r_he ^ 2) * r_he ^ 3) := by
    have h2cds : 0 ≤ 2 * c_ds := by linarith
    have hsum_sq : 0 < (r_par ^ 2 - r_dau ^ 2) * r_dau ^ 3 + (r_par ^ 2 - r_he ^ 2) * r_he ^ 3 :=
      add_pos (mul_pos hsq_dau hdau3) (mul_pos hsq_he hhe3)
    exact mul_nonneg h2cds (le_of_lt hsum_sq)
  have hinner_pos :
      0 < 2 * c_num * (r_dau ^ 6 * (r_par - r_dau) + r_he ^ 6 * (r_par - r_he)) +
        2 * (2 * r_par * c_num - c_den) * r_dau ^ 3 * r_he ^ 3 +
        2 * c_ds * ((r_par ^ 2 - r_dau ^ 2) * r_dau ^ 3 + (r_par ^ 2 - r_he ^ 2) * r_he ^ 3) := by
    linarith
  have hdiff_pos :
      0 < tfsdAtomicCleared E_h c_num c_den c_ds r_par -
        tfsdAtomicCleared E_h c_num c_den c_ds r_dau -
        tfsdAtomicCleared E_h c_num c_den c_ds r_he := by
    rw [hid]
    exact mul_pos hEh hinner_pos
  have hsuper :
      tfsdAtomicCleared E_h c_num c_den c_ds r_dau +
        tfsdAtomicCleared E_h c_num c_den c_ds r_he <
        tfsdAtomicCleared E_h c_num c_den c_ds r_par := by
    linarith
  exact ⟨hsuper,
    alpha_atomic_qalpha_lt_bare E_parent E_daughter E_he4 Z hZ m_e
      (tfsdAtomicCleared E_h c_num c_den c_ds r_par)
      (tfsdAtomicCleared E_h c_num c_den c_ds r_dau)
      (tfsdAtomicCleared E_h c_num c_den c_ds r_he) hsuper⟩

/-- **Strict Step Growth of `B_e^{TFSD}` & Neutral-Atom `Q_{β⁻}` Lifting (`[IsStrictOrderedRing R]`):**
Whenever `0 < E_h`, `0 < c_den`, `c_den ≤ 2 * c_num`, `0 ≤ c_ds`, `1 ≤ r0`, and `r0 < r1`
(such as `r0³ = Z ≥ 1` and `r1³ = Z + 1`), `B_e^{TFSD}(r0) < B_e^{TFSD}(r1)` and
`bareNuclearQBeta < neutralAtomicQBeta`. -/
theorem tfsd_strictly_increasing_and_lifts_neutral_qbeta
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (E_parent E_daughter : BareNuclearEnergy R) (Z : ℕ)
    (m_e E_h c_num c_den c_ds r0 r1 : R)
    (hEh : 0 < E_h) (hcden : 0 < c_den) (hctf : c_den ≤ 2 * c_num) (hcds : 0 ≤ c_ds)
    (hr0_ge1 : 1 ≤ r0) (hr0_lt_r1 : r0 < r1) :
    tfsdAtomicCleared E_h c_num c_den c_ds r0 <
      tfsdAtomicCleared E_h c_num c_den c_ds r1 ∧
    bareNuclearQBeta E_parent E_daughter m_e <
      neutralAtomicQBeta
        (toNeutralAtom E_parent Z m_e (tfsdAtomicCleared E_h c_num c_den c_ds r0))
        (toNeutralAtom E_daughter (Z + 1) m_e (tfsdAtomicCleared E_h c_num c_den c_ds r1)) := by
  have hr0_pos : 0 < r0 := lt_of_lt_of_le zero_lt_one hr0_ge1
  have hr1_gt1 : 1 < r1 := lt_of_le_of_lt hr0_ge1 hr0_lt_r1
  have hr1_pos : 0 < r1 := lt_trans zero_lt_one hr1_gt1
  have hdr : 0 < r1 - r0 := sub_pos.mpr hr0_lt_r1
  let s6 := r1 ^ 5 + r1 ^ 4 * r0 + r1 ^ 3 * r0 ^ 2 + r1 ^ 2 * r0 ^ 3 + r1 * r0 ^ 4 + r0 ^ 5
  let s5 := r1 ^ 4 + r1 ^ 3 * r0 + r1 ^ 2 * r0 ^ 2 + r1 * r0 ^ 3 + r0 ^ 4
  have hs6 : 0 < s6 := by dsimp [s6]; positivity
  have hs5 : 0 < s5 := by dsimp [s5]; positivity
  have hr7 : r1 ^ 7 - r0 ^ 7 = (r1 - r0) * (r1 * s6 + r0 ^ 6) := by dsimp [s6]; ring
  have hr6 : r1 ^ 6 - r0 ^ 6 = (r1 - r0) * s6 := by dsimp [s6]; ring
  have hr5 : r1 ^ 5 - r0 ^ 5 = (r1 - r0) * s5 := by dsimp [s5]; ring
  have hr7_pos : 0 < r1 ^ 7 - r0 ^ 7 := by
    rw [hr7]
    have hr06 : 0 < r0 ^ 6 := by positivity
    exact mul_pos hdr (add_pos (mul_pos hr1_pos hs6) hr06)
  have hr76_pos : 0 < (r1 ^ 7 - r0 ^ 7) - (r1 ^ 6 - r0 ^ 6) := by
    have hf : (r1 ^ 7 - r0 ^ 7) - (r1 ^ 6 - r0 ^ 6) = (r1 - r0) * ((r1 - 1) * s6 + r0 ^ 6) := by
      rw [hr7, hr6]; ring
    rw [hf]
    have hr1m1 : 0 < r1 - 1 := sub_pos.mpr hr1_gt1
    have hr06 : 0 < r0 ^ 6 := by positivity
    exact mul_pos hdr (add_pos (mul_pos hr1m1 hs6) hr06)
  have hr5_pos : 0 < r1 ^ 5 - r0 ^ 5 := by
    rw [hr5]
    exact mul_pos hdr hs5
  have hpoly :
      (2 * c_num * r1 ^ 7 - c_den * r1 ^ 6 + 2 * c_ds * r1 ^ 5) -
        (2 * c_num * r0 ^ 7 - c_den * r0 ^ 6 + 2 * c_ds * r0 ^ 5) =
      (2 * c_num - c_den) * (r1 ^ 7 - r0 ^ 7) +
        c_den * ((r1 ^ 7 - r0 ^ 7) - (r1 ^ 6 - r0 ^ 6)) +
        2 * c_ds * (r1 ^ 5 - r0 ^ 5) := by
    ring
  have ht1 : 0 ≤ (2 * c_num - c_den) * (r1 ^ 7 - r0 ^ 7) :=
    mul_nonneg (sub_nonneg.mpr hctf) (le_of_lt hr7_pos)
  have ht2 : 0 < c_den * ((r1 ^ 7 - r0 ^ 7) - (r1 ^ 6 - r0 ^ 6)) :=
    mul_pos hcden hr76_pos
  have ht3 : 0 ≤ 2 * c_ds * (r1 ^ 5 - r0 ^ 5) :=
    mul_nonneg (by linarith) (le_of_lt hr5_pos)
  have hpoly_pos :
      0 < (2 * c_num * r1 ^ 7 - c_den * r1 ^ 6 + 2 * c_ds * r1 ^ 5) -
        (2 * c_num * r0 ^ 7 - c_den * r0 ^ 6 + 2 * c_ds * r0 ^ 5) := by
    rw [hpoly]; linarith
  have hstep :
      tfsdAtomicCleared E_h c_num c_den c_ds r0 <
        tfsdAtomicCleared E_h c_num c_den c_ds r1 := by
    have hfac :
        tfsdAtomicCleared E_h c_num c_den c_ds r1 -
          tfsdAtomicCleared E_h c_num c_den c_ds r0 =
        E_h * ((2 * c_num * r1 ^ 7 - c_den * r1 ^ 6 + 2 * c_ds * r1 ^ 5) -
          (2 * c_num * r0 ^ 7 - c_den * r0 ^ 6 + 2 * c_ds * r0 ^ 5)) := by
      unfold tfsdAtomicCleared; ring
    have hp : 0 < tfsdAtomicCleared E_h c_num c_den c_ds r1 -
        tfsdAtomicCleared E_h c_num c_den c_ds r0 := by
      rw [hfac]; exact mul_pos hEh hpoly_pos
    linarith
  exact ⟨hstep,
    isobaric_atomic_qbeta_gt_bare E_parent E_daughter Z m_e
      (tfsdAtomicCleared E_h c_num c_den c_ds r0)
      (tfsdAtomicCleared E_h c_num c_den c_ds r1) hstep⟩

end TypedNeutralAtomicComparisonBoundary

/-! ## §3. Bundled Wave-8A6 Master Stage-`T2` Package Theorem -/

/-- **Master Stage-`T2` Package Theorem (`thm:coupled-qou-beyond-sm-predictive-system`):**
Bundles in one division-free, zero-`sorry`, zero-axiom theorem over `[CommRing R]`:
1. `30×`-cleared 1-loop gauge beta jump `(123, -95, -210) → (126, -90, -210)` across `M_{H₂}` and
   exact three-stage projective Georgi–Quinn–Weinberg telescoping + `-30 L_1` shift;
2. Coupled `20×`-cleared bottom-to-tau `+40 y_t²` slope flip (`3 I_IR - I_UV = 4 I_IR - I_tot`)
   and `15×`-cleared 1HDM/2HDM dimension-5 Weinberg-operator `SU(2)_L` elimination;
3. Typed `BareNuclearEnergy R → NeutralAtomicEnergy R` comparison-boundary decompositions for
   both `Q_{β⁻}` (`+ (B_e(Z + 1) - B_e(Z))`) and `Q_α` (`+ (B_e(Z - 2) + B_e(2) - B_e(Z))` for `2 ≤ Z`);
4. Exact cube-root-cleared superadditivity decomposition of the Hartree–Thomas–Fermi–Scott–Dirac–Schwinger
   functional on `r_par³ = r_dau³ + r_he³`. -/
theorem coupled_beyond_sm_predictive_system_package {R : Type*} [CommRing R]
    (inv_aU Ng b1_3 b2_3 L3 L2 L1 L_IR : R) (hIR : L1 + L2 = L_IR)
    (g1Sq g2Sq g3Sq lamH ytSq ybSq ytauSq iIR iUV iTot : R) (hi : iIR + iUV = iTot)
    (E_parent E_beta_dau E_alpha_dau E_he4 : BareNuclearEnergy R)
    (Z : ℕ) (hZ : 2 ≤ Z) (m_e B_elec_Z B_elec_Z1 B_elec_Zm2 B_elec_2 : R)
    (E_h c_num c_den c_ds r_par r_dau r_he : R)
    (h_cube : r_par ^ 3 = r_dau ^ 3 + r_he ^ 3) :
    ((smBeta1Cleared30 (3 : R) 1 = 123 ∧ smBeta2Cleared30 (3 : R) 1 = -95 ∧
        smBeta1Cleared30 (3 : R) 2 = 126 ∧ smBeta2Cleared30 (3 : R) 2 = -90) ∧
      (8 * threeStageWeinbergNum inv_aU b2_3 L3 (smBeta2Cleared30 Ng 2) L2 (smBeta2Cleared30 Ng 1) L1 -
        3 * threeStageWeinbergDen inv_aU b1_3 b2_3 L3
          (smBeta1Cleared30 Ng 2) (smBeta2Cleared30 Ng 2) L2
          (smBeta1Cleared30 Ng 1) (smBeta2Cleared30 Ng 1) L1 =
        -15 * ((b1_3 - b2_3) * L3 +
          (smBeta1Cleared30 Ng 2 - smBeta2Cleared30 Ng 2) * L2 +
          (smBeta1Cleared30 Ng 1 - smBeta2Cleared30 Ng 1) * L1)) ∧
      ((8 * threeStageWeinbergNum inv_aU b2_3 L3 (smBeta2Cleared30 Ng 2) L2 (smBeta2Cleared30 Ng 1) L1 -
          3 * threeStageWeinbergDen inv_aU b1_3 b2_3 L3
            (smBeta1Cleared30 Ng 2) (smBeta2Cleared30 Ng 2) L2
            (smBeta1Cleared30 Ng 1) (smBeta2Cleared30 Ng 1) L1) -
        (8 * threeStageWeinbergNum inv_aU b2_3 L3 (smBeta2Cleared30 Ng 2) L_IR (smBeta2Cleared30 Ng 1) 0 -
          3 * threeStageWeinbergDen inv_aU b1_3 b2_3 L3
            (smBeta1Cleared30 Ng 2) (smBeta2Cleared30 Ng 2) L_IR
            (smBeta1Cleared30 Ng 1) (smBeta2Cleared30 Ng 1) 0) =
        -30 * L1)) ∧
    ((cleared20BottomTauDiff2HDM ytSq ybSq ytauSq g3Sq g1Sq -
          cleared20BottomTauDiff1HDM ytSq ybSq ytauSq g3Sq g1Sq = 40 * ytSq ∧
        3 * iIR - iUV = 4 * iIR - iTot) ∧
      (15 * weinbergDim5Gamma3_1HDM g2Sq lamH ytSq ybSq ytauSq =
          cleared20TopGamma g1Sq g2Sq g3Sq ytSq +
            160 * g3Sq + 17 * g1Sq + 60 * lamH + 90 * ybSq - 15 * ytauSq ∧
        15 * weinbergDim5Gamma3_2HDM g2Sq ytSq ytauSq =
          cleared20TopGamma g1Sq g2Sq g3Sq ytSq +
            160 * g3Sq + 17 * g1Sq + 15 * ytauSq)) ∧
    (neutralAtomicQBeta (toNeutralAtom E_parent Z m_e B_elec_Z)
        (toNeutralAtom E_beta_dau (Z + 1) m_e B_elec_Z1) =
      bareNuclearQBeta E_parent E_beta_dau m_e + (B_elec_Z1 - B_elec_Z) ∧
      neutralAtomicQAlpha
        (toNeutralAtom E_parent Z m_e B_elec_Z)
        (toNeutralAtom E_alpha_dau (Z - 2) m_e B_elec_Zm2)
        (toNeutralAtom E_he4 2 m_e B_elec_2) =
      bareNuclearQAlpha E_parent E_alpha_dau E_he4 + (B_elec_Zm2 + B_elec_2 - B_elec_Z)) ∧
    (tfsdAtomicCleared E_h c_num c_den c_ds r_par -
        tfsdAtomicCleared E_h c_num c_den c_ds r_dau -
        tfsdAtomicCleared E_h c_num c_den c_ds r_he =
      E_h * (2 * c_num * (r_dau ^ 6 * (r_par - r_dau) + r_he ^ 6 * (r_par - r_he)) +
        2 * (2 * r_par * c_num - c_den) * r_dau ^ 3 * r_he ^ 3 +
        2 * c_ds * ((r_par ^ 2 - r_dau ^ 2) * r_dau ^ 3 + (r_par ^ 2 - r_he ^ 2) * r_he ^ 3))) := by
  have hg := h2_decoupling_cleared30_gauge_slope_shift Ng
  have h3s := three_stage_gqw_telescoping_and_h2_shift inv_aU Ng b1_3 b2_3 L3 L2 0 L2 L1 L_IR
    (by ring) hIR
  have hyw := coupled_yukawa_and_weinberg_dim5_threshold_algebra
    g1Sq g2Sq g3Sq lamH ytSq ybSq ytauSq iIR iUV iTot 0 0 0 0 hi
  refine ⟨⟨⟨hg.1.1, hg.1.2.1, hg.2.1.1, hg.2.1.2.1⟩, h3s.1, h3s.2.2⟩,
    ⟨hyw.1, hyw.2.2.1⟩,
    ⟨isobaric_atomic_qbeta_decomposition E_parent E_beta_dau Z m_e B_elec_Z B_elec_Z1,
      alpha_atomic_qalpha_decomposition E_parent E_alpha_dau E_he4 Z hZ m_e B_elec_Z B_elec_Zm2 B_elec_2⟩,
    tfsd_cube_sum_superadditivity_identity E_h c_num c_den c_ds r_par r_dau r_he h_cube⟩

end QOU.StandardModel.CoupledBeyondSmPredictiveSystem
