/-
Copyright (c) 2026 QOU Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum

/-!
# `F6` Option-A (`M_{4C} := M_U > M_R`) Pati-Salam Yukawa Unification & Type-I Seesaw Bridge

Pure Stage-`T2` ring-first formalization of the `qou-qk25` Option-A (`M_{4C} := M_U > M_R`)
unification and Type-I seesaw / thermal-leptogenesis structure for the remaining open dynamical
UV atom `F6` in the two-stage `G_{3221}` `(1, 1, 1, 0)` Left-Right chain.

## Main Theorems

1. `patisalam_option_a_ynu_fixed_point_flip`:
   Turning on the `SU(4)_C` Dirac neutrino Yukawa `y_nu = y_t` in the `G_{3221}` `(1, 1, 1, 0)`
   custodial LR desert flips the cleared Pendleton-Ross gauge-Yukawa ratio derivative at
   `y_t = g_U` from `-3 g_U^2 < 0` (without `y_nu`) to `+g_U^2 > 0` (with `y_nu = y_t`),
   an exact shift of `+4 g_U^2 > 0` moving the quasi-fixed point from `sqrt(23/20) g_U`
   down to `sqrt(23/24) g_U`.
2. `lr_desert_su4_double_ratio_invariance`:
   Over every commutative ring `R`, the cleared 1-loop LR desert beta difference for the
   Pati-Salam double ratio `(y_t / y_nu) / (y_b / y_tau)` cancels EVERY gauge coupling
   (`g_3, g_2, g_BL`) and EVERY Yukawa coupling (`y_t, y_nu, y_b, y_tau`) identically to `0`,
   making `(y_t / y_nu) / (y_b / y_tau)` an exact unconditional 1-loop RG invariant.
3. `option_a_qcd_b_tau_splitting_sign`:
   At the Option-A `SU(4)_C` boundary (`y_nu = y_t`, `y_tau = y_b`, `g_3 = g_2 = g_BL = g_U`),
   `4 (gamma_{y_b} - gamma_{y_tau}) = -24 g_U^2 < 0`, proving that running IR-ward from `M_U`
   strictly amplifies `y_b / y_tau` (the algebraic origin of the non-SUSY `b - tau` tension).
4. `f6_seesaw_and_d5_double_seesaw_locks`:
   Exact cleared polynomial locks for direct Type-I seesaw (`4 M_R^2 m_nu3^2 = v^4 y_nu^4`),
   `d = 5` `chi_R` doublet double-seesaw (`4 c_5^2 M_R^4 m_nu3^2 = Lambda^2 v^4 y_nu^4`),
   and the pure-ladder rung shift `Lambda_15 * Lambda_13 = Lambda_14^2`.
5. `f6_f3_neutrino_splitting_and_leptogenesis_cancellation`:
   Exact cleared `F3` neutrino mass-squared splitting lock `[2]_q^4 dm21 = 256 h_0^4 dm31`
   and exact Davidson-Ibarra / Type-I seesaw scale cancellation: `v^2` cancels identically in
   `16 pi M_3 eps = 3 M_1 y_nu^2`, `M_3` cancels too when `M_1 = M_3`, and SM sphaleron/entropy
   conversion (`3612 / 371063`) locks `5937008 pi M_3 eta_B = 10836 M_1 y_nu^2`.
6. `option_a_seesaw_monotonicity_and_yukawa_suppression_scaling`:
   Proves strict inverse monotonicity of `m_nu3` and `dm31` across `M_R(13) < M_R(14) < M_R(15)`
   and exact quadratic/quartic rescaling under the `h_0^2 / [3]_q = 1 - 3/[3]_q` suppression.
7. `n70_bring_pole_ceiling_k13_k14_k15_pos_k16_neg`:
   Constructively proves over every strictly ordered commutative ring with `q * p = 1` and
   `11099/10000 < q < 1109979/1000000` that `D_13 > D_14 > D_15 > 0 > D_16`.
8. `option_a_gauge_hierarchy_vs_low_m4c`:
   Proves that Option A (`M_Z < M_R < M_{4C} = M_U`) satisfies `SU(4)_C sup U(1)_{B-L}`
   (`M_R <= M_{4C}`), whereas geometric-mean `M_{4C}^2 = M_Z M_R` forces `M_{4C} < M_R`.
9. `F6OptionASeesawPremise` (`§3b-cond`, zero global instances) + non-vacuity witness +
   `f6_option_a_seesaw_and_yukawa_master_bridge`.
-/

namespace QOU.StandardModel.F6OptionASeesawAndYukawaUnificationBridge

section AlgebraicDefinitions

variable {R : Type*} [CommRing R]

/-- Cleared `4 x` 1-loop `G_{3221}` `(1, 1, 1, 0)` anomalous dimension for `y_t` with `y_nu`. -/
def lrGammaYt4 (yt ynu yb g3 g2 gBL : R) : R :=
  20 * yt ^ 2 + 4 * ynu ^ 2 + 8 * yb ^ 2 - 32 * g3 ^ 2 - 18 * g2 ^ 2 - gBL ^ 2

/-- Cleared `4 x` 1-loop `G_{3221}` `(1, 1, 1, 0)` anomalous dimension for Dirac `y_nu`. -/
def lrGammaYnu4 (yt ynu ytau g2 gBL : R) : R :=
  12 * yt ^ 2 + 12 * ynu ^ 2 + 8 * ytau ^ 2 - 18 * g2 ^ 2 - 9 * gBL ^ 2

/-- Cleared `4 x` 1-loop `G_{3221}` `(1, 1, 1, 0)` anomalous dimension for `y_b`. -/
def lrGammaYb4 (yb ytau yt g3 g2 gBL : R) : R :=
  20 * yb ^ 2 + 4 * ytau ^ 2 + 8 * yt ^ 2 - 32 * g3 ^ 2 - 18 * g2 ^ 2 - gBL ^ 2

/-- Cleared `4 x` 1-loop `G_{3221}` `(1, 1, 1, 0)` anomalous dimension for `y_tau`. -/
def lrGammaYtau4 (yb ytau ynu g2 gBL : R) : R :=
  12 * yb ^ 2 + 12 * ytau ^ 2 + 8 * ynu ^ 2 - 18 * g2 ^ 2 - 9 * gBL ^ 2

