/-
  QOU/StandardModel/SirlinDeltaRVeltmanTopScreeningAndMWBridge.lean
  ------------------------------------------------------------------
  Lean Wave 37 — Electroweak Precision Delta_r (Sirlin Master Relation),
  Veltman Top-Bottom Quadratic Screening (Delta_rho), On-Shell Weinberg
  Discriminant, Exact 3-Tier M_W Radiative Sandwich (M_W^QED < M_W^phys < M_W^tree),
  Higgs Logarithmic Screening Antitonicity, and On-Shell vs Effective Mixing-Angle Shift.

  Pure Stage-T2 module over arbitrary `[CommRing R]` and
  `[LinearOrder R] [IsStrictOrderedRing R]`:
    - 0 sorry, 0 custom axioms
    - 0 real/complex/rational imports, 0 `[Field]`, 0 Matrix, 0 Classical
    - 0 measured numerical values in theorem statements
-/

import Mathlib.Algebra.Order.Ring.Defs
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

namespace QOU.StandardModel.SirlinDeltaRVeltmanTopScreeningAndMWBridge

/-! ## Section 1: Sirlin On-Shell Master Identity & Weinberg Discriminant -/

/-- Exact Sirlin on-shell master relation in Weinberg-angle form:
given `MW2 * (MZ2 - MW2) * (1 - dr) = A0sq * MZ2`, `MZ2 * cW2 = MW2`, `cW2 + sW2 = 1`,
and `MZ2 ≠ 0`:
  1. `cW2 * sW2 * (1 - dr) * MZ2 = A0sq`
  2. `(cW2 - sW2)^2 * (1 - dr) * MZ2 = (1 - dr) * MZ2 - 4 * A0sq`
  3. Whenever `0 < 1 - dr` and `0 < MZ2`, `4 * A0sq <= (1 - dr) * MZ2`, with strict
     inequality if and only if `cW2 ≠ sW2` (`2 * MW2 ≠ MZ2`). -/
theorem sirlin_weinberg_discriminant_identity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (MW2 MZ2 A0sq dr cW2 sW2 : R)
    (hMZ : 0 < MZ2) (hdr : dr < 1)
    (hSir : MW2 * (MZ2 - MW2) * (1 - dr) = A0sq * MZ2)
    (hcW : MZ2 * cW2 = MW2) (hsum : cW2 + sW2 = 1) :
    cW2 * sW2 * (1 - dr) * MZ2 = A0sq ∧
    (cW2 - sW2) ^ 2 * (1 - dr) * MZ2 = (1 - dr) * MZ2 - 4 * A0sq ∧
    4 * A0sq ≤ (1 - dr) * MZ2 ∧
    (4 * A0sq < (1 - dr) * MZ2 ↔ cW2 ≠ sW2) := by
  have h1 : MZ2 * (cW2 * sW2 * (1 - dr) * MZ2 - A0sq) = 0 := by
    have hsW : MZ2 * sW2 = MZ2 - MW2 := by linear_combination MZ2 * hsum - hcW
    have hprod : (MZ2 * cW2) * (MZ2 * sW2) * (1 - dr) = MW2 * (MZ2 - MW2) * (1 - dr) := by
      rw [hcW, hsW]
    linear_combination hprod + hSir
  have hcs : cW2 * sW2 * (1 - dr) * MZ2 = A0sq :=
    sub_eq_zero.mp ((mul_eq_zero.mp h1).resolve_left (ne_of_gt hMZ))
  have hdisc : (cW2 - sW2) ^ 2 * (1 - dr) * MZ2 = (1 - dr) * MZ2 - 4 * A0sq := by
    have hsq : (cW2 - sW2) ^ 2 = (cW2 + sW2) ^ 2 - 4 * cW2 * sW2 := by ring
    rw [hsq, hsum]
    linear_combination -4 * hcs
  have hfac_pos : 0 < (1 - dr) * MZ2 := mul_pos (sub_pos.mpr hdr) hMZ
  have hsq_nn : 0 ≤ (cW2 - sW2) ^ 2 := sq_nonneg (cW2 - sW2)
  have hlhs_nn : 0 ≤ (cW2 - sW2) ^ 2 * ((1 - dr) * MZ2) := mul_nonneg hsq_nn (le_of_lt hfac_pos)
  have hrew : (cW2 - sW2) ^ 2 * (1 - dr) * MZ2 = (cW2 - sW2) ^ 2 * ((1 - dr) * MZ2) := by ring
  refine ⟨hcs, hdisc, by linarith, ?_⟩
  constructor
  · intro hlt heq
    have h0 : (cW2 - sW2) ^ 2 * (1 - dr) * MZ2 = 0 := by
      rw [heq]; ring
    linarith
  · intro hne
    have hdne : cW2 - sW2 ≠ 0 := sub_ne_zero.mpr hne
    have hsq_pos : 0 < (cW2 - sW2) ^ 2 := by
      rcases lt_or_gt_of_ne hdne with hlt | hgt
      · rw [sq]; exact mul_pos_of_neg_of_neg hlt hlt
      · rw [sq]; exact mul_pos hgt hgt
    have hpos : 0 < (cW2 - sW2) ^ 2 * ((1 - dr) * MZ2) := mul_pos hsq_pos hfac_pos
    linarith

