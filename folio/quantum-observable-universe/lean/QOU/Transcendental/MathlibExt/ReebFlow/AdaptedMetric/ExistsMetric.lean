import QOU.Transcendental.MathlibExt.ReebFlow.AdaptedMetric.IsBoundedUnitBall

-- Lean v4.35 port: unfold at default transparency (as before v4.35 tightened `isDefEq` transparency).
set_option backward.isDefEq.respectTransparency false

/-!
# AdaptedMetric, step 2 of 2: `exists_metric`

The overview is in the first step, `QOU.Transcendental.MathlibExt.ReebFlow.AdaptedMetric.IsBoundedUnitBall`.

Archimedean step: T3 exists_metric
-/

set_option autoImplicit false

open Bundle Set Topology Manifold ContDiff Bornology

noncomputable section

namespace MathlibExt.AdaptedMetric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M] [SigmaCompactSpace M] [T2Space M]
  {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] [FiniteDimensional ℝ F]
  {V : M → Type*} [TopologicalSpace (TotalSpace F V)] [∀ x, TopologicalSpace (V x)]
  [∀ x, AddCommGroup (V x)] [∀ x, Module ℝ (V x)] [∀ x, IsTopologicalAddGroup (V x)]
  [∀ x, ContinuousSMul ℝ (V x)] [FiberBundle F V] [VectorBundle ℝ F V] [ContMDiffVectorBundle ∞ F V I]