/-- Cleared `4 x` 1-loop LR desert derivative of `ln(y_t / g_3)` (using `b_3 = -7`). -/
def lrGammaRatioYtG34 (yt ynu yb g3 g2 gBL : R) : R :=
  lrGammaYt4 yt ynu yb g3 g2 gBL + 28 * g3 ^ 2

/-- `N70` Bring contraction-disk denominator `D_k(q, p) = 1 - (q - p) q^k`. -/
def bringDiskDenom (q p : R) (k : ℕ) : R :=
  1 - (q - p) * q ^ k

/-- Balanced quantum integer `[2]_q = q + p`. -/
def qInt2 (q p : R) : R := q + p

/-- Balanced quantum integer `[3]_q = q^2 + 1 + p^2`. -/
def qInt3 (q p : R) : R := q ^ 2 + 1 + p ^ 2

/-- Hecke parameter `h_0 = q - p`. -/
def heckeH0 (q p : R) : R := q - p

end AlgebraicDefinitions

section Section1OptionAYukawaAndFixedPointFlip

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

/-- **Theorem 1 (`y_nu` Pendleton-Ross Sign Flip):**
In the `G_{3221}` `(1, 1, 1, 0)` custodial LR desert at `g_3 = g_2 = g_BL = g_U` and `y_b = 0`:
- without `y_nu`, `4 gamma_{y_t / g_3}(y_t = g_U) = -3 g_U^2 < 0`;
- with Option-A `SU(4)_C` `y_nu = y_t = g_U`, `4 gamma_{y_t / g_3}(y_t = g_U) = +g_U^2 > 0`;
- the exact `y_nu` contribution is `+4 g_U^2 > 0`, flipping the sign across `y_t = g_U` and
  shifting the 1-loop quasi-fixed point from `20 y_t^2 = 23 g_U^2` to `24 y_t^2 = 23 g_U^2`. -/
theorem patisalam_option_a_ynu_fixed_point_flip (gU : R) (hgU : 0 < gU) :
    lrGammaRatioYtG34 gU 0 0 gU gU gU = -(3 * gU ^ 2) ∧
    lrGammaRatioYtG34 gU 0 0 gU gU gU < 0 ∧
    lrGammaRatioYtG34 gU gU 0 gU gU gU = gU ^ 2 ∧
    0 < lrGammaRatioYtG34 gU gU 0 gU gU gU ∧
    lrGammaRatioYtG34 gU gU 0 gU gU gU - lrGammaRatioYtG34 gU 0 0 gU gU gU = 4 * gU ^ 2 ∧
    (∀ yt : R, lrGammaRatioYtG34 yt 0 0 gU gU gU = 20 * yt ^ 2 - 23 * gU ^ 2) ∧
    (∀ yt : R, lrGammaRatioYtG34 yt yt 0 gU gU gU = 24 * yt ^ 2 - 23 * gU ^ 2) := by
  have hgU2 : 0 < gU ^ 2 := by rw [sq]; exact mul_pos hgU hgU
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · unfold lrGammaRatioYtG34 lrGammaYt4; ring
  · have h1 : lrGammaRatioYtG34 gU 0 0 gU gU gU = -(3 * gU ^ 2) := by
      unfold lrGammaRatioYtG34 lrGammaYt4; ring
    rw [h1]; linarith
  · unfold lrGammaRatioYtG34 lrGammaYt4; ring
  · have h2 : lrGammaRatioYtG34 gU gU 0 gU gU gU = gU ^ 2 := by
      unfold lrGammaRatioYtG34 lrGammaYt4; ring
    rw [h2]; exact hgU2
  · unfold lrGammaRatioYtG34 lrGammaYt4; ring
  · intro yt; unfold lrGammaRatioYtG34 lrGammaYt4; ring
  · intro yt; unfold lrGammaRatioYtG34 lrGammaYt4; ring

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Theorem 2 (Exact Unconditional 1-Loop `SU(4)_C` LR-Desert Double-Ratio Invariance):**
Across the entire `G_{3221}` `(1, 1, 1, 0)` LR desert, the cleared 1-loop RG difference for the
double ratio `(y_t / y_nu) / (y_b / y_tau)` cancels EVERY gauge coupling (`g_3^2`, `g_2^2`, `g_BL^2`)
and EVERY Yukawa coupling (`y_t^2`, `y_nu^2`, `y_b^2`, `y_tau^2`) identically to `0` over every
commutative ring `R`, without dropping any `y_b^2` or `y_tau^2` term. -/
theorem lr_desert_su4_double_ratio_invariance
    (yt ynu yb ytau g3 g2 gBL : R) :
    (lrGammaYt4 yt ynu yb g3 g2 gBL - lrGammaYnu4 yt ynu ytau g2 gBL) -
      (lrGammaYb4 yb ytau yt g3 g2 gBL - lrGammaYtau4 yb ytau ynu g2 gBL) = 0 ∧
    lrGammaYt4 yt ynu yb g3 g2 gBL - lrGammaYnu4 yt ynu ytau g2 gBL =
      lrGammaYb4 yb ytau yt g3 g2 gBL - lrGammaYtau4 yb ytau ynu g2 gBL := by
  constructor
  · unfold lrGammaYt4 lrGammaYnu4 lrGammaYb4 lrGammaYtau4; ring
  · unfold lrGammaYt4 lrGammaYnu4 lrGammaYb4 lrGammaYtau4; ring

/-- **Theorem 3 (Option-A `b - tau` QCD Splitting Sign):**
At the Option-A `SU(4)_C` boundary (`y_nu = y_t`, `y_tau = y_b`, `g_3 = g_2 = g_BL = g_U`),
`4 (gamma_{y_b} - gamma_{y_tau}) = -24 g_U^2 < 0` and identically
`4 (gamma_{y_t} - gamma_{y_nu}) = -24 g_U^2 < 0`. Hence running down from `M_U` strictly
increases both `y_b / y_tau` and `y_t / y_nu` at equal leading rate `+24 g_U^2`. -/
theorem option_a_qcd_b_tau_splitting_sign (yt yb gU : R) (hgU : 0 < gU) :
    lrGammaYb4 yb yb yt gU gU gU - lrGammaYtau4 yb yb yt gU gU = -(24 * gU ^ 2) ∧
    lrGammaYb4 yb yb yt gU gU gU - lrGammaYtau4 yb yb yt gU gU < 0 ∧
    lrGammaYt4 yt yt yb gU gU gU - lrGammaYnu4 yt yt yb gU gU = -(24 * gU ^ 2) := by
  have hgU2 : 0 < gU ^ 2 := by rw [sq]; exact mul_pos hgU hgU
  refine ⟨?_, ?_, ?_⟩
  · unfold lrGammaYb4 lrGammaYtau4; ring
  · have h1 : lrGammaYb4 yb yb yt gU gU gU - lrGammaYtau4 yb yb yt gU gU = -(24 * gU ^ 2) := by
      unfold lrGammaYb4 lrGammaYtau4; ring
    rw [h1]; linarith
  · unfold lrGammaYt4 lrGammaYnu4; ring

