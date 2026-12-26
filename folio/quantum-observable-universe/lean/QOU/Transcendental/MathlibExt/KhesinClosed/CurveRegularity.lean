import QOU.Transcendental.MathlibExt.GaussLinking.CurvePotential
import Mathlib.Analysis.Calculus.BumpFunction.InnerProduct
import Mathlib.Analysis.Calculus.BumpFunction.Basic
import Mathlib.Analysis.Calculus.ContDiff.Basic

/-!
# Curves with a bounded derivative off a countable set, and their straightening

`Reg a η`: the curve `η` is continuous on `[0, a]` and differentiable off a countable set, with
bounded derivative. Such curves can be added and multiplied by smooth functions. A closed curve that
passes through a point `x` at finitely many times, where it is differentiable, can be made straight
near these times, by a change that is small against the time difference (`exists_straight`).

Archimedean step: T1 bump functions
-/

set_option autoImplicit false

open MeasureTheory Filter Topology Set
open QOU.FluidDynamics.KhesinHelicityR3 MathlibExt.AsymptoticLinking MathlibExt.GaussLinking

namespace MathlibExt.KhesinClosed

/-- Continuous on `[0, a]`, and differentiable off a countable set with bounded derivative. -/
def Reg (a : ℝ) (η : ℝ → E3) : Prop :=
  ContinuousOn η (Icc 0 a) ∧ ∃ C : Set ℝ, C.Countable ∧ ∃ B : ℝ, ∀ t ∈ Ioo 0 a \ C,
    DifferentiableAt ℝ η t ∧ ‖deriv η t‖ ≤ B

variable {a : ℝ} {η η' : ℝ → E3}

lemma ClosedCurve.reg (h : ClosedCurve a η) : Reg a η := ⟨h.cont, h.ex⟩

lemma Reg.closedCurve (h : Reg a η) (ha : 0 ≤ a) (hc : η a = η 0) : ClosedCurve a η :=
  ⟨ha, h.1, hc, h.2⟩

lemma Reg.add (h : Reg a η) (h' : Reg a η') : Reg a fun t => η t + η' t := by
  obtain ⟨h1, C, hC, B, hB⟩ := h
  obtain ⟨h2, C', hC', B', hB'⟩ := h'
  refine ⟨h1.add h2, C ∪ C', hC.union hC', B + B', fun t ht => ?_⟩
  obtain ⟨d1, b1⟩ := hB t ⟨ht.1, fun h => ht.2 (Or.inl h)⟩
  obtain ⟨d2, b2⟩ := hB' t ⟨ht.1, fun h => ht.2 (Or.inr h)⟩
  have h3 := d1.hasDerivAt.add d2.hasDerivAt
  exact ⟨h3.differentiableAt, h3.deriv ▸ (norm_add_le _ _).trans (add_le_add b1 b2)⟩

lemma Reg.of_contDiff (a : ℝ) (h : ContDiff ℝ 1 η) : Reg a η := by
  obtain ⟨B, hB⟩ := (isCompact_Icc (a := 0) (b := a)).exists_bound_of_continuousOn
    (h.continuous_deriv le_rfl).continuousOn
  exact ⟨h.continuous.continuousOn, ∅, countable_empty, B, fun t ht =>
    ⟨(h.differentiable le_rfl) t, hB t (Ioo_subset_Icc_self ht.1)⟩⟩

lemma Reg.smul {χ : ℝ → ℝ} (hχ : ContDiff ℝ 1 χ) (h : Reg a η) : Reg a fun t => χ t • η t := by
  obtain ⟨h1, C, hC, B, hB⟩ := h
  obtain ⟨A, hA⟩ := (isCompact_Icc (a := 0) (b := a)).exists_bound_of_continuousOn
    hχ.continuous.continuousOn
  obtain ⟨A', hA'⟩ := (isCompact_Icc (a := 0) (b := a)).exists_bound_of_continuousOn
    (hχ.continuous_deriv le_rfl).continuousOn
  obtain ⟨D, hD⟩ := (isCompact_Icc (a := 0) (b := a)).exists_bound_of_continuousOn h1
  refine ⟨hχ.continuous.continuousOn.smul h1, C, hC, A * B + A' * D, fun t ht => ?_⟩
  obtain ⟨d1, b1⟩ := hB t ht
  have hti := Ioo_subset_Icc_self ht.1
  have h3 := ((hχ.differentiable le_rfl) t).hasDerivAt.smul d1.hasDerivAt
  refine ⟨h3.differentiableAt, h3.deriv ▸ (norm_add_le _ _).trans (add_le_add ?_ ?_)⟩
  · rw [norm_smul]
    exact mul_le_mul (hA t hti) b1 (norm_nonneg _) ((norm_nonneg _).trans (hA t hti))
  · rw [norm_smul]
    exact mul_le_mul (hA' t hti) (hD t hti) (norm_nonneg _) ((norm_nonneg _).trans (hA' t hti))

