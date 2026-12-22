import QOU.Transcendental.EightfoldWay.MesonKaonPionSchwingerBridge
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Pow.Real
import Mathlib.Topology.Order.IntermediateValue
import Mathlib.Tactic.Continuity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.LinearCombination
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring
import QOU.EightfoldWay.MesonThreeByFourCharacterization
import QOU.MassTheory.BringSchwingerNormalizationDerivation
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal
import QOU.Transcendental.MassTheory.BringSchwingerNormalizationDerivationReal.UnifiedGaugeFixedPointCubicAndPiFreeRatio
import QOU.Transcendental.MassTheory.SchwingerMeasureShape
import QOU.Transcendental.MassTheory.SchwingerMeasureShape.UnitTotalGivesEighth

/-!
# `MesonKaonPionSchwingerBridge`, step 2 of 2: `meson_ratio_sq_gt_strong_gt_twelve`

Split from `QOU.Transcendental.EightfoldWay.MesonKaonPionSchwingerBridge` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 meson_ratio_sq_gt_strong_gt_twelve
-/

set_option autoImplicit false


namespace QOU.EightfoldWay


namespace MesonKaonPionSchwingerBridge

open QOU.QInteger (qIntBal qIntBal_def)
open QOU.Archimedean (bringSurfaceArea bringFundamentalTriangleArea)
open QOU.Archimedean.BringSchwingerNormalizationDerivation
  (hbarQ hHecke habiroNorm IsUnifiedBringFixedPoint)
open QOU.EightfoldWay.MesonThreeByFourCharacterization
  (qIntBal_small_laurent twelve_factorizations_cyclotomic_gaps dashen_equal_em_shift_identity)

section ConditionalMesonBridge


/-- **Conditional Meson Ratio & Strict Lower Bound (`§3b-cond`)**:
Under `[MesonKaonPionGMOREmBridgeClass q α mK_sq mpi_sq]`, `mK_sq / mpi_sq` strictly exceeds
its strong core `[3]_q [4]_q` (which in turn strictly exceeds `12`). -/
theorem meson_ratio_sq_gt_strong_gt_twelve (q α mK_sq mpi_sq : ℝ)
    [inst : MesonKaonPionGMOREmBridgeClass q α mK_sq mpi_sq] :
    12 < qIntBal q 3 * qIntBal q 4 ∧
    qIntBal q 3 * qIntBal q 4 < mK_sq / mpi_sq := by
  have hq_pos : 0 < q := by linarith [inst.one_lt_q]
  have h12 : 12 < qIntBal q 3 * qIntBal q 4 :=
    (twelve_factorizations_strict_ordering_real q hq_pos (ne_of_gt inst.one_lt_q)).1
  have hfac_pos : 0 < mesonEmProperTimeFactor q := by
    obtain ⟨_, h1phb, _, _⟩ := meson_em_schwinger_proper_time_decomp q (by linarith [inst.one_lt_q])
    unfold mesonEmProperTimeFactor
    have h1lt : 1 < 1 + hbarQ q := by
      have hhb : hbarQ q = (q - 1) / q := by unfold hbarQ; field_simp
      have : 0 < hbarQ q := by rw [hhb]; exact div_pos (by linarith [inst.one_lt_q]) hq_pos
      linarith
    have hlog_pos : 0 < Real.log (1 + hbarQ q) := Real.log_pos h1lt
    linarith
  have hem_pos : 0 < (α / Real.pi) * mesonEmProperTimeFactor q :=
    mul_pos (div_pos inst.alpha_pos Real.pi_pos) hfac_pos
  refine ⟨h12, ?_⟩
  rw [inst.meson_ratio_sq_closure]
  linarith