end Section1OptionAYukawaAndFixedPointFlip

section Section2SeesawF3AndLeptogenesisLocks

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

omit [LinearOrder R] [IsStrictOrderedRing R] in
/-- **Theorem 4 (Direct Type-I Seesaw, `d = 5` `chi_R` Double-Seesaw & Rung-Shift Locks):**
Exact cleared polynomial locks for direct Type-I seesaw, `d = 5` `chi_R` doublet double-seesaw
`M_{N3} = c_5 M_R^2 / Lambda`, and the Sweedler pure-ladder rung shift `Lambda_15 Lambda_13 = Lambda_14^2`. -/
theorem f6_seesaw_and_d5_double_seesaw_locks
    (MR MN3 Lam c5 v ynu mnu3 MZ S : R)
    (hDirect : 2 * MN3 * mnu3 = v ^ 2 * ynu ^ 2)
    (hDouble : Lam * MN3 = c5 * MR ^ 2) :
    4 * MN3 ^ 2 * mnu3 ^ 2 = v ^ 4 * ynu ^ 4 ∧
    2 * c5 * MR ^ 2 * mnu3 = Lam * v ^ 2 * ynu ^ 2 ∧
    4 * c5 ^ 2 * MR ^ 4 * mnu3 ^ 2 = Lam ^ 2 * v ^ 4 * ynu ^ 4 ∧
    (MZ * S ^ 15) * (MZ * S ^ 13) = (MZ * S ^ 14) ^ 2 := by
  have h1 : 4 * MN3 ^ 2 * mnu3 ^ 2 = v ^ 4 * ynu ^ 4 := by
    calc
      4 * MN3 ^ 2 * mnu3 ^ 2 = (2 * MN3 * mnu3) ^ 2 := by ring
      _ = (v ^ 2 * ynu ^ 2) ^ 2 := by rw [hDirect]
      _ = v ^ 4 * ynu ^ 4 := by ring
  have h2 : 2 * c5 * MR ^ 2 * mnu3 = Lam * v ^ 2 * ynu ^ 2 := by
    calc
      2 * c5 * MR ^ 2 * mnu3 = 2 * (c5 * MR ^ 2) * mnu3 := by ring
      _ = 2 * (Lam * MN3) * mnu3 := by rw [← hDouble]
      _ = Lam * (2 * MN3 * mnu3) := by ring
      _ = Lam * (v ^ 2 * ynu ^ 2) := by rw [hDirect]
      _ = Lam * v ^ 2 * ynu ^ 2 := by ring
  have h3 : 4 * c5 ^ 2 * MR ^ 4 * mnu3 ^ 2 = Lam ^ 2 * v ^ 4 * ynu ^ 4 := by
    calc
      4 * c5 ^ 2 * MR ^ 4 * mnu3 ^ 2 = (2 * c5 * MR ^ 2 * mnu3) ^ 2 := by ring
      _ = (Lam * v ^ 2 * ynu ^ 2) ^ 2 := by rw [h2]
      _ = Lam ^ 2 * v ^ 4 * ynu ^ 4 := by ring
  exact ⟨h1, h2, h3, by ring⟩

/-- **Theorem 5 (`F3` Neutrino Splitting Lock & Scale-Invariant Davidson-Ibarra Identity):**
1. Given `F3`'s cleared linear ratio `[2]_q^2 r_inv = 16 h_0^2` and `dm21 = r_inv^2 dm31`,
   the squared mass-splitting ratio obeys `[2]_q^4 dm21 = 256 h_0^4 dm31`.
2. Combining Type-I seesaw `2 M_3 m_nu3 = v^2 y_nu^2` with the Davidson-Ibarra ceiling
   `8 pi v^2 eps = 3 M_1 m_nu3` (`v > 0`) cancels `v^2` identically:
   `16 pi M_3 eps = 3 M_1 y_nu^2`.
3. With SM sphaleron/entropy conversion `371063 eta_B = 3612 eps`,
   `5937008 pi M_3 eta_B = 10836 M_1 y_nu^2`.
