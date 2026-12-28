import QOU.Transcendental.MathlibExt.DiagonalOperator.Spectrum
import Mathlib.Analysis.Normed.Operator.Compact

/-!
# Diagonal operators with compact resolvent

`compact_resolvent_diagOp`: if only finitely many entries of `d` lie in each bounded interval, then every
resolvent of the diagonal operator with entries `d` is a compact operator.
-/

set_option autoImplicit false

namespace MathlibExt.DiagonalOperator

variable {ι : Type*}

theorem isCompactOperator_functional {E : Type*} [NormedAddCommGroup E] [NormedSpace ℂ E] (φ : E →L[ℂ] ℂ) :
    IsCompactOperator φ :=
  ⟨Metric.closedBall 0 1, isCompact_closedBall _ _,
    φ.continuous.continuousAt.preimage_mem_nhds (by rw [map_zero]; exact Metric.closedBall_mem_nhds _ one_pos)⟩

/-- The `i`-th entry, as a bounded functional. -/
noncomputable def entryL (i : ι) : L2 ι →L[ℂ] ℂ :=
  LinearMap.mkContinuous { toFun := fun v => v i, map_add' := fun _ _ => rfl, map_smul' := fun _ _ => rfl } 1
    fun v => by rw [one_mul]; exact lp.norm_apply_le_norm (by norm_num) v i

/-- **The resolvent of a diagonal operator whose entries leave every bounded set is compact.** -/
theorem compact_resolvent_diagOp [DecidableEq ι] {d : ι → ℝ} (hd : ∀ B : ℝ, {i | |d i| ≤ B}.Finite) {c : ℂ}
    {R : L2 ι →L[ℂ] L2 ι} (hR : IsResolventAt (diagOp d) c R) : IsCompactOperator R := by
  let F : Finset ι → L2 ι →L[ℂ] L2 ι := fun s =>
    ∑ i ∈ s, (lp.singleContinuousLinearMap ℂ (fun _ : ι => ℂ) 2 i).comp ((entryL i).comp R)
  have hF : ∀ s, IsCompactOperator (F s) := fun s => by
    refine Finset.induction_on s ?_ fun i s hi ih => ?_
    · show IsCompactOperator (⇑(∑ i ∈ (∅ : Finset ι), _ : L2 ι →L[ℂ] L2 ι))
      rw [Finset.sum_empty]; exact isCompactOperator_zero
    · show IsCompactOperator (⇑(∑ i ∈ insert i s, _ : L2 ι →L[ℂ] L2 ι))
      rw [Finset.sum_insert hi]
      exact ((isCompactOperator_functional ((entryL i).comp R)).clm_comp _).add ih
  have entry : ∀ s v j, F s v j = if j ∈ s then R v j else 0 := fun s v j => by
    have e : F s v = ∑ i ∈ s, (lp.single 2 i (R v i) : L2 ι) := by
      simp only [F, ContinuousLinearMap.sum_apply]; rfl
    rw [e, lp.coeFn_sum, Finset.sum_apply]
    have : ∀ i ∈ s, (lp.single 2 i (R v i) : L2 ι) j = if j = i then R v j else 0 := fun i _ => by
      by_cases h : j = i
      · subst h; rw [lp.single_apply_self, if_pos rfl]
      · rw [lp.single_apply_ne _ _ _ h, if_neg h]
    rw [Finset.sum_congr rfl this, Finset.sum_ite_eq]
  refine isCompactOperator_of_tendsto (l := Filter.atTop) (F := F) (f := R) ?_ (Filter.Eventually.of_forall hF)
  rw [Metric.tendsto_atTop]
  intro ε hε
  have hε2 : 0 < ε / 2 := half_pos hε
  refine ⟨(hd ((ε / 2)⁻¹ + ‖c‖)).toFinset, fun s hs => ?_⟩
  rw [dist_eq_norm]
  refine lt_of_le_of_lt (ContinuousLinearMap.opNorm_le_bound _ hε2.le fun v => ?_) (half_lt_self hε)
  refine norm_le_of_entries hε2.le fun j => ?_
  show ‖F s v j - R v j‖ ≤ _
  rw [entry]
  by_cases hj : j ∈ s
  · rw [if_pos hj, sub_self, norm_zero]; positivity
  · rw [if_neg hj, zero_sub, norm_neg]
    have h1 : (ε / 2)⁻¹ + ‖c‖ < |d j| := by
      by_contra hn
      exact hj (hs ((hd _).mem_toFinset.mpr (not_lt.mp hn)))
    have h2 : (ε / 2)⁻¹ ≤ ‖c - d j‖ := by
      have := norm_sub_norm_le (d j : ℂ) c
      rw [Complex.norm_real, Real.norm_eq_abs, norm_sub_rev] at this
      linarith
    have h3 := congrArg norm (hR.entry v j)
    rw [norm_mul] at h3
    rw [← h3, ← mul_assoc]
    refine le_mul_of_one_le_left (norm_nonneg _) ?_
    calc (1 : ℝ) = ε / 2 * (ε / 2)⁻¹ := (mul_inv_cancel₀ hε2.ne').symm
      _ ≤ _ := mul_le_mul_of_nonneg_left h2 hε2.le

/-- The entries themselves are the whole spectrum in that case. -/
theorem isClosed_entries {d : ι → ℝ} (hd : ∀ B : ℝ, {i | |d i| ≤ B}.Finite) :
    closure (Set.range fun i => (d i : ℂ)) = Set.range fun i => (d i : ℂ) := by
  refine Set.Subset.antisymm (fun c hc => ?_) subset_closure
  by_contra hn
  have hfin := (hd (‖c‖ + 1)).image fun i => (d i : ℂ)
  have hcn : c ∈ ((fun i => (d i : ℂ)) '' {i | |d i| ≤ ‖c‖ + 1})ᶜ := fun ⟨i, _, h⟩ => hn ⟨i, h⟩
  obtain ⟨ε, hε, hb⟩ := Metric.isOpen_iff.mp hfin.isClosed.isOpen_compl c hcn
  obtain ⟨_, ⟨i, rfl⟩, hi⟩ := Metric.mem_closure_iff.mp hc (min ε 1) (lt_min hε one_pos)
  rw [dist_comm] at hi
  refine hb (Metric.mem_ball.mpr (hi.trans_le (min_le_left _ _))) ⟨i, ?_, rfl⟩
  have h1 := hi.trans_le (min_le_right _ _)
  rw [dist_eq_norm] at h1
  have := norm_sub_norm_le (d i : ℂ) c
  rw [Complex.norm_real, Real.norm_eq_abs] at this
  show |d i| ≤ _
  linarith

end MathlibExt.DiagonalOperator