/-- **Non-Vacuity / Consistency Witness (`def`, NEVER `instance` — `lean-generation` §5)**:
Constructs an explicit mathematical model at `q = 2` and `mpi_sq = 1` with a positive root `α` of
`IsUnifiedBringFixedPoint` obtained via the Intermediate Value Theorem on `[0, 1 / T_const]`. -/
noncomputable def trivialModel :
    ∃ (q α mK_sq mpi_sq : ℝ), MesonKaonPionGMOREmBridgeClass q α mK_sq mpi_sq := by
  let q : ℝ := 2
  let t_tree : ℝ := q * qIntBal q 9 * qIntBal q 10
  let t_const : ℝ := t_tree + (2 * (4 : ℝ)) / bringSurfaceArea
  have ht_tree_gt : 2 < t_tree := by
    dsimp only [t_tree, q]
    rw [qIntBal_def, qIntBal_def]
    norm_num
  have ht_const_gt : 2 < t_const := by
    dsimp only [t_const]
    have harea : 0 < (2 * (4 : ℝ)) / bringSurfaceArea := by
      unfold bringSurfaceArea bringFundamentalTriangleArea
      exact div_pos (by norm_num) (by linarith [Real.pi_pos])
    linarith
  let f : ℝ → ℝ := fun a =>
    t_const * a + a ^ 2 * habiroNorm q * (1 - (hHecke q) ^ 2 * a) - 1
  have hcont : Continuous f := by continuity
  have hf0 : f 0 = -1 := by simp [f]
  have hb_pos : 0 < 1 / t_const := div_pos zero_lt_one (by linarith)
  have hfb : 0 ≤ f (1 / t_const) := by
    dsimp only [f]
    have hmul : t_const * (1 / t_const) = 1 := mul_one_div_cancel (by linarith)
    have hhab : 0 ≤ habiroNorm q := by
      unfold habiroNorm; dsimp only [q]; exact div_nonneg (by norm_num) (by linarith [Real.pi_pos])
    have hloop_pos : 0 ≤ 1 - (hHecke q) ^ 2 * (1 / t_const) := by
      have hh2 : (hHecke q) ^ 2 = (9 : ℝ) / 4 := by unfold hHecke; dsimp only [q]; norm_num
      rw [hh2]
      have hle : (1 : ℝ) / t_const < 4 / 9 := by
        rw [div_lt_div_iff₀ (by linarith) (by norm_num)]
        have h9 : (500 : ℝ) < t_tree := by
          dsimp only [t_tree, q]; rw [qIntBal_def, qIntBal_def]; norm_num
        have harea : 0 < (2 * (4 : ℝ)) / bringSurfaceArea := by
          unfold bringSurfaceArea bringFundamentalTriangleArea
          exact div_pos (by norm_num) (by linarith [Real.pi_pos])
        dsimp only [t_const]
        linarith
      linarith
    have hterm : 0 ≤ (1 / t_const) ^ 2 * habiroNorm q * (1 - (hHecke q) ^ 2 * (1 / t_const)) :=
      mul_nonneg (mul_nonneg (sq_nonneg _) hhab) hloop_pos
    linarith
  obtain ⟨α, hα_mem, hα_eq⟩ :=
    intermediate_value_Icc (le_of_lt hb_pos) hcont.continuousOn (by rw [hf0]; exact ⟨by norm_num, hfb⟩)
  have hα_pos : 0 < α := by
    rcases lt_or_eq_of_le hα_mem.1 with hlt | rfl
    · exact hlt
    · linarith [hf0, hα_eq]
  let mK_sq : ℝ := qIntBal q 3 * qIntBal q 4 + (α / Real.pi) * mesonEmProperTimeFactor q
  refine ⟨q, α, mK_sq, 1, ?_⟩
  refine
    { one_lt_q := by dsimp only [q]; norm_num
      alpha_pos := hα_pos
      mpi_sq_pos := zero_lt_one
      alpha_formB_self_consistent := ?_
      meson_ratio_sq_closure := by dsimp only [mK_sq]; simp }
  unfold IsUnifiedBringFixedPoint
  rw [div_eq_iff (ne_of_gt hα_pos)]
  dsimp only [f, t_const] at hα_eq
  linear_combination -hα_eq


end ConditionalMesonBridge
end MesonKaonPionSchwingerBridge
end QOU.EightfoldWay