4. When `M_1 = M_3 > 0`, `M_3` also cancels: `16 pi eps = 3 y_nu^2`. -/
theorem f6_f3_neutrino_splitting_and_leptogenesis_cancellation
    (q p rInv dm31 dm21 M1 M3 mnu3 v ynu piVal eps etaB : R)
    (hv : 0 < v)
    (hF3 : (qInt2 q p) ^ 2 * rInv = 16 * (heckeH0 q p) ^ 2)
    (hSplit : dm21 = rInv ^ 2 * dm31)
    (hSeesaw : 2 * M3 * mnu3 = v ^ 2 * ynu ^ 2)
    (hDI : 8 * piVal * v ^ 2 * eps = 3 * M1 * mnu3)
    (hSph : 371063 * etaB = 3612 * eps) :
    (qInt2 q p) ^ 4 * dm21 = 256 * (heckeH0 q p) ^ 4 * dm31 ∧
    16 * piVal * M3 * eps = 3 * M1 * ynu ^ 2 ∧
    5937008 * piVal * M3 * etaB = 10836 * M1 * ynu ^ 2 ∧
    (0 < M3 → M1 = M3 → 16 * piVal * eps = 3 * ynu ^ 2) := by
  have hv2 : 0 < v ^ 2 := by rw [sq]; exact mul_pos hv hv
  have hv2ne : v ^ 2 ≠ 0 := ne_of_gt hv2
  have hF3sq : (qInt2 q p) ^ 4 * dm21 = 256 * (heckeH0 q p) ^ 4 * dm31 := by
    calc
      (qInt2 q p) ^ 4 * dm21 = ((qInt2 q p) ^ 2 * rInv) ^ 2 * dm31 := by
        rw [hSplit]; ring
      _ = (16 * (heckeH0 q p) ^ 2) ^ 2 * dm31 := by rw [hF3]
      _ = 256 * (heckeH0 q p) ^ 4 * dm31 := by ring
  have hCancelV : 16 * piVal * M3 * eps = 3 * M1 * ynu ^ 2 := by
    have hMul : v ^ 2 * (16 * piVal * M3 * eps) = v ^ 2 * (3 * M1 * ynu ^ 2) := by
      calc
        v ^ 2 * (16 * piVal * M3 * eps) = 2 * M3 * (8 * piVal * v ^ 2 * eps) := by ring
        _ = 2 * M3 * (3 * M1 * mnu3) := by rw [hDI]
        _ = 3 * M1 * (2 * M3 * mnu3) := by ring
        _ = 3 * M1 * (v ^ 2 * ynu ^ 2) := by rw [hSeesaw]
        _ = v ^ 2 * (3 * M1 * ynu ^ 2) := by ring
    exact mul_left_cancel₀ hv2ne hMul
  have hEtaB : 5937008 * piVal * M3 * etaB = 10836 * M1 * ynu ^ 2 := by
    calc
      5937008 * piVal * M3 * etaB = 16 * piVal * M3 * (371063 * etaB) := by ring
      _ = 16 * piVal * M3 * (3612 * eps) := by rw [hSph]
      _ = 3612 * (16 * piVal * M3 * eps) := by ring
      _ = 3612 * (3 * M1 * ynu ^ 2) := by rw [hCancelV]
      _ = 10836 * M1 * ynu ^ 2 := by ring
  refine ⟨hF3sq, hCancelV, hEtaB, ?_⟩
  intro hM3 hEq
  have hM3ne : M3 ≠ 0 := ne_of_gt hM3
  have hMulM : M3 * (16 * piVal * eps) = M3 * (3 * ynu ^ 2) := by
    calc
      M3 * (16 * piVal * eps) = 16 * piVal * M3 * eps := by ring
      _ = 3 * M1 * ynu ^ 2 := hCancelV
      _ = 3 * M3 * ynu ^ 2 := by rw [hEq]
      _ = M3 * (3 * ynu ^ 2) := by ring
  exact mul_left_cancel₀ hM3ne hMulM

/-- **Theorem 6 (Rung-Scale Seesaw Monotonicity & `h_0^2 / [3]_q` Yukawa-Suppression Scaling):**
1. For `0 < s_0 < 1` and `M_R(14) * s_0 = M_R(13)`, `M_R(15) * s_0 = M_R(14)` with `M_R(15) > 0`,
   the scales satisfy `0 < M_R(13) < M_R(14) < M_R(15)`, forcing strict inverse ordering
   `m_nu3(15) < m_nu3(14) < m_nu3(13)` at fixed positive `v^2 y_nu^2`.
2. Replacing unsuppressed `y_nu = y_t` with `h_0^2 / [3]_q`-suppressed `y_nu'`
   (`q_3 * y_nu' = h_0^2 * y_t`) rescales `m_nu3` quadratically (`q_3^2 m_nu3' = h_0^4 m_nu3`)
   and `m_nu3^2` quartically (`q_3^4 m_nu3'^2 = h_0^8 m_nu3^2`). -/
