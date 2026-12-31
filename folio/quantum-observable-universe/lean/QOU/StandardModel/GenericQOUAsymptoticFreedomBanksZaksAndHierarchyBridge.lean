import Mathlib.Tactic.Ring
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum

/-!
# Track-2 Pillar 10: Generic-QOU `(r_V, N_g)` Asymptotic Freedom, 2-Loop Banks–Zaks Conformal Window, & Exponential Dimensional-Transmutation Hierarchy

Stage-`T2` pure algebraic formalization over any `[CommRing R]` / `[LinearOrder R] [IsStrictOrderedRing R]`
(zero global instances, generic-`(r_V, N_g)` first, SM `(3, 3)` and `SU(7)_dark` `(7, 0)` as corollaries,
`selected = "none"`, `fitted_parameters = 0`, `fake_retirements = 0`):

1. **Exact Generic-`(r_V, N_g)` 1-Loop & 2-Loop Caswell–Jones Beta Coefficients:**
   - Cleared 1-loop: `3 b_0(r_V, N_g) = 11 r_V - 4 N_g` (`n_f = 2 N_g` Dirac quarks per generation);
   - Cleared 2-loop: `3 r_V b_1(r_V, N_g) = 34 r_V^3 - 26 r_V^2 N_g + 6 N_g` (derived identically
     from `C_A = r_V`, `2 r_V C_F = r_V^2 - 1`, `2 T_F = 1`, `n_f = 2 N_g`);
   - Exact Asymptotic Freedom window `b_0 > 0 ↔ 4 N_g < 11 r_V` and strict Landau-pole boundary
     `4 N_g ≥ 11 r_V` across `r_V ∈ {2, 3, 5, 7}`.
2. **Exact 2-Loop Banks–Zaks Conformal Window (`b_0 > 0 ∧ b_1 < 0`):**
   - Exact sign-flip threshold `34 r_V^3 < (26 r_V^2 - 6) N_g` creating a positive IR fixed point
     `α_* = -4π b_0 / b_1 > 0` that destroys chiral symmetry breaking and confinement;
   - Complete integer phase table for `r_V ∈ {2, 3, 5, 7}`:
     - `r_V = 2`: confining `N_g ∈ {0..2}`, Banks–Zaks `N_g ∈ {3..5}`, Landau pole `N_g ≥ 6`;
     - `r_V = 3`: confining `N_g ∈ {0..4}`, Banks–Zaks `N_g ∈ {5..8}`, Landau pole `N_g ≥ 9`;
     - `r_V = 5`: confining `N_g ∈ {0..6}`, Banks–Zaks `N_g ∈ {7..13}`, Landau pole `N_g ≥ 14`;
     - `r_V = 7`: confining `N_g ∈ {0..9}`, Banks–Zaks `N_g ∈ {10..19}`, Landau pole `N_g ≥ 20`.
3. **Exact Dimensional-Transmutation Log-Hierarchy Ratio & `SU(7)_dark` Coupling Obstruction:**
   - Proves exact cleared ratio `b0_1 * L_1 = b0_2 * L_2` at unified `α_UV` (`11 L_dark = 3 L_QCD`
     for pure-glue `SU(7)_dark` vs SM `SU(3)`), proves `3 invAlpha_dark = 11 invAlpha_QCD` is
     required for equal-scale confinement (`L_dark = L_QCD`), and proves that NO confining
     `SU(7)` theory (`0 ≤ N_g ≤ 9`) can lower `b_0` to QCD's `b_0 = 7` without entering the
     `N_g ≥ 10` Banks–Zaks conformal window!
4. **Tier-2 Quarantine (`fake_retirements = 0`):**
   - `F26`'s remaining `O(2.61)` geometric prefactor normalization stays explicitly OPEN.
-/

namespace QOU.StandardModel.GenericQOUAsymptoticFreedomBanksZaksAndHierarchyBridge

/-! ### Section 1: Generic-`(r_V, N_g)` 1-Loop & 2-Loop Caswell–Jones Beta Coefficients -/

/-- Cleared 1-loop beta-function coefficient `3 b_0(r_V, N_g) = 11 r_V - 4 N_g`
    for `SU(r_V)` with `n_f = 2 N_g` fundamental Dirac fermions. -/
