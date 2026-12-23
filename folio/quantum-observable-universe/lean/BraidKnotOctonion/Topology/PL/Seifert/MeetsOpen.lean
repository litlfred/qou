/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.TriangleComplex
import Mathlib.Analysis.Normed.Group.Bounded
import Mathlib.Topology.Algebra.Module.FiniteDimension
import Mathlib.Topology.Order.Compact
import Mathlib.Topology.MetricSpace.ProperSpace.Real
import Mathlib.Topology.MetricSpace.ProperSpace

set_option autoImplicit false
set_option linter.unusedSectionVars false

/-!
# Two simplices that meet properly do so after a small move

Two finite sets of vertices with positions in a normed space meet properly (`MeetsProperly`) if and only if no signed weight of a compact set of
signed weights has the sum zero (`meetsProperly_iff`). So this property is preserved by small moves of the vertices (`MeetsProperly.exists_near`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Finset

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]
variable {V : Type*} [Fintype V] [DecidableEq V]

/-- Differences of a weight on `A` and a weight on `B` without common support, of total variation `2`. -/
def Diffs (A B : Finset V) : Set (V → ℝ) :=
  {w | ∑ v, w v = 0 ∧ ∑ v, |w v| = 2 ∧ (∀ v, v ∉ B → 0 ≤ w v) ∧ ∀ v, v ∉ A → w v ≤ 0}

lemma isCompact_diffs (A B : Finset V) : IsCompact (Diffs A B) := by
  refine Metric.isCompact_of_isClosed_isBounded ?_ ?_
  · have e : Diffs A B = ({w | ∑ v, w v = 0} ∩ {w | ∑ v, |w v| = 2}) ∩
        ((⋂ v, ⋂ _ : v ∉ B, {w : V → ℝ | 0 ≤ w v}) ∩ ⋂ v, ⋂ _ : v ∉ A, {w : V → ℝ | w v ≤ 0}) := by
      ext w; simp only [Diffs, Set.mem_setOf_eq, Set.mem_inter_iff, Set.mem_iInter, and_assoc]
    rw [e]
    refine ((isClosed_eq (by fun_prop) continuous_const).inter (isClosed_eq (by fun_prop) continuous_const)).inter
      ((isClosed_iInter fun v => isClosed_iInter fun _ => isClosed_le continuous_const (continuous_apply v)).inter
        (isClosed_iInter fun v => isClosed_iInter fun _ => isClosed_le (continuous_apply v) continuous_const))
  · refine (Metric.isBounded_closedBall (x := (0 : V → ℝ)) (r := 2)).subset fun w hw => ?_
    rw [mem_closedBall_zero_iff, pi_norm_le_iff_of_nonneg (by norm_num)]
    intro v
    rw [Real.norm_eq_abs, ← hw.2.1]
    exact Finset.single_le_sum (f := fun v => |w v|) (fun _ _ => abs_nonneg _) (Finset.mem_univ v)