/-- Exact cleared Sirlin finite-difference identity comparing two radiative shifts
`dr1, dr2`: `(1 - dr1) * (1 - dr2) * (MW1_sq - MW2_sq) * (MW1_sq + MW2_sq - MZ2) = A0sq * MZ2 * (dr2 - dr1)`. -/
theorem sirlin_finite_difference_identity {R : Type*} [CommRing R]
    (MW1_sq MW2_sq MZ2 A0sq dr1 dr2 : R)
    (h1 : MW1_sq * (MZ2 - MW1_sq) * (1 - dr1) = A0sq * MZ2)
    (h2 : MW2_sq * (MZ2 - MW2_sq) * (1 - dr2) = A0sq * MZ2) :
    (1 - dr1) * (1 - dr2) * (MW1_sq - MW2_sq) * (MW1_sq + MW2_sq - MZ2) =
      A0sq * MZ2 * (dr2 - dr1) := by
  linear_combination (1 - dr1) * h2 - (1 - dr2) * h1

/-- Strict antitonicity of physical upper-branch `M_W(Delta_r)` (`MZ2 < 2 * MW^2`,
i.e. `sW2 < 1/2 < cW2`): strictly larger `Delta_r` strictly LOWERS `M_W^2` and `M_W`. -/
theorem sirlin_mw_strict_antitonicity {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (MW1 MW2 MZ2 A0sq dr1 dr2 : R)
    (hA0 : 0 < A0sq) (hMZ : 0 < MZ2)
    (hMW1 : 0 < MW1) (hMW2 : 0 < MW2)
    (hbr1 : MZ2 < 2 * MW1 ^ 2) (hbr2 : MZ2 < 2 * MW2 ^ 2)
    (hdrlt : dr1 < dr2) (hdr2 : dr2 < 1)
    (h1 : MW1 ^ 2 * (MZ2 - MW1 ^ 2) * (1 - dr1) = A0sq * MZ2)
    (h2 : MW2 ^ 2 * (MZ2 - MW2 ^ 2) * (1 - dr2) = A0sq * MZ2) :
    MW2 ^ 2 < MW1 ^ 2 ∧ MW2 < MW1 := by
  have hdiff := sirlin_finite_difference_identity (MW1 ^ 2) (MW2 ^ 2) MZ2 A0sq dr1 dr2 h1 h2
  have h1mdr1 : 0 < 1 - dr1 := by linarith
  have h1mdr2 : 0 < 1 - dr2 := by linarith
  have hsum_pos : 0 < MW1 ^ 2 + MW2 ^ 2 - MZ2 := by linarith
  have hfac_pos : 0 < (1 - dr1) * (1 - dr2) * (MW1 ^ 2 + MW2 ^ 2 - MZ2) :=
    mul_pos (mul_pos h1mdr1 h1mdr2) hsum_pos
  have hrhs_pos : 0 < A0sq * MZ2 * (dr2 - dr1) :=
    mul_pos (mul_pos hA0 hMZ) (sub_pos.mpr hdrlt)
  have hsq_lt : MW2 ^ 2 < MW1 ^ 2 := by
    by_contra hle
    push_neg at hle
    have hnp : ((1 - dr1) * (1 - dr2) * (MW1 ^ 2 + MW2 ^ 2 - MZ2)) * (MW1 ^ 2 - MW2 ^ 2) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hfac_pos) (sub_nonpos.mpr hle)
    have hrew : (1 - dr1) * (1 - dr2) * (MW1 ^ 2 - MW2 ^ 2) * (MW1 ^ 2 + MW2 ^ 2 - MZ2) =
        ((1 - dr1) * (1 - dr2) * (MW1 ^ 2 + MW2 ^ 2 - MZ2)) * (MW1 ^ 2 - MW2 ^ 2) := by ring
    linarith
  have hlin_lt : MW2 < MW1 := by
    by_contra hle
    push_neg at hle
    have hsq_ge : MW1 ^ 2 ≤ MW2 ^ 2 := by
      rw [sq, sq]; exact mul_le_mul hle hle (le_of_lt hMW1) (le_of_lt hMW2)
    linarith
  exact ⟨hsq_lt, hlin_lt⟩