def threeB0 {R : Type*} [CommRing R] (rV Ng : R) : R :=
  11 * rV - 4 * Ng

/-- Cleared 2-loop Caswell–Jones beta-function coefficient
    `3 r_V b_1(r_V, N_g) = 34 r_V^3 - 26 r_V^2 N_g + 6 N_g`
    for `SU(r_V)` with `n_f = 2 N_g` fundamental Dirac fermions. -/
def threeRvB1 {R : Type*} [CommRing R] (rV Ng : R) : R :=
  34 * rV ^ 3 - 26 * rV ^ 2 * Ng + 6 * Ng

/-- Exact derivation of `3 r_V b_1(r_V, N_g)` from the Casimir invariants
    `C_A = r_V`, `2 r_V C_F = r_V^2 - 1`, `2 T_F = 1`, `n_f = 2 N_g`:
    `3 r_V * ((34/3) C_A^2 - ((20/3) C_A + 4 C_F) T_F n_f) = 34 r_V^3 - (20 r_V^2 + 6(r_V^2 - 1)) N_g`. -/
theorem caswell_jones_b1_from_casimirs {R : Type*} [CommRing R] (rV Ng : R) :
    34 * rV ^ 3 - (20 * rV ^ 2 + 6 * (rV ^ 2 - 1)) * Ng = threeRvB1 rV Ng := by
  unfold threeRvB1
  ring

/-- Exact Asymptotic Freedom window: `3 b_0(r_V, N_g) > 0 ↔ 4 N_g < 11 r_V`,
    and exact loss of asymptotic freedom (Landau pole / IR-free): `3 b_0 ≤ 0 ↔ 11 r_V ≤ 4 N_g`. -/
theorem asymptotic_freedom_iff {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] (rV Ng : R) :
    (0 < threeB0 rV Ng ↔ 4 * Ng < 11 * rV) ∧
    (threeB0 rV Ng ≤ 0 ↔ 11 * rV ≤ 4 * Ng) := by
  unfold threeB0
  constructor
  · constructor <;> intro h <;> linarith
  · constructor <;> intro h <;> linarith

/-- Strict monotonicity of `b_0(r_V, N_g)`: increasing color rank `r_V` increases `b_0`,
    while increasing generation count `N_g` screens the gauge coupling and decreases `b_0`. -/
theorem b0_strict_monotonicity {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] {r1 r2 Ng1 Ng2 : R}
    (hr : r1 < r2) (hNg : Ng1 < Ng2) :
    threeB0 r1 Ng1 < threeB0 r2 Ng1 ∧ threeB0 r1 Ng2 < threeB0 r1 Ng1 := by
  unfold threeB0
  constructor <;> linarith

/-- Exact integer Asymptotic Freedom ceilings (`N_g^{max}`) and Landau-pole onsets
    for `r_V ∈ {2, 3, 5, 7}` over `ℤ`. -/
theorem asymptotic_freedom_ceilings_r2_r3_r5_r7 :
    (0 < threeB0 (2 : ℤ) 5 ∧ threeB0 (2 : ℤ) 6 < 0) ∧
    (0 < threeB0 (3 : ℤ) 8 ∧ threeB0 (3 : ℤ) 9 < 0) ∧
    (0 < threeB0 (5 : ℤ) 13 ∧ threeB0 (5 : ℤ) 14 < 0) ∧
    (0 < threeB0 (7 : ℤ) 19 ∧ threeB0 (7 : ℤ) 20 < 0) := by
  unfold threeB0
  norm_num

/-! ### Section 2: Exact 2-Loop Banks–Zaks Conformal Window (`b_0 > 0 ∧ b_1 < 0`) -/

/-- Exact 2-loop sign-flip threshold: `3 r_V b_1 < 0 ↔ 34 r_V^3 < (26 r_V^2 - 6) N_g`. -/
theorem banks_zaks_sign_flip_iff {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R] (rV Ng : R) :
    threeRvB1 rV Ng < 0 ↔ 34 * rV ^ 3 < (26 * rV ^ 2 - 6) * Ng := by
  unfold threeRvB1
  constructor <;> intro h <;> linarith