lemma Reg.sum {ι : Type*} (T : Finset ι) {f : ι → ℝ → E3} (h : ∀ i ∈ T, Reg a (f i)) :
    Reg a fun t => ∑ i ∈ T, f i t := by
  induction T using Finset.cons_induction with
  | empty => simpa using Reg.of_contDiff a (contDiff_const (c := (0 : E3)))
  | cons i T hi ih =>
    simp only [Finset.sum_cons]
    exact (h i (Finset.mem_cons_self i T)).add
      (ih fun j hj => h j (Finset.mem_cons_of_mem hj))

/-- A small length for the straightening. -/
lemma exists_delta {T : Finset ℝ} {v : ℝ → E3} {ε : ℝ} (hε : 0 < ε)
    (hT0 : ∀ t ∈ T, t ∈ Ioo 0 a) (hv : ∀ t ∈ T, HasDerivAt η (v t) t) :
    ∃ δ > 0, (∀ t₀ ∈ T, ∀ t, |t - t₀| < 2 * δ →
      t ∈ Ioo 0 a ∧ ‖η t - η t₀ - (t - t₀) • v t₀‖ ≤ ε * |t - t₀|) ∧
      ∀ t₀ ∈ T, ∀ t₁ ∈ T, ∀ t, |t - t₀| < 2 * δ → |t - t₁| < 2 * δ → t₀ = t₁ := by
  have h1 : ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ t₀ ∈ T, ∀ t, |t - t₀| < 2 * δ →
      t ∈ Ioo 0 a ∧ ‖η t - η t₀ - (t - t₀) • v t₀‖ ≤ ε * |t - t₀| := by
    rw [Finset.eventually_all]
    intro t₀ ht
    have h2 := (hasDerivAt_iff_isLittleO.1 (hv t₀ ht)).def hε
    obtain ⟨r, hr, h3⟩ := Metric.eventually_nhds_iff.1
      (h2.and (isOpen_Ioo.mem_nhds (hT0 t₀ ht)))
    filter_upwards [Ioo_mem_nhdsGT (half_pos hr)] with δ hδ t ht'
    obtain ⟨h4, h5⟩ := h3 (y := t) (by rw [Real.dist_eq]; linarith [hδ.2])
    exact ⟨h5, h4⟩
  have h2 : ∀ᶠ δ : ℝ in 𝓝[>] 0, ∀ t₀ ∈ T, ∀ t₁ ∈ T, ∀ t, |t - t₀| < 2 * δ → |t - t₁| < 2 * δ →
      t₀ = t₁ := by
    rw [Finset.eventually_all]
    intro t₀ _
    rw [Finset.eventually_all]
    intro t₁ _
    by_cases h : t₀ = t₁
    · exact Eventually.of_forall fun _ _ _ _ => h
    · have h3 : 0 < |t₀ - t₁| := abs_pos.2 (sub_ne_zero.2 h)
      filter_upwards [Ioo_mem_nhdsGT (div_pos h3 (by norm_num : (0 : ℝ) < 4))] with δ hδ t h4 h5
      have h6 := abs_sub_le t₀ t t₁
      rw [abs_sub_comm t₀ t] at h6
      linarith [hδ.2]
  obtain ⟨δ, ⟨h3, h4⟩, h5⟩ := ((h1.and h2).and self_mem_nhdsWithin).exists
  exact ⟨δ, h5, h3, h4⟩