set_option maxHeartbeats 1000000 in
set_option synthInstance.maxHeartbeats 400000 in
/-- **A metric adapted to a form and a field.** -/
theorem exists_metric (a : ∀ x, V x →L[ℝ] ℝ) (R : ∀ x, V x) (haR : ∀ x, a x (R x) = 1)
    (ha : ∀ x₀, ContMDiffOn I 𝓘(ℝ, F →L[ℝ] ℝ) ∞
      (fun y => (a y).comp ((trivializationAt F V x₀).symmL ℝ y)) (trivializationAt F V x₀).baseSet)
    (hR : ∀ x₀, ContMDiffOn I 𝓘(ℝ, F) ∞
      (fun y => (trivializationAt F V x₀).continuousLinearMapAt ℝ y (R y))
      (trivializationAt F V x₀).baseSet) :
    ∃ g : ContMDiffRiemannianMetric I ∞ F V, ∀ x v, g.inner x (R x) v = a x v := by
  let b := Module.finBasis ℝ F
  let t : ∀ x, Set (V x →L[ℝ] V x →L[ℝ] ℝ) := fun x =>
    {B | (∀ v w, B v w = B w v) ∧ (∀ v, v ≠ 0 → 0 < B v v) ∧ ∀ v, B (R x) v = a x v}
  have ht : ∀ x, Convex ℝ (t x) := by
    rintro x B ⟨h1, h2, h3⟩ B' ⟨h1', h2', h3'⟩ p q hp hq hpq
    refine ⟨fun v w => ?_, fun v hv => ?_, fun v => ?_⟩
    · simp [h1 v w, h1' v w]
    · simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, smul_eq_mul]
      rcases hp.eq_or_lt with rfl | hp
      · rw [zero_add] at hpq; subst hpq; simpa using h2' v hv
      · exact add_pos_of_pos_of_nonneg (mul_pos hp (h2 v hv)) (mul_nonneg hq (h2' v hv).le)
    · simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.smul_apply, smul_eq_mul, h3, h3']
      rw [← add_mul, hpq, one_mul]
  obtain ⟨s, hs⟩ := exists_contMDiffSection_forall_mem_convex_of_local (n := (⊤ : ℕ∞)) (I := I)
    (F_fiber := F →L[ℝ] F →L[ℝ] ℝ) (fun x => V x →L[ℝ] V x →L[ℝ] ℝ) t ht (fun x₀ => by
      set e := trivializationAt F V x₀ with he
      let P : M → (F →L[ℝ] ℝ) × F := fun y => ((a y).comp (e.symmL ℝ y), e.continuousLinearMapAt ℝ y (R y))
      refine ⟨e.baseSet, e.open_baseSet.mem_nhds (mem_baseSet_trivializationAt F V x₀),
        fun y => pull (G b (P y)) (e.continuousLinearMapAt ℝ y),
        ?_, fun y hy => ?_⟩
      · have hb : e.baseSet ⊆ (trivializationAt (F →L[ℝ] F →L[ℝ] ℝ)
            (fun x => V x →L[ℝ] V x →L[ℝ] ℝ) x₀).baseSet := fun y hy => by simp [← he, hy]
        rw [(trivializationAt (F →L[ℝ] F →L[ℝ] ℝ)
          (fun x => V x →L[ℝ] V x →L[ℝ] ℝ) x₀).contMDiffOn_section_iff e.open_baseSet hb]
        have hP : ContMDiffOn I 𝓘(ℝ, F →L[ℝ] F →L[ℝ] ℝ) ∞ (fun y => G b (P y)) e.baseSet :=
          (contDiff_G b).contMDiff.comp_contMDiffOn ((ha x₀).prodMk_space (hR x₀))
        refine hP.congr fun y hy => ?_
        ext u w
        rw [hom_trivializationAt_apply]
        simp only
        have h3 : y ∈ (trivializationAt ℝ (Bundle.Trivial M ℝ) x₀).baseSet := by simp
        refine (inCoordinates_apply_eq₂ (E₃ := Bundle.Trivial M ℝ) hy hy h3).trans ?_
        have hsy : ∀ u, e.continuousLinearMapAt ℝ y (e.symm y u) = u := fun u => by
          have := e.continuousLinearMapAt_symmL (R := ℝ) hy u
          rwa [e.symmL_apply hy] at this
        simp only [pull_apply, ← he, hsy]
        simp
      · have hP : (P y).1 (P y).2 = 1 := by
          simp only [P, ContinuousLinearMap.comp_apply, e.symmL_continuousLinearMapAt hy, haR]
        refine ⟨fun v w => G_symm b _ _, fun v hv => G_pos b fun h => hv ?_, fun v => ?_⟩
        · rw [← e.symmL_continuousLinearMapAt (R := ℝ) hy v]
          exact (congrArg (e.symmL ℝ y) h).trans (map_zero _)
        · refine (G_left b hP (e.continuousLinearMapAt ℝ y v)).trans ?_
          change a y (e.symmL ℝ y (e.continuousLinearMapAt ℝ y v)) = _
          rw [e.symmL_continuousLinearMapAt hy])
  refine ⟨⟨fun x => s x, fun x => (hs x).1, fun x => (hs x).2.1, fun x => ?_, s.contMDiff⟩,
    fun x => (hs x).2.2⟩
  -- the unit balls are bounded
  set e := trivializationAt F V x
  have hx : x ∈ e.baseSet := mem_baseSet_trivializationAt F V x
  let B : F →L[ℝ] F →L[ℝ] ℝ := pull (s x) (e.symmL ℝ x)
  have hB : ∀ u, u ≠ 0 → 0 < B u u := fun u hu => (hs x).2.1 _ fun h => hu
    ((e.continuousLinearMapAt_symmL (R := ℝ) hx u).symm.trans
      ((congrArg (e.continuousLinearMapAt ℝ x) h).trans (map_zero _)))
  have := ((NormedSpace.isVonNBounded_iff ℝ).2 (isBounded_unitBall B hB)).image (e.symmL ℝ x)
  refine this.subset ?_
  intro v hv
  refine ⟨e.continuousLinearMapAt ℝ x v, ?_, e.symmL_continuousLinearMapAt hx v⟩
  change (s x) (e.symmL ℝ x (e.continuousLinearMapAt ℝ x v)) (e.symmL ℝ x (e.continuousLinearMapAt ℝ x v)) < 1
  rwa [e.symmL_continuousLinearMapAt hx]

end MathlibExt.AdaptedMetric

end