/-- Cleared Banks–Zaks IR fixed-point positivity:
    from `(-b1) * alphaStar = 4 * pi * b0`, whenever `0 < b0`, `b1 < 0`, and `0 < pi`,
    the IR conformal fixed-point coupling is strictly positive (`0 < alphaStar`). -/
theorem banks_zaks_fixed_point_pos {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {b0 b1 pi alphaStar : R}
    (hb0 : 0 < b0) (hb1 : b1 < 0) (hpi : 0 < pi)
    (hfp : (-b1) * alphaStar = 4 * pi * b0) :
    0 < alphaStar := by
  have hneg_b1_pos : 0 < -b1 := by linarith
  have hrhs_pos : 0 < 4 * pi * b0 := by
    have h1 : 0 < 4 * pi := by linarith
    exact mul_pos h1 hb0
  have hprod_pos : 0 < (-b1) * alphaStar := by rw [hfp]; exact hrhs_pos
  nlinarith

/-- Complete integer 2-loop phase-diagram boundary theorem over `ℤ` for `r_V ∈ {2, 3, 5, 7}`:
    - `r_V = 2`: confining `N_g ≤ 2` (`b_1 > 0`), Banks–Zaks `N_g ∈ {3, 4, 5}`, Landau `N_g ≥ 6`;
    - `r_V = 3`: confining `N_g ≤ 4` (`b_1 > 0`), Banks–Zaks `N_g ∈ {5, 6, 7, 8}`, Landau `N_g ≥ 9`;
    - `r_V = 5`: confining `N_g ≤ 6` (`b_1 > 0`), Banks–Zaks `N_g ∈ {7..13}`, Landau `N_g ≥ 14`;
    - `r_V = 7`: confining `N_g ≤ 9` (`b_1 > 0`), Banks–Zaks `N_g ∈ {10..19}`, Landau `N_g ≥ 20`. -/
theorem banks_zaks_phase_boundaries_r2_r3_r5_r7 :
    (0 < threeRvB1 (2 : ℤ) 2 ∧ threeRvB1 (2 : ℤ) 3 < 0) ∧
    (0 < threeRvB1 (3 : ℤ) 4 ∧ threeRvB1 (3 : ℤ) 5 < 0) ∧
    (0 < threeRvB1 (5 : ℤ) 6 ∧ threeRvB1 (5 : ℤ) 7 < 0) ∧
    (0 < threeRvB1 (7 : ℤ) 9 ∧ threeRvB1 (7 : ℤ) 10 < 0) := by
  unfold threeRvB1
  norm_num

/-- Exact SM `(r_V = 3, N_g = 3)` and pure-glue `SU(7)_dark` `(r_V = 7, N_g = 0)` beta coefficients:
    - SM: `3 b_0 = 21` (`b_0 = 7`), `3 * 3 * b_1 = 234` (`b_1 = 26`);
    - `SU(7)_dark`: `3 b_0 = 77` (`b_0 = 77/3`), `3 * 7 * b_1 = 11662 = 7 * 1666` (`b_1 = 1666/3`). -/
theorem sm_and_su7_dark_exact_coefficients :
    threeB0 (3 : ℤ) 3 = 21 ∧
    threeRvB1 (3 : ℤ) 3 = 9 * 26 ∧
    threeB0 (7 : ℤ) 0 = 77 ∧
    threeRvB1 (7 : ℤ) 0 = 7 * 1666 := by
  unfold threeB0 threeRvB1
  norm_num

/-! ### Section 3: Exact Dimensional-Transmutation Log-Hierarchy Ratio & `SU(7)_dark` Obstruction -/

/-- Exact 1-loop dimensional-transmutation cross-ratio between two asymptotically free gauge
    sectors sharing a unified UV coupling `α_UV` at scale `M_UV`:
    if `b0_1 * α_UV * L_1 = 2π` and `b0_2 * α_UV * L_2 = 2π` (with `L_i = ln(M_UV / Λ_i)`),
    then `b0_1 * L_1 = b0_2 * L_2` (independent of `α_UV` and `2π`!), and strictly
    `0 < b0_1 < b0_2 → L_2 < L_1` (the larger-`b_0` sector confines exponentially higher!). -/
theorem one_loop_log_hierarchy_ratio_cleared {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {b0_1 b0_2 alphaUV pi L1 L2 : R}
    (hb1 : 0 < b0_1) (hb12 : b0_1 < b0_2)
    (halpha : 0 < alphaUV) (hpi : 0 < pi)
    (hL1 : b0_1 * alphaUV * L1 = 2 * pi)
    (hL2 : b0_2 * alphaUV * L2 = 2 * pi) :
    b0_1 * L1 = b0_2 * L2 ∧ L2 < L1 := by
  have hprod : alphaUV * (b0_1 * L1 - b0_2 * L2) = 0 := by
    linear_combination hL1 - hL2
  have heq : b0_1 * L1 = b0_2 * L2 := by
    rcases mul_eq_zero.mp hprod with ha | hd
    · linarith
    · linarith
  have hL2_pos : 0 < L2 := by
    have hb2 : 0 < b0_2 := lt_trans hb1 hb12
    have hcoeff : 0 < b0_2 * alphaUV := mul_pos hb2 halpha
    have hrhs : 0 < 2 * pi := by linarith
    nlinarith
  have hdiff : b0_1 * (L1 - L2) = (b0_2 - b0_1) * L2 := by
    linear_combination heq
  have hrhs_pos : 0 < (b0_2 - b0_1) * L2 := mul_pos (by linarith) hL2_pos
  have hL1_gt_L2 : L2 < L1 := by nlinarith
  exact ⟨heq, hL1_gt_L2⟩

/-- Exact `SU(7)_dark` (`3 b_0 = 77`) vs SM QCD (`3 b_0 = 21`) hierarchy lock:
    1. At equal UV coupling (`77 L_dark = 21 L_QCD`), `11 L_dark = 3 L_QCD` (`L_dark = (3/11) L_QCD`);
    2. For equal confinement scales (`L_dark = L_QCD > 0`), the inverse UV couplings MUST satisfy
       `3 invAlpha_dark = 11 invAlpha_QCD` (`α_{SU(7)}^{-1} = (11/3) α_QCD^{-1}`)! -/
theorem su7_dark_vs_qcd_hierarchy_and_coupling_lock {R : Type*} [CommRing R]
    [LinearOrder R] [IsStrictOrderedRing R]
    {Ldark Lqcd invAlphaDark invAlphaQcd pi : R}
    (hEqualAlpha : 77 * Ldark = 21 * Lqcd)
    (hDarkScale : 77 * Lqcd = 6 * pi * invAlphaDark)
    (hQcdScale : 21 * Lqcd = 6 * pi * invAlphaQcd)
    (hpi : 0 < pi) :
    11 * Ldark = 3 * Lqcd ∧ 3 * invAlphaDark = 11 * invAlphaQcd := by
  constructor
  · have h7 : 7 * (11 * Ldark - 3 * Lqcd) = 0 := by linear_combination hEqualAlpha
    linarith
  · have h2pi : 6 * pi * (3 * invAlphaDark - 11 * invAlphaQcd) = 0 := by
      linear_combination 11 * hQcdScale - 3 * hDarkScale
    have h6pi : 0 < 6 * pi := by linarith
    rcases mul_eq_zero.mp h2pi with hz | hdiff
    · linarith
    · linarith

/-- **Exact `SU(7)_dark` Confining-Window `b_0` Obstruction over `ℤ`:**
    For EVERY confining `SU(7)` theory (`0 ≤ N_g ≤ 9`, outside the `N_g ≥ 10` Banks–Zaks window),
    `threeB0 7 N_g ≥ 41 > 21 = threeB0 3 3`! Proves algebraically that adding dark quarks to
    `SU(7)` CANNOT lower `b_0` down to QCD's `b_0 = 7` without destroying confinement! -/
theorem su7_confining_cannot_match_qcd_b0 (Ng : ℤ) (hNg : Ng ≤ 9) :
    41 ≤ threeB0 (7 : ℤ) Ng ∧ threeB0 (3 : ℤ) 3 < threeB0 (7 : ℤ) Ng := by
  unfold threeB0
  constructor <;> linarith

/-! ### Section 4: Bundled Zero-Global-Instance Structure (`F26` Quarantine) & `ℤ` Model -/

/-- Bundled Stage-`T2` generic-QOU confinement phase & hierarchy record (zero global instances).
    Explicitly quarantines `F26`'s remaining `O(2.61)` geometric prefactor normalization
    (`fake_retirements = 0`). -/
structure GenericQOUConfinementSystem (R : Type*) [CommRing R] where
  rV : R
  Ng : R
  three_b0 : R
  three_rV_b1 : R
  h_b0 : three_b0 = threeB0 rV Ng
  h_b1 : three_rV_b1 = threeRvB1 rV Ng
  f26_geometric_prefactor_open : Prop

/-- Derived bundled identity: every `GenericQOUConfinementSystem` obeys the exact Casimir
    decomposition of `3 r_V b_1`. -/
theorem GenericQOUConfinementSystem.casimir_lock
    {R : Type*} [CommRing R] (S : GenericQOUConfinementSystem R) :
    S.three_rV_b1 = 34 * S.rV ^ 3 - (20 * S.rV ^ 2 + 6 * (S.rV ^ 2 - 1)) * S.Ng := by
  rw [S.h_b1, caswell_jones_b1_from_casimirs]

/-- Concrete non-vacuous `ℤ` model realizing SM `(r_V = 3, N_g = 3)` (`3 b_0 = 21`, `9 b_1 = 234`). -/
def smConfinement_int_model : GenericQOUConfinementSystem ℤ where
  rV := 3
  Ng := 3
  three_b0 := 21
  three_rV_b1 := 234
  h_b0 := by unfold threeB0; norm_num
  h_b1 := by unfold threeRvB1; norm_num
  f26_geometric_prefactor_open := True

/-- Concrete non-vacuous `ℤ` model realizing pure-glue `SU(7)_dark` `(r_V = 7, N_g = 0)`
    (`3 b_0 = 77`, `21 b_1 = 11662`). -/
def su7DarkConfinement_int_model : GenericQOUConfinementSystem ℤ where
  rV := 7
  Ng := 0
  three_b0 := 77
  three_rV_b1 := 11662
  h_b0 := by unfold threeB0; norm_num
  h_b1 := by unfold threeRvB1; norm_num
  f26_geometric_prefactor_open := True

/-- **Bundled Ring-First Package Theorem:** Unites all unconditional Stage-`T2`
generic-`(r_V, N_g)` asymptotic freedom, two-loop Caswell–Jones Banks–Zaks conformal-window,
and dimensional-transmutation hierarchy theorems over any strictly ordered commutative ring
`[CommRing R] [LinearOrder R] [IsStrictOrderedRing R]` (`0 sorry`, zero `[Field]` or `Matrix`
binders):
1. Cleared Caswell–Jones Casimir decomposition, asymptotic-freedom / Landau-pole equivalence,
   strict monotonicity in `(r_V, N_g)`, and exact integer asymptotic-freedom ceilings for
   `r_V ∈ {2, 3, 5, 7}`;
2. Exact two-loop Banks–Zaks sign-flip threshold, IR fixed-point positivity (`0 < α_*`),
   exact integer phase boundaries for `r_V ∈ {2, 3, 5, 7}`, and exact SM `(3, 3)` /
   pure-glue `SU(7)_dark` `(7, 0)` beta coefficients;
3. Cleared one-loop log-hierarchy cross-ratio (`b0_1 L_1 = b0_2 L_2`, `L_2 < L_1`),
   exact `SU(7)_dark` vs. QCD coupling/hierarchy lock (`11 L_dark = 3 L_QCD`,
   `3 α_dark^{-1} = 11 α_QCD^{-1}`), and the `SU(7)` confining-window obstruction
   (`41 ≤ threeB0 7 N_g` and `threeB0 3 3 < threeB0 7 N_g` for all `N_g ≤ 9`). -/
theorem generic_qou_asymptotic_freedom_banks_zaks_and_hierarchy_package
    {R : Type*} [CommRing R] [LinearOrder R] [IsStrictOrderedRing R] :
    ((∀ rV Ng : R, 34 * rV ^ 3 - (20 * rV ^ 2 + 6 * (rV ^ 2 - 1)) * Ng = threeRvB1 rV Ng)
      ∧ (∀ rV Ng : R,
        (0 < threeB0 rV Ng ↔ 4 * Ng < 11 * rV) ∧
        (threeB0 rV Ng ≤ 0 ↔ 11 * rV ≤ 4 * Ng))
      ∧ (∀ r1 r2 Ng1 Ng2 : R, r1 < r2 → Ng1 < Ng2 →
        threeB0 r1 Ng1 < threeB0 r2 Ng1 ∧ threeB0 r1 Ng2 < threeB0 r1 Ng1)
      ∧ ((0 < threeB0 (2 : ℤ) 5 ∧ threeB0 (2 : ℤ) 6 < 0) ∧
        (0 < threeB0 (3 : ℤ) 8 ∧ threeB0 (3 : ℤ) 9 < 0) ∧
        (0 < threeB0 (5 : ℤ) 13 ∧ threeB0 (5 : ℤ) 14 < 0) ∧
        (0 < threeB0 (7 : ℤ) 19 ∧ threeB0 (7 : ℤ) 20 < 0)))
    ∧ ((∀ rV Ng : R, threeRvB1 rV Ng < 0 ↔ 34 * rV ^ 3 < (26 * rV ^ 2 - 6) * Ng)
      ∧ (∀ b0 b1 pi alphaStar : R,
        0 < b0 → b1 < 0 → 0 < pi → (-b1) * alphaStar = 4 * pi * b0 → 0 < alphaStar)
      ∧ ((0 < threeRvB1 (2 : ℤ) 2 ∧ threeRvB1 (2 : ℤ) 3 < 0) ∧
        (0 < threeRvB1 (3 : ℤ) 4 ∧ threeRvB1 (3 : ℤ) 5 < 0) ∧
        (0 < threeRvB1 (5 : ℤ) 6 ∧ threeRvB1 (5 : ℤ) 7 < 0) ∧
        (0 < threeRvB1 (7 : ℤ) 9 ∧ threeRvB1 (7 : ℤ) 10 < 0))
      ∧ (threeB0 (3 : ℤ) 3 = 21 ∧
        threeRvB1 (3 : ℤ) 3 = 9 * 26 ∧
        threeB0 (7 : ℤ) 0 = 77 ∧
        threeRvB1 (7 : ℤ) 0 = 7 * 1666))
    ∧ ((∀ b0_1 b0_2 alphaUV pi L1 L2 : R,
        0 < b0_1 → b0_1 < b0_2 → 0 < alphaUV → 0 < pi →
        b0_1 * alphaUV * L1 = 2 * pi → b0_2 * alphaUV * L2 = 2 * pi →
        b0_1 * L1 = b0_2 * L2 ∧ L2 < L1)
      ∧ (∀ Ldark Lqcd invAlphaDark invAlphaQcd pi : R,
        77 * Ldark = 21 * Lqcd →
        77 * Lqcd = 6 * pi * invAlphaDark →
        21 * Lqcd = 6 * pi * invAlphaQcd →
        0 < pi →
        11 * Ldark = 3 * Lqcd ∧ 3 * invAlphaDark = 11 * invAlphaQcd)
      ∧ (∀ Ng : ℤ, Ng ≤ 9 →
        41 ≤ threeB0 (7 : ℤ) Ng ∧ threeB0 (3 : ℤ) 3 < threeB0 (7 : ℤ) Ng)) := by
  exact ⟨⟨caswell_jones_b1_from_casimirs,
      asymptotic_freedom_iff,
      fun _ _ _ _ hr hNg => b0_strict_monotonicity hr hNg,
      asymptotic_freedom_ceilings_r2_r3_r5_r7⟩,
    ⟨banks_zaks_sign_flip_iff,
      fun _ _ _ _ hb0 hb1 hpi hfp => banks_zaks_fixed_point_pos hb0 hb1 hpi hfp,
      banks_zaks_phase_boundaries_r2_r3_r5_r7,
      sm_and_su7_dark_exact_coefficients⟩,
    ⟨fun _ _ _ _ _ _ hb1 hb12 halpha hpi hL1 hL2 =>
      one_loop_log_hierarchy_ratio_cleared hb1 hb12 halpha hpi hL1 hL2,
      fun _ _ _ _ _ hEq hDark hQcd hpi =>
      su7_dark_vs_qcd_hierarchy_and_coupling_lock hEq hDark hQcd hpi,
      su7_confining_cannot_match_qcd_b0⟩⟩

end QOU.StandardModel.GenericQOUAsymptoticFreedomBanksZaksAndHierarchyBridge