/-- **A closed curve can be made straight near the times when it passes through `x`.** -/
theorem exists_straight (hη : ClosedCurve a η) {T : Finset ℝ} {x : E3} {v : ℝ → E3} {ε : ℝ}
    (hε : 0 < ε) (hT0 : ∀ t ∈ T, t ∈ Ioo 0 a) (hx : ∀ t ∈ T, η t = x)
    (hv : ∀ t ∈ T, HasDerivAt η (v t) t) (hTx : ∀ t ∈ Icc 0 a, η t = x → t ∈ T) :
    ∃ η' : ℝ → E3, ∃ δ > 0, ∃ m > 0, ClosedCurve a η' ∧
      (∀ t₀ ∈ T, ∀ t, |t - t₀| ≤ δ → t ∈ Ioo 0 a ∧ η' t = x + (t - t₀) • v t₀) ∧
      ∀ t ∈ Icc 0 a, (∃ t₀ ∈ T, ‖η t - (x + (t - t₀) • v t₀)‖ ≤ ε * |t - t₀| ∧
        ‖η' t - (x + (t - t₀) • v t₀)‖ ≤ ε * |t - t₀|) ∨ (η' t = η t ∧ m ≤ ‖η t - x‖) := by
  obtain ⟨δ, hδ, h1, h2⟩ := exists_delta hε hT0 hv
  let χ : ∀ t₀ : ℝ, ContDiffBump t₀ := fun t₀ => ⟨δ, 2 * δ, hδ, by linarith⟩
  let η' : ℝ → E3 := fun t => η t + ∑ t₀ ∈ T, χ t₀ t • (x + (t - t₀) • v t₀ + (-1 : ℝ) • η t)
  have hfar : ∀ t, (∀ t₀ ∈ T, 2 * δ ≤ |t - t₀|) → η' t = η t := fun t ht => by
    change η t + _ = η t
    rw [Finset.sum_eq_zero, add_zero]
    intro t₀ h3
    rw [(χ t₀).zero_of_le_dist (by rw [Real.dist_eq]; exact ht t₀ h3), zero_smul]
  have hnear : ∀ t₀ ∈ T, ∀ t, |t - t₀| < 2 * δ →
      η' t = η t + χ t₀ t • (x + (t - t₀) • v t₀ + (-1 : ℝ) • η t) := fun t₀ h3 t ht => by
    change η t + _ = _
    rw [Finset.sum_eq_single t₀]
    · intro t₁ h4 h5
      rw [(χ t₁).zero_of_le_dist (by
        rw [Real.dist_eq]; by_contra! h6; exact h5 (h2 t₀ h3 t₁ h4 t ht h6).symm), zero_smul]
    · exact fun h => absurd h3 h
  have hreg : Reg a η' := by
    refine (ClosedCurve.reg hη).add (Reg.sum T fun t₀ _ => Reg.smul (χ t₀).contDiff ?_)
    exact (Reg.of_contDiff a (η := fun t => x + (t - t₀) • v t₀) (by fun_prop)).add
      (Reg.smul (χ := fun _ => -1) contDiff_const (ClosedCurve.reg hη))
  have hend : ∀ t, t ∉ Ioo 0 a → η' t = η t := fun t ht => hfar t fun t₀ h3 => by
    by_contra! h4; exact ht (h1 t₀ h3 t h4).1
  -- the distance of the other times from `x`
  let I : Set ℝ := Icc 0 a ∩ ⋂ t₀ ∈ T, {t | 2 * δ ≤ |t - t₀|}
  have hI : IsCompact I := isCompact_Icc.inter_right
    (isClosed_biInter fun t₀ _ => isClosed_le continuous_const (by fun_prop))
  obtain ⟨m, hm, hmI⟩ : ∃ m > 0, ∀ t ∈ I, m ≤ ‖η t - x‖ := by
    rcases I.eq_empty_or_nonempty with h0 | h0
    · exact ⟨1, one_pos, fun t ht => by rw [h0] at ht; exact ht.elim⟩
    · obtain ⟨t, ht, hmin⟩ := hI.exists_isMinOn h0
        (((hη.cont.mono inter_subset_left).sub continuousOn_const).norm)
      refine ⟨‖η t - x‖, norm_pos_iff.2 (sub_ne_zero.2 fun h => ?_), fun s hs => hmin hs⟩
      have h3 : 2 * δ ≤ |t - t| := mem_iInter₂.1 ht.2 t (hTx t ht.1 h)
      rw [sub_self, abs_zero] at h3
      linarith
  refine ⟨η', δ, hδ, m, hm, hreg.closedCurve hη.nonneg ?_, fun t₀ h3 t ht => ?_, fun t ht => ?_⟩
  · rw [hend a (fun h => lt_irrefl _ h.2), hend 0 (fun h => lt_irrefl _ h.1), hη.closed]
  · refine ⟨(h1 t₀ h3 t (by linarith)).1, ?_⟩
    rw [hnear t₀ h3 t (by linarith), (χ t₀).one_of_mem_closedBall (by
      rw [Metric.mem_closedBall, Real.dist_eq]; exact ht)]
    module
  · by_cases h3 : ∃ t₀ ∈ T, |t - t₀| < 2 * δ
    · obtain ⟨t₀, h4, h5⟩ := h3
      have h6 := (h1 t₀ h4 t h5).2
      rw [hx t₀ h4, sub_sub] at h6
      refine Or.inl ⟨t₀, h4, h6, ?_⟩
      have h7 : η' t - (x + (t - t₀) • v t₀) =
          (1 - χ t₀ t) • (η t - (x + (t - t₀) • v t₀)) := by
        rw [hnear t₀ h4 t h5]; module
      rw [h7, norm_smul, Real.norm_of_nonneg (sub_nonneg.2 (χ t₀).le_one)]
      exact (mul_le_of_le_one_left (norm_nonneg _) (by linarith [(χ t₀).nonneg (x := t)])).trans h6
    · push_neg at h3
      exact Or.inr ⟨hfar t h3, hmI t ⟨ht, mem_iInter₂.2 h3⟩⟩

end MathlibExt.KhesinClosed