/-- **Two sets of vertices meet properly** if and only if no such difference has the sum zero. -/
theorem meetsProperly_iff {f : V → E} {A B : Finset V} : MeetsProperly f A B ↔ ∀ w ∈ Diffs A B, ∑ v, w v • f v ≠ 0 := by
  constructor
  · rintro h w ⟨h0, h2, hB, hA⟩ hw
    -- the positive and the negative part
    have e1 : ∀ v, |w v| = max (w v) 0 + max (-w v) 0 := fun v => by
      rcases le_total (w v) 0 with h | h
      · rw [abs_of_nonpos h, max_eq_right h, max_eq_left (by linarith), zero_add]
      · rw [abs_of_nonneg h, max_eq_left h, max_eq_right (by linarith), add_zero]
    have e2 : ∀ v, w v = max (w v) 0 - max (-w v) 0 := fun v => by
      rcases le_total (w v) 0 with h | h
      · rw [max_eq_right h, max_eq_left (by linarith)]; ring
      · rw [max_eq_left h, max_eq_right (by linarith)]; ring
    have s1 : ∑ v, max (w v) 0 + ∑ v, max (-w v) 0 = 2 := by rw [← Finset.sum_add_distrib, ← h2]; exact Finset.sum_congr rfl fun v _ => (e1 v).symm
    have s2 : ∑ v, max (w v) 0 - ∑ v, max (-w v) 0 = 0 := by
      rw [← Finset.sum_sub_distrib]; exact (Finset.sum_congr rfl fun v _ => (e2 v).symm).trans h0
    have key := h (fun v => max (w v) 0) (fun v => max (-w v) 0) ⟨fun v => le_max_right _ _, by linarith, fun v hv => max_eq_right (hA v hv)⟩
      ⟨fun v => le_max_right _ _, by linarith, fun v hv => max_eq_right (by linarith [hB v hv])⟩ (by
        unfold realize
        rw [← sub_eq_zero, ← Finset.sum_sub_distrib, ← hw]
        exact Finset.sum_congr rfl fun v _ => by rw [← sub_smul, ← e2 v])
    have : ∑ v, |w v| = 0 := Finset.sum_eq_zero fun v _ => by
      have h1 := congrFun key v
      have h3 := e2 v
      change max (w v) 0 = max (-w v) 0 at h1
      rw [h1, sub_self] at h3; rw [h3, abs_zero]
    rw [this] at h2; norm_num at h2
  · intro h t t' ht ht' he
    by_contra hne
    have hpos : 0 < ∑ v, |t v - t' v| := by
      obtain ⟨v, hv⟩ := Function.ne_iff.1 hne
      exact Finset.sum_pos' (fun _ _ => abs_nonneg _) ⟨v, Finset.mem_univ v, abs_pos.2 (sub_ne_zero.2 hv)⟩
    set c := 2 / ∑ v, |t v - t' v| with hc
    have hc0 : 0 < c := by positivity
    refine h (fun v => c * (t v - t' v)) ⟨?_, ?_, fun v hv => ?_, fun v hv => ?_⟩ ?_
    · rw [← Finset.mul_sum, Finset.sum_sub_distrib, ht.2.1, ht'.2.1, sub_self, mul_zero]
    · simp only [abs_mul, abs_of_pos hc0]
      rw [← Finset.mul_sum, hc, div_mul_cancel₀ _ hpos.ne']
    · change 0 ≤ c * (t v - t' v)
      rw [ht'.2.2 v hv, sub_zero]; exact mul_nonneg hc0.le (ht.1 v)
    · change c * (t v - t' v) ≤ 0
      rw [ht.2.2 v hv, zero_sub]; exact mul_nonpos_of_nonneg_of_nonpos hc0.le (neg_nonpos.2 (ht'.1 v))
    · simp only [mul_smul, ← Finset.smul_sum, sub_smul, Finset.sum_sub_distrib]
      unfold realize at he
      rw [he, sub_self, smul_zero]

/-- **Proper meeting is preserved by small moves.** -/
theorem MeetsProperly.exists_near {f : V → E} {A B : Finset V} (h : MeetsProperly f A B) :
    ∃ δ > 0, ∀ g : V → E, (∀ v, ‖g v - f v‖ ≤ δ) → MeetsProperly g A B := by
  rcases (Diffs A B).eq_empty_or_nonempty with h0 | h0
  · exact ⟨1, one_pos, fun g _ => meetsProperly_iff.2 fun w hw => by rw [h0] at hw; exact hw.elim⟩
  obtain ⟨w₀, hw₀, hmin⟩ := (isCompact_diffs A B).exists_isMinOn h0 (f := fun w => ‖∑ v, w v • f v‖)
    (Continuous.continuousOn (continuous_finset_sum _ fun v _ => (continuous_apply v).smul continuous_const).norm)
  have hm : 0 < ‖∑ v, w₀ v • f v‖ := norm_pos_iff.2 (meetsProperly_iff.1 h w₀ hw₀)
  refine ⟨‖∑ v, w₀ v • f v‖ / 4, by positivity, fun g hg => meetsProperly_iff.2 fun w hw e => ?_⟩
  have h1 : ‖∑ v, w₀ v • f v‖ ≤ ‖∑ v, w v • f v‖ := hmin hw
  have h2 : ∑ v, w v • f v = -∑ v, w v • (g v - f v) := by
    simp only [smul_sub, Finset.sum_sub_distrib, e]; rw [zero_sub, neg_neg]
  have h3 : ‖∑ v, w v • (g v - f v)‖ ≤ 2 * (‖∑ v, w₀ v • f v‖ / 4) := by
    refine (norm_sum_le _ _).trans ?_
    rw [← hw.2.1, Finset.sum_mul]
    refine Finset.sum_le_sum fun v _ => ?_
    rw [norm_smul, Real.norm_eq_abs]
    exact mul_le_mul_of_nonneg_left (hg v) (abs_nonneg _)
  rw [h2, norm_neg] at h1
  linarith

end QOU.MathlibExt.PL