theorem option_a_seesaw_monotonicity_and_yukawa_suppression_scaling
    (s0 MR13 MR14 MR15 m13 m14 m15 v ynu q3 h0 yt ynu' mTop mSupp : R)
    (hs0_pos : 0 < s0) (hs0_lt1 : s0 < 1)
    (hMR15_pos : 0 < MR15)
    (hStep14 : MR14 * s0 = MR13) (hStep15 : MR15 * s0 = MR14)
    (hv : 0 < v) (hynu : 0 < ynu)
    (hS13 : 2 * MR13 * m13 = v ^ 2 * ynu ^ 2)
    (hS14 : 2 * MR14 * m14 = v ^ 2 * ynu ^ 2)
    (hS15 : 2 * MR15 * m15 = v ^ 2 * ynu ^ 2)
    (hRatio : q3 * ynu' = h0 ^ 2 * yt)
    (hTopS : 2 * MR14 * mTop = v ^ 2 * yt ^ 2)
    (hSuppS : 2 * MR14 * mSupp = v ^ 2 * ynu' ^ 2) :
    0 < MR13 ∧ MR13 < MR14 ∧ MR14 < MR15 ∧
    m15 < m14 ∧ m14 < m13 ∧
    q3 ^ 2 * mSupp = h0 ^ 4 * mTop ∧
    q3 ^ 4 * mSupp ^ 2 = h0 ^ 8 * mTop ^ 2 := by
  have hMR14_pos : 0 < MR14 := by
    rw [← hStep15]; exact mul_pos hMR15_pos hs0_pos
  have hMR13_pos : 0 < MR13 := by
    rw [← hStep14]; exact mul_pos hMR14_pos hs0_pos
  have h14_lt_15 : MR14 < MR15 := by
    have hdiff : MR15 - MR14 = MR15 * (1 - s0) := by linarith [hStep15]
    have hpos : 0 < MR15 * (1 - s0) := mul_pos hMR15_pos (by linarith)
    linarith
  have h13_lt_14 : MR13 < MR14 := by
    have hdiff : MR14 - MR13 = MR14 * (1 - s0) := by linarith [hStep14]
    have hpos : 0 < MR14 * (1 - s0) := mul_pos hMR14_pos (by linarith)
    linarith
  have hv2 : 0 < v ^ 2 := by rw [sq]; exact mul_pos hv hv
  have hynu2 : 0 < ynu ^ 2 := by rw [sq]; exact mul_pos hynu hynu
  have hRHS_pos : 0 < v ^ 2 * ynu ^ 2 := mul_pos hv2 hynu2
  have hm15_pos : 0 < m15 := by
    by_contra hle
    push_neg at hle
    have : 2 * MR15 * m15 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
    linarith
  have hm14_pos : 0 < m14 := by
    by_contra hle
    push_neg at hle
    have : 2 * MR14 * m14 ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (by linarith) hle
    linarith
  have hm15_lt_m14 : m15 < m14 := by
    have hdiff : 2 * MR14 * (m14 - m15) = 2 * (MR15 - MR14) * m15 := by
      linarith [hS14, hS15]
    have hpos : 0 < 2 * (MR15 - MR14) * m15 :=
      mul_pos (by linarith) hm15_pos
    have h2MR14 : 0 < 2 * MR14 := by linarith
    by_contra hle
    push_neg at hle
    have : 2 * MR14 * (m14 - m15) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h2MR14) (by linarith)
    linarith
  have hm14_lt_m13 : m14 < m13 := by
    have hdiff : 2 * MR13 * (m13 - m14) = 2 * (MR14 - MR13) * m14 := by
      linarith [hS13, hS14]
    have hpos : 0 < 2 * (MR14 - MR13) * m14 :=
      mul_pos (by linarith) hm14_pos
    have h2MR13 : 0 < 2 * MR13 := by linarith
    by_contra hle
    push_neg at hle
    have : 2 * MR13 * (m13 - m14) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt h2MR13) (by linarith)
    linarith
  have h2MRne : 2 * MR14 ≠ 0 := ne_of_gt (by linarith)
  have hQuad : q3 ^ 2 * mSupp = h0 ^ 4 * mTop := by
    have hMul : (2 * MR14) * (q3 ^ 2 * mSupp) = (2 * MR14) * (h0 ^ 4 * mTop) := by
      calc
        (2 * MR14) * (q3 ^ 2 * mSupp) = q3 ^ 2 * (2 * MR14 * mSupp) := by ring
        _ = q3 ^ 2 * (v ^ 2 * ynu' ^ 2) := by rw [hSuppS]
        _ = v ^ 2 * (q3 * ynu') ^ 2 := by ring
        _ = v ^ 2 * (h0 ^ 2 * yt) ^ 2 := by rw [hRatio]
        _ = h0 ^ 4 * (v ^ 2 * yt ^ 2) := by ring
        _ = h0 ^ 4 * (2 * MR14 * mTop) := by rw [← hTopS]
        _ = (2 * MR14) * (h0 ^ 4 * mTop) := by ring
    exact mul_left_cancel₀ h2MRne hMul
  have hQuart : q3 ^ 4 * mSupp ^ 2 = h0 ^ 8 * mTop ^ 2 := by
    calc
      q3 ^ 4 * mSupp ^ 2 = (q3 ^ 2 * mSupp) ^ 2 := by ring
      _ = (h0 ^ 4 * mTop) ^ 2 := by rw [hQuad]
      _ = h0 ^ 8 * mTop ^ 2 := by ring
  exact ⟨hMR13_pos, h13_lt_14, h14_lt_15, hm15_lt_m14, hm14_lt_m13, hQuad, hQuart⟩

end Section2SeesawF3AndLeptogenesisLocks

section Section3N70CeilingAndOptionAHierarchy

variable {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]

private lemma pow_nonneg_of_nonneg {a : R} (ha : 0 ≤ a) : ∀ n : ℕ, 0 ≤ a ^ n
  | 0 => by simp
  | n + 1 => by rw [pow_succ]; exact mul_nonneg (pow_nonneg_of_nonneg ha n) ha

private lemma pow_le_pow_of_le_pos {a b : R} (ha : 0 ≤ a) (hab : a ≤ b) :
    ∀ n : ℕ, a ^ n ≤ b ^ n
  | 0 => by simp
  | n + 1 => by
      have hIH := pow_le_pow_of_le_pos ha hab n
      have hb : 0 ≤ b := le_trans ha hab
      have han : 0 ≤ a ^ n := pow_nonneg_of_nonneg ha n
      rw [pow_succ, pow_succ]
      have h1 : a ^ n * a ≤ a ^ n * b := mul_le_mul_of_nonneg_left hab han
      have h2 : a ^ n * b ≤ b ^ n * b := mul_le_mul_of_nonneg_right hIH hb
      exact le_trans h1 h2

private lemma pow_pos_of_pos {a : R} (ha : 0 < a) : ∀ n : ℕ, 0 < a ^ n
  | 0 => by simp
  | n + 1 => by rw [pow_succ]; exact mul_pos (pow_pos_of_pos ha n) ha

private lemma nat_cast_nonneg_ring : ∀ n : ℕ, (0 : R) ≤ (n : R)
  | 0 => by simp
  | n + 1 => by
      have ih := nat_cast_nonneg_ring n
      push_cast
      linarith

private lemma nat_cast_lt_ring {m n : ℕ} (h : m < n) : (m : R) < (n : R) := by
  obtain ⟨k, rfl⟩ := Nat.exists_eq_add_of_lt h
  have hk : (0 : R) ≤ (k : R) := nat_cast_nonneg_ring k
  push_cast
  linarith

/-- **Theorem 7 (`N70` Bring Contraction-Disk Pole Ceiling `D_13 > D_14 > D_15 > 0 > D_16`):**
For every strictly ordered commutative ring `R` with `q * p = 1` and
`11099 / 10000 < q < 1109979 / 1000000` (cleared: `11099 < 10000 * q` and
`1000000 * q < 1109979`), the `N70` Bring denominators satisfy:
`D_13 > D_14 > D_15 > 0 > D_16`. -/
theorem n70_bring_pole_ceiling_k13_k14_k15_pos_k16_neg
    (q p : R) (hqp : q * p = 1)
    (hlo : (11099 : R) < 10000 * q)
    (hhi : 1000000 * q < (1109979 : R)) :
    bringDiskDenom q p 15 < bringDiskDenom q p 14 ∧
    bringDiskDenom q p 14 < bringDiskDenom q p 13 ∧
    0 < bringDiskDenom q p 15 ∧
    0 < bringDiskDenom q p 14 ∧
    0 < bringDiskDenom q p 13 ∧
    bringDiskDenom q p 16 < 0 := by
  have hq_gt1 : (1 : R) < q := by linarith
  have hq_pos : (0 : R) < q := by linarith
  have hh0_pos : (0 : R) < q - p := by
    have hmul : q * (q - p) = q ^ 2 - 1 := by
      calc
        q * (q - p) = q ^ 2 - q * p := by ring
        _ = q ^ 2 - 1 := by rw [hqp]
    have hq2 : (0 : R) < q ^ 2 - 1 := by
      have : q ^ 2 - 1 = (q - 1) * (q + 1) := by ring
      rw [this]; exact mul_pos (by linarith) (by linarith)
    by_contra hle
    push_neg at hle
    have : q * (q - p) ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hq_pos) hle
    linarith
  have hStep : ∀ k : ℕ, bringDiskDenom q p (k + 1) < bringDiskDenom q p k := by
    intro k
    have hdiff :
        bringDiskDenom q p k - bringDiskDenom q p (k + 1) = (q - p) * (q - 1) * q ^ k := by
      unfold bringDiskDenom; ring
    have hpos : 0 < (q - p) * (q - 1) * q ^ k :=
      mul_pos (mul_pos hh0_pos (by linarith)) (pow_pos_of_pos hq_pos k)
    linarith
  have h15_lt_14 : bringDiskDenom q p 15 < bringDiskDenom q p 14 := hStep 14
  have h14_lt_13 : bringDiskDenom q p 14 < bringDiskDenom q p 13 := hStep 13
  -- Rewrite D_k = 1 - (q^(k+1) - q^(k-1)) using q * p = 1:
  have hRewrite : ∀ m : ℕ, bringDiskDenom q p (m + 1) = 1 - (q ^ (m + 2) - q ^ m) := by
    intro m
    unfold bringDiskDenom
    calc
      1 - (q - p) * q ^ (m + 1) = 1 - (q ^ (m + 2) - (q * p) * q ^ m) := by ring
      _ = 1 - (q ^ (m + 2) - 1 * q ^ m) := by rw [hqp]
      _ = 1 - (q ^ (m + 2) - q ^ m) := by ring
  -- D_15 > 0 via cleared scale N = 10^6:
  have hD15_pos : 0 < bringDiskDenom q p 15 := by
    rw [hRewrite 14]
    have hNpos : (0 : R) < (1000000 : R) ^ 16 := pow_pos_of_pos (by norm_num) 16
    have hScaled :
        (1000000 : R) ^ 16 * (q ^ 16 - q ^ 14) =
          (1000000 * q) ^ 16 - (1000000 : R) ^ 2 * (1000000 * q) ^ 14 := by ring
    set a : R := 1000000 * q
    set b : R := 1109979
    set N : R := 1000000
    have ha_pos : 0 < a := by
      have : (0 : R) < N := by norm_num
      have : N < a := by
        show (1000000 : R) < 1000000 * q
        linarith
      linarith
    have hab : a < b := hhi
    have hDiff :
        (b ^ 16 - N ^ 2 * b ^ 14) - (a ^ 16 - N ^ 2 * a ^ 14) =
          (b ^ 14 - a ^ 14) * ((b - N) * (b + N)) + a ^ 14 * ((b - a) * (b + a)) := by ring
    have hPowLe : a ^ 14 ≤ b ^ 14 := pow_le_pow_of_le_pos (le_of_lt ha_pos) (le_of_lt hab) 14
    have hT1 : 0 ≤ (b ^ 14 - a ^ 14) * ((b - N) * (b + N)) :=
      mul_nonneg (by linarith) (le_of_lt (mul_pos (by norm_num [b, N]) (by norm_num [b, N])))
    have hT2 : 0 < a ^ 14 * ((b - a) * (b + a)) :=
      mul_pos (pow_pos_of_pos ha_pos 14) (mul_pos (by linarith) (by linarith))
    have hNumNat :
        (1109979 : ℕ) ^ 16 < (1000000 : ℕ) ^ 16 + (1000000 : ℕ) ^ 2 * (1109979 : ℕ) ^ 14 := by
      norm_num
    have hNumCast :
        ((1109979 : ℕ) ^ 16 : R) <
          ((1000000 : ℕ) ^ 16 + (1000000 : ℕ) ^ 2 * (1109979 : ℕ) ^ 14 : R) := by
      simpa only [Nat.cast_add, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] using
        nat_cast_lt_ring (R := R) hNumNat
    have hNum : b ^ 16 - N ^ 2 * b ^ 14 < N ^ 16 := by
      have h' : b ^ 16 < N ^ 16 + N ^ 2 * b ^ 14 := by
        simpa only [b, N, Nat.cast_ofNat] using hNumCast
      linarith
    have hLt : (1000000 : R) ^ 16 * (q ^ 16 - q ^ 14) < (1000000 : R) ^ 16 := by
      rw [hScaled]
      change a ^ 16 - N ^ 2 * a ^ 14 < N ^ 16
      linarith
    by_contra hle
    push_neg at hle
    change 1 - (q ^ 16 - q ^ 14) ≤ 0 at hle
    have : (1000000 : R) ^ 16 ≤ (1000000 : R) ^ 16 * (q ^ 16 - q ^ 14) := by
      have h1 : (1000000 : R) ^ 16 * 1 ≤ (1000000 : R) ^ 16 * (q ^ 16 - q ^ 14) :=
        mul_le_mul_of_nonneg_left (by linarith) (le_of_lt hNpos)
      linarith
    linarith
  -- D_16 < 0 via cleared scale M = 10^4:
  have hD16_neg : bringDiskDenom q p 16 < 0 := by
    rw [hRewrite 15]
    have hMpos : (0 : R) < (10000 : R) ^ 17 := pow_pos_of_pos (by norm_num) 17
    have hScaled :
        (10000 : R) ^ 17 * (q ^ 17 - q ^ 15) =
          (10000 * q) ^ 17 - (10000 : R) ^ 2 * (10000 * q) ^ 15 := by ring
    set a : R := 11099
    set b : R := 10000 * q
    set M : R := 10000
    have ha_pos : 0 < a := by norm_num [a]
    have hab : a < b := hlo
    have hDiff :
        (b ^ 17 - M ^ 2 * b ^ 15) - (a ^ 17 - M ^ 2 * a ^ 15) =
          (b ^ 15 - a ^ 15) * ((b - M) * (b + M)) + a ^ 15 * ((b - a) * (b + a)) := by ring
    have hPowLe : a ^ 15 ≤ b ^ 15 := pow_le_pow_of_le_pos (le_of_lt ha_pos) (le_of_lt hab) 15
    have hb_gt_M : M < b := by
      have : M < a := by norm_num [M, a]
      linarith
    have hT1 : 0 ≤ (b ^ 15 - a ^ 15) * ((b - M) * (b + M)) :=
      mul_nonneg (by linarith) (le_of_lt (mul_pos (by linarith) (by linarith)))
    have hT2 : 0 < a ^ 15 * ((b - a) * (b + a)) :=
      mul_pos (pow_pos_of_pos ha_pos 15) (mul_pos (by linarith) (by linarith))
    have hNumNat :
        (10000 : ℕ) ^ 17 + (10000 : ℕ) ^ 2 * (11099 : ℕ) ^ 15 < (11099 : ℕ) ^ 17 := by
      norm_num
    have hNumCast :
        ((10000 : ℕ) ^ 17 + (10000 : ℕ) ^ 2 * (11099 : ℕ) ^ 15 : R) < ((11099 : ℕ) ^ 17 : R) := by
      simpa only [Nat.cast_add, Nat.cast_mul, Nat.cast_pow, Nat.cast_ofNat] using
        nat_cast_lt_ring (R := R) hNumNat
    have hNum : M ^ 17 < a ^ 17 - M ^ 2 * a ^ 15 := by
      have h' : M ^ 17 + M ^ 2 * a ^ 15 < a ^ 17 := by
        simpa only [a, M, Nat.cast_ofNat] using hNumCast
      linarith
    have hGt : (10000 : R) ^ 17 < (10000 : R) ^ 17 * (q ^ 17 - q ^ 15) := by
      rw [hScaled]
      change M ^ 17 < b ^ 17 - M ^ 2 * b ^ 15
      linarith
    by_contra hge
    push_neg at hge
    change 0 ≤ 1 - (q ^ 17 - q ^ 15) at hge
    have : (10000 : R) ^ 17 * (q ^ 17 - q ^ 15) ≤ (10000 : R) ^ 17 := by
      have h1 : (10000 : R) ^ 17 * (q ^ 17 - q ^ 15) ≤ (10000 : R) ^ 17 * 1 :=
        mul_le_mul_of_nonneg_left (by linarith) (le_of_lt hMpos)
      linarith
    linarith
  exact ⟨h15_lt_14, h14_lt_13, hD15_pos, lt_trans hD15_pos h15_lt_14,
    lt_trans (lt_trans hD15_pos h15_lt_14) h14_lt_13, hD16_neg⟩

/-- **Theorem 8 (Option-A `M_{4C} := M_U > M_R` Gauge Consistency vs Low-`M_{4C}` Obstruction):**
1. Option A (`M_Z < M_R < M_U` with `M_{4C} := M_U`) satisfies `SU(4)_C sup U(1)_{B-L}`
   (`M_R <= M_{4C}`).
2. Conversely, any geometric-mean `M_{4C}^2 = M_Z M_R` with `0 < M_Z < M_R` and `0 < M_{4C}`
   forces `M_{4C} < M_R`, violating `M_R <= M_{4C}`. -/
theorem option_a_gauge_hierarchy_vs_low_m4c
    (MZ MR MU M4Clow : R)
    (hMZ : 0 < MZ) (hZltR : MZ < MR) (hRltU : MR < MU)
    (hM4Cpos : 0 < M4Clow) (hGeom : M4Clow ^ 2 = MZ * MR) :
    MR ≤ MU ∧ M4Clow < MR ∧ ¬ (MR ≤ M4Clow) := by
  have hMR_pos : 0 < MR := lt_trans hMZ hZltR
  have hLt : M4Clow < MR := by
    by_contra hge
    push_neg at hge
    have hsq : MR ^ 2 ≤ M4Clow ^ 2 := by
      have h1 : MR * MR ≤ MR * M4Clow := mul_le_mul_of_nonneg_left hge (le_of_lt hMR_pos)
      have h2 : MR * M4Clow ≤ M4Clow * M4Clow :=
        mul_le_mul_of_nonneg_right hge (le_of_lt hM4Cpos)
      have : MR ^ 2 = MR * MR := by ring
      have : M4Clow ^ 2 = M4Clow * M4Clow := by ring
      linarith
    have hstrict : MZ * MR < MR ^ 2 := by
      have : MR ^ 2 - MZ * MR = (MR - MZ) * MR := by ring
      have : 0 < (MR - MZ) * MR := mul_pos (by linarith) hMR_pos
      linarith
    linarith
  exact ⟨le_of_lt hRltU, hLt, not_le_of_gt hLt⟩

end Section3N70CeilingAndOptionAHierarchy

section Section4HonestBoundaryAndMasterCapstone

/-- Honest `§3b-cond` UV boundary premise for `F6` under Option A (`M_{4C} := M_U > M_R`).
Zero global instances; explicitly packages the remaining open UV premises of `F6`:
1. Unified gauge coupling `g_U > 0` (`alpha_U^{-1}` UV threshold),
2. `SU(4)_C` Clebsch-Gordan `b - tau` ratio `c_btau` (`1` minimal vs Georgi-Jarlskog),
3. Dirac neutrino Yukawa normalization `y_nu(M_R)` (unsuppressed `y_t` vs `h_0^2 / [3]_q`),
4. `d = 5` `chi_R` Majorana mediator coupling `c_5 > 0` and scale `Lambda_med > 0`. -/
structure F6OptionASeesawPremise (R : Type*) [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] where
  q : R
  p : R
  gU : R
  cBtau : R
  c5 : R
  v : R
  MZ : R
  MR : R
  MU : R
  LamMed : R
  MN3 : R
  M1 : R
  ynu : R
  mnu3 : R
  rInv : R
  dm31 : R
  dm21 : R
  piVal : R
  eps : R
  etaB : R
  hqp : q * p = 1
  hlo : (11099 : R) < 10000 * q
  hhi : 1000000 * q < (1109979 : R)
  hgU : 0 < gU
  hcBtau : 0 < cBtau
  hc5 : 0 < c5
  hv : 0 < v
  hMZ : 0 < MZ
  hZltR : MZ < MR
  hRltU : MR < MU
  hLam : 0 < LamMed
  hMN3 : 0 < MN3
  hSeesaw : 2 * MN3 * mnu3 = v ^ 2 * ynu ^ 2
  hDouble : LamMed * MN3 = c5 * MR ^ 2
  hF3 : (qInt2 q p) ^ 2 * rInv = 16 * (heckeH0 q p) ^ 2
  hSplit : dm21 = rInv ^ 2 * dm31
  hDI : 8 * piVal * v ^ 2 * eps = 3 * M1 * mnu3
  hSph : 371063 * etaB = 3612 * eps

/-- Non-vacuity witness for `F6OptionASeesawPremise` over any strictly ordered commutative ring
with an element `q` in the `q_0` rational bracket and inverse `p` (zero global instances). -/
theorem f6OptionASeesawPremise_nonempty
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (q p inv2 inv371063 inv8 : R)
    (hqp : q * p = 1)
    (hlo : (11099 : R) < 10000 * q)
    (hhi : 1000000 * q < (1109979 : R))
    (h2 : 2 * inv2 = 1)
    (h8 : 8 * inv8 = 1)
    (h37 : 371063 * inv371063 = 1)
    (invQ2Sq : R) (hq2 : (qInt2 q p) ^ 2 * invQ2Sq = 1) :
    Nonempty (F6OptionASeesawPremise R) := by
  refine ⟨{
    q := q
    p := p
    gU := 1
    cBtau := 1
    c5 := 1
    v := 1
    MZ := 1
    MR := 2
    MU := 4
    LamMed := 4
    MN3 := 1
    M1 := 1
    ynu := 1
    mnu3 := inv2
    rInv := 16 * (heckeH0 q p) ^ 2 * invQ2Sq
    dm31 := 1
    dm21 := (16 * (heckeH0 q p) ^ 2 * invQ2Sq) ^ 2
    piVal := 1
    eps := 3 * inv2 * inv8
    etaB := 3612 * (3 * inv2 * inv8) * inv371063
    hqp := hqp
    hlo := hlo
    hhi := hhi
    hgU := by norm_num
    hcBtau := by norm_num
    hc5 := by norm_num
    hv := by norm_num
    hMZ := by norm_num
    hZltR := by norm_num
    hRltU := by norm_num
    hLam := by norm_num
    hMN3 := by norm_num
    hSeesaw := by
      calc
        2 * 1 * inv2 = 2 * inv2 := by ring
        _ = 1 := h2
        _ = 1 ^ 2 * 1 ^ 2 := by ring
    hDouble := by norm_num
    hF3 := by
      calc
        (qInt2 q p) ^ 2 * (16 * (heckeH0 q p) ^ 2 * invQ2Sq) =
            ((qInt2 q p) ^ 2 * invQ2Sq) * (16 * (heckeH0 q p) ^ 2) := by ring
        _ = 1 * (16 * (heckeH0 q p) ^ 2) := by rw [hq2]
        _ = 16 * (heckeH0 q p) ^ 2 := by ring
    hSplit := by ring
    hDI := by
      calc
        8 * 1 * 1 ^ 2 * (3 * inv2 * inv8) = (8 * inv8) * (3 * inv2) := by ring
        _ = 1 * (3 * inv2) := by rw [h8]
        _ = 3 * 1 * inv2 := by ring
    hSph := by
      calc
        371063 * (3612 * (3 * inv2 * inv8) * inv371063) =
            (371063 * inv371063) * (3612 * (3 * inv2 * inv8)) := by ring
        _ = 1 * (3612 * (3 * inv2 * inv8)) := by rw [h37]
        _ = 3612 * (3 * inv2 * inv8) := by ring
  }⟩

/-- **Theorem 9 (Master `F6` Option-A Seesaw & Pati-Salam Unification Bridge):**
Unifies all four pillars for any witness of `F6OptionASeesawPremise R`:
1. `y_nu = y_t` Pendleton-Ross sign flip (`-3 g_U^2 < 0 < +g_U^2`),
2. Option-A `b - tau` QCD splitting (`-24 g_U^2 < 0`),
3. `d = 5` `chi_R` double-seesaw, `F3` squared splitting, and `v^2`-free leptogenesis lock,
4. `N70` Bring contraction-disk pole wall `D_13 > D_14 > D_15 > 0 > D_16` and Option-A
   gauge hierarchy `M_R <= M_U`. -/
theorem f6_option_a_seesaw_and_yukawa_master_bridge
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (P : F6OptionASeesawPremise R) (yt yb : R) :
    lrGammaRatioYtG34 P.gU 0 0 P.gU P.gU P.gU < 0 ∧
    0 < lrGammaRatioYtG34 P.gU P.gU 0 P.gU P.gU P.gU ∧
    lrGammaYb4 yb yb yt P.gU P.gU P.gU - lrGammaYtau4 yb yb yt P.gU P.gU < 0 ∧
    4 * P.c5 ^ 2 * P.MR ^ 4 * P.mnu3 ^ 2 = P.LamMed ^ 2 * P.v ^ 4 * P.ynu ^ 4 ∧
    (qInt2 P.q P.p) ^ 4 * P.dm21 = 256 * (heckeH0 P.q P.p) ^ 4 * P.dm31 ∧
    5937008 * P.piVal * P.MN3 * P.etaB = 10836 * P.M1 * P.ynu ^ 2 ∧
    0 < bringDiskDenom P.q P.p 15 ∧
    bringDiskDenom P.q P.p 16 < 0 ∧
    P.MR ≤ P.MU := by
  have h1 := patisalam_option_a_ynu_fixed_point_flip P.gU P.hgU
  have h3 := option_a_qcd_b_tau_splitting_sign yt yb P.gU P.hgU
  have h4 := f6_seesaw_and_d5_double_seesaw_locks P.MR P.MN3 P.LamMed P.c5 P.v P.ynu P.mnu3
    P.MZ (1 : R) P.hSeesaw P.hDouble
  have h5 := f6_f3_neutrino_splitting_and_leptogenesis_cancellation P.q P.p P.rInv P.dm31 P.dm21
    P.M1 P.MN3 P.mnu3 P.v P.ynu P.piVal P.eps P.etaB P.hv P.hF3 P.hSplit P.hSeesaw P.hDI P.hSph
  have h7 := n70_bring_pole_ceiling_k13_k14_k15_pos_k16_neg P.q P.p P.hqp P.hlo P.hhi
  exact ⟨h1.2.1, h1.2.2.2.1, h3.2.1, h4.2.2.1, h5.1, h5.2.2.1, h7.2.2.1, h7.2.2.2.2.2,
    le_of_lt P.hRltU⟩

end Section4HonestBoundaryAndMasterCapstone

end QOU.StandardModel.F6OptionASeesawAndYukawaUnificationBridge