/-- Exact 3-Tier `M_W` Radiative Sandwich Theorem:
whenever `0 = dr_tree < dr_phys < dr_QED < 1` (because Veltman top screening pulls
`dr_phys = dr_QED - (cW2/sW2) * drho + dr_rem` strictly below `dr_QED = Delta_alpha`
while remaining strictly positive), physical `M_W` is strictly sandwiched between
the QED-only undershoot and the Born tree-level overshoot:
  `MW_QED < MW_phys < MW_tree`. -/
theorem sirlin_three_tier_mw_sandwich {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (MW_tree MW_phys MW_QED MZ2 A0sq dr_phys dr_QED : R)
    (hA0 : 0 < A0sq) (hMZ : 0 < MZ2)
    (hMt : 0 < MW_tree) (hMp : 0 < MW_phys) (hMq : 0 < MW_QED)
    (hbt : MZ2 < 2 * MW_tree ^ 2) (hbp : MZ2 < 2 * MW_phys ^ 2) (hbq : MZ2 < 2 * MW_QED ^ 2)
    (hd0 : 0 < dr_phys) (hdpq : dr_phys < dr_QED) (hdq1 : dr_QED < 1)
    (ht : MW_tree ^ 2 * (MZ2 - MW_tree ^ 2) * (1 - 0) = A0sq * MZ2)
    (hp : MW_phys ^ 2 * (MZ2 - MW_phys ^ 2) * (1 - dr_phys) = A0sq * MZ2)
    (hq : MW_QED ^ 2 * (MZ2 - MW_QED ^ 2) * (1 - dr_QED) = A0sq * MZ2) :
    MW_QED < MW_phys ∧ MW_phys < MW_tree := by
  have h1 := (sirlin_mw_strict_antitonicity MW_tree MW_phys MZ2 A0sq 0 dr_phys
    hA0 hMZ hMt hMp hbt hbp hd0 (lt_trans hdpq hdq1) ht hp).2
  have h2 := (sirlin_mw_strict_antitonicity MW_phys MW_QED MZ2 A0sq dr_phys dr_QED
    hA0 hMZ hMp hMq hbp hbq hdpq hdq1 hp hq).2
  exact ⟨h2, h1⟩

/-! ## Section 2: Veltman `Delta_rho` Quadratic Top-Bottom Splitting Theorem -/

/-- Exact custodial-symmetry vanishing and massless-bottom quadratic limit of the
cleared Veltman doublet function `(x1 - x2) * F = (x1^2 - x2^2) - 2 * x1 * x2 * L`:
  1. At `x2 = 0` (`m_b = 0`) with `x1 ≠ 0`: `F = x1` (exact Veltman `m_t^2` scaling).
  2. At custodial degeneracy `x1 = x2` (`m_t = m_b`): the numerator `(x1^2 - x2^2) - 2 x1 x2 * 0`
     vanishes identically (`SU(2)_C` restored!). -/
theorem veltman_custodial_and_massless_bottom_limits {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x1 F L : R) (hx1 : x1 ≠ 0)
    (hF0 : (x1 - 0) * F = (x1 ^ 2 - 0 ^ 2) - 2 * x1 * 0 * L) :
    F = x1 ∧ (x1 ^ 2 - x1 ^ 2) - 2 * x1 * x1 * (0 : R) = 0 := by
  have hdiff : x1 * (F - x1) = 0 := by linear_combination hF0
  exact ⟨sub_eq_zero.mp ((mul_eq_zero.mp hdiff).resolve_left hx1), by ring⟩

/-- Exact strict positivity and sharp algebraic upper envelope of the Veltman
doublet function `F(x1, x2)` for `x1 > x2 > 0` (`m_t > m_b > 0`), using only the
two elementary algebraic bounds on `L = ln(x1 / x2)`:
  `2 * (x1 - x2) < (x1 + x2) * L`  and  `2 * x1 * x2 * L < x1^2 - x2^2`.
Proves:
  `0 < F` AND `(x1 + x2) * F < (x1 - x2)^2` (hence `F < x1 + x2`). -/
theorem veltman_doublet_strict_positivity_and_upper_envelope {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (x1 x2 L F : R)
    (hx2 : 0 < x2) (hgt : x2 < x1)
    (hL_lo : 2 * (x1 - x2) < (x1 + x2) * L)
    (hL_hi : 2 * x1 * x2 * L < x1 ^ 2 - x2 ^ 2)
    (hF : (x1 - x2) * F = (x1 ^ 2 - x2 ^ 2) - 2 * x1 * x2 * L) :
    0 < F ∧ (x1 + x2) * F < (x1 - x2) ^ 2 := by
  have hd : 0 < x1 - x2 := sub_pos.mpr hgt
  have hx1 : 0 < x1 := lt_trans hx2 hgt
  have hF_pos : 0 < F := by
    by_contra hle
    push_neg at hle
    have hnp : (x1 - x2) * F ≤ 0 := mul_nonpos_of_nonneg_of_nonpos (le_of_lt hd) hle
    linarith
  have hup_id : (x1 - x2) * ((x1 - x2) ^ 2 - (x1 + x2) * F) =
      2 * x1 * x2 * ((x1 + x2) * L - 2 * (x1 - x2)) := by
    linear_combination -(x1 + x2) * hF
  have h2xx : 0 < 2 * x1 * x2 := by
    have hprod : 0 < x1 * x2 := mul_pos hx1 hx2
    linarith
  have hrhs_pos : 0 < 2 * x1 * x2 * ((x1 + x2) * L - 2 * (x1 - x2)) :=
    mul_pos h2xx (sub_pos.mpr hL_lo)
  have hF_up : (x1 + x2) * F < (x1 - x2) ^ 2 := by
    by_contra hge
    push_neg at hge
    have hnp : (x1 - x2) * ((x1 - x2) ^ 2 - (x1 + x2) * F) ≤ 0 :=
      mul_nonpos_of_nonneg_of_nonpos (le_of_lt hd) (sub_nonpos.mpr hge)
    linarith
  exact ⟨hF_pos, hF_up⟩

/-- Exact top-screening condition guaranteeing `dr_phys < dr_QED`:
given `sW2 * (dr_phys - dr_QED) = -cW2 * drho + sW2 * dr_rem` with `sW2 > 0`,
`dr_phys < dr_QED` holds if and only if `sW2 * dr_rem < cW2 * drho`
(Veltman top screening dominates the positive Higgs/vertex remainder). -/
theorem veltman_top_screening_dominance_criterion {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (sW2 cW2 dr_phys dr_QED drho dr_rem : R)
    (hsW : 0 < sW2)
    (hdecomp : sW2 * (dr_phys - dr_QED) = -(cW2 * drho) + sW2 * dr_rem) :
    dr_phys < dr_QED ↔ sW2 * dr_rem < cW2 * drho := by
  constructor
  · intro hlt
    have hneg : sW2 * (dr_phys - dr_QED) < 0 := mul_neg_of_pos_of_neg hsW (sub_neg.mpr hlt)
    linarith
  · intro hdom
    by_contra hge
    push_neg at hge
    have hnn : 0 ≤ sW2 * (dr_phys - dr_QED) := mul_nonneg (le_of_lt hsW) (sub_nonneg.mpr hge)
    linarith

/-! ## Section 3: Higgs Logarithmic Screening & On-Shell-to-Effective Mixing Shift -/

/-- Exact Higgs logarithmic screening antitonicity:
increasing `L_H1 < L_H2` in `dr_H = c_H * (L_H - h0)` (`c_H > 0`) strictly increases
`Delta_r` and therefore strictly LOWERS physical `M_W` (`MW2 < MW1`), proving why
precision `M_W` measurements constrained the Higgs mass from above. -/
theorem higgs_log_screening_lowers_mw {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (MW1 MW2 MZ2 A0sq dr_base c_H h0 L_H1 L_H2 dr1 dr2 : R)
    (hA0 : 0 < A0sq) (hMZ : 0 < MZ2)
    (hMW1 : 0 < MW1) (hMW2 : 0 < MW2)
    (hbr1 : MZ2 < 2 * MW1 ^ 2) (hbr2 : MZ2 < 2 * MW2 ^ 2)
    (hcH : 0 < c_H) (hLlt : L_H1 < L_H2) (hdr2 : dr2 < 1)
    (hd1 : dr1 = dr_base + c_H * (L_H1 - h0))
    (hd2 : dr2 = dr_base + c_H * (L_H2 - h0))
    (h1 : MW1 ^ 2 * (MZ2 - MW1 ^ 2) * (1 - dr1) = A0sq * MZ2)
    (h2 : MW2 ^ 2 * (MZ2 - MW2 ^ 2) * (1 - dr2) = A0sq * MZ2) :
    dr1 < dr2 ∧ MW2 < MW1 := by
  have hdr_gap : dr2 - dr1 = c_H * (L_H2 - L_H1) := by linear_combination hd2 - hd1
  have hdr_lt : dr1 < dr2 := by
    have hpos : 0 < c_H * (L_H2 - L_H1) := mul_pos hcH (sub_pos.mpr hLlt)
    linarith
  have hmw := (sirlin_mw_strict_antitonicity MW1 MW2 MZ2 A0sq dr1 dr2
    hA0 hMZ hMW1 hMW2 hbr1 hbr2 hdr_lt hdr2 h1 h2).2
  exact ⟨hdr_lt, hmw⟩

/-- Exact On-Shell vs Effective Leptonic Mixing-Angle Shift (`sin^2 theta_eff^l - sW2 = cW2 * drho + dkap_rem`):
  1. Strict positivity `sW2 < s2_eff` whenever `0 < cW2 * drho + dkap_rem`.
  2. Exact decomposition of `s2_eff` in terms of `cW2`, `drho`, and `dkap_rem`:
     `s2_eff = 1 - cW2 * (1 - drho) + dkap_rem`. -/
theorem onshell_to_effective_mixing_shift {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (sW2 cW2 s2_eff drho dkap_rem : R)
    (hsum : cW2 + sW2 = 1)
    (hshift : s2_eff - sW2 = cW2 * drho + dkap_rem) :
    s2_eff = 1 - cW2 * (1 - drho) + dkap_rem ∧
    (0 < cW2 * drho + dkap_rem → sW2 < s2_eff) := by
  exact ⟨by linear_combination hshift + hsum, fun hpos => by linarith⟩

/-! ## Section 4: Non-Vacuous Integer Witnesses & Wave-37 Capstone Package -/

/-- Concrete integer witness over `Int` proving non-vacuous satisfiability of the
Sirlin discriminant identity and Veltman doublet strict positivity (`cW2 = 3, sW2 = -2`
or scaled `MZ2 = 100, MW2 = 80, 1 - dr = 1, A0sq = 16`). -/
theorem nonvacuity_int_witness_wave37 :
    (80 : Int) * (100 - 80) * (1 - 0) = 16 * 100 ∧
    (100 : Int) < 2 * 80 ∧
    4 * (16 : Int) < (1 - 0) * 100 ∧
    (0 : Int) < ((10 : Int) ^ 2 - 2 ^ 2) - 2 * 10 * 2 * 2 := by
  refine ⟨by ring, ?_, ?_, ?_⟩
  · linarith [zero_lt_one (α := Int)]
  · linarith [zero_lt_one (α := Int)]
  · linarith [zero_lt_one (α := Int)]

/-- Master Wave-37 Capstone Package: simultaneously certifies the Sirlin on-shell
discriminant bound, the exact 3-tier radiative `M_W` sandwich (`MW_QED < MW_phys < MW_tree`),
Veltman top-bottom doublet positivity & upper envelope, and the positive on-shell-to-effective
mixing-angle shift over any ordered commutative ring. -/
theorem wave37_sirlin_veltman_mw_capstone_package {R : Type*}
    [CommRing R] [LinearOrder R] [IsStrictOrderedRing R]
    (MW_tree MW_phys MW_QED MZ2 A0sq dr_phys dr_QED cW2 sW2 s2_eff drho dkap_rem x1 x2 L F : R)
    (hA0 : 0 < A0sq) (hMZ : 0 < MZ2)
    (hMt : 0 < MW_tree) (hMp : 0 < MW_phys) (hMq : 0 < MW_QED)
    (hbt : MZ2 < 2 * MW_tree ^ 2) (hbp : MZ2 < 2 * MW_phys ^ 2) (hbq : MZ2 < 2 * MW_QED ^ 2)
    (hd0 : 0 < dr_phys) (hdpq : dr_phys < dr_QED) (hdq1 : dr_QED < 1)
    (ht : MW_tree ^ 2 * (MZ2 - MW_tree ^ 2) * (1 - 0) = A0sq * MZ2)
    (hp : MW_phys ^ 2 * (MZ2 - MW_phys ^ 2) * (1 - dr_phys) = A0sq * MZ2)
    (hq : MW_QED ^ 2 * (MZ2 - MW_QED ^ 2) * (1 - dr_QED) = A0sq * MZ2)
    (hcW : MZ2 * cW2 = MW_phys ^ 2) (hsum : cW2 + sW2 = 1)
    (hshift : s2_eff - sW2 = cW2 * drho + dkap_rem)
    (hsh_pos : 0 < cW2 * drho + dkap_rem)
    (hx2 : 0 < x2) (hgt : x2 < x1)
    (hL_lo : 2 * (x1 - x2) < (x1 + x2) * L)
    (hL_hi : 2 * x1 * x2 * L < x1 ^ 2 - x2 ^ 2)
    (hF : (x1 - x2) * F = (x1 ^ 2 - x2 ^ 2) - 2 * x1 * x2 * L) :
    4 * A0sq ≤ (1 - dr_phys) * MZ2 ∧
    (MW_QED < MW_phys ∧ MW_phys < MW_tree) ∧
    (0 < F ∧ (x1 + x2) * F < (x1 - x2) ^ 2) ∧
    sW2 < s2_eff := by
  have hdisc := sirlin_weinberg_discriminant_identity (MW_phys ^ 2) MZ2 A0sq dr_phys cW2 sW2
    hMZ (lt_trans hdpq hdq1) hp hcW hsum
  have hsand := sirlin_three_tier_mw_sandwich MW_tree MW_phys MW_QED MZ2 A0sq dr_phys dr_QED
    hA0 hMZ hMt hMp hMq hbt hbp hbq hd0 hdpq hdq1 ht hp hq
  have hvel := veltman_doublet_strict_positivity_and_upper_envelope x1 x2 L F hx2 hgt hL_lo hL_hi hF
  have hmix := (onshell_to_effective_mixing_shift sW2 cW2 s2_eff drho dkap_rem hsum hshift).2 hsh_pos
  exact ⟨hdisc.2.2.1, hsand, hvel, hmix⟩

end QOU.StandardModel.SirlinDeltaRVeltmanTopScreeningAndMWBridge
