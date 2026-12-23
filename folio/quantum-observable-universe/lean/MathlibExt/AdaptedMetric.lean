import Mathlib.Analysis.Normed.Module.FiniteDimension
import Mathlib.Geometry.Manifold.PartitionOfUnity
import Mathlib.Geometry.Manifold.VectorBundle.Riemannian

/-!
# A Riemannian metric in which a given field is dual to a given form

Let `V` be a real vector bundle of finite rank over a σ-compact Hausdorff manifold, `a` a field of linear
forms on the fibres and `R` a section with `a R = 1`, both smooth in the trivialisations. Then there is a
smooth Riemannian metric `g` on `V` with `g (R, ·) = a` (`exists_metric`). In a trivialisation with
coordinates `c i` the metric is `a ⊗ a + ∑ i, f i ⊗ f i` with `f i = c i - c i (R) a`, and the metrics with
`g (R, ·) = a` form a convex set, so a partition of unity glues the local ones.
-/

set_option autoImplicit false

open Bundle Set Topology Manifold ContDiff Bornology

noncomputable section

namespace MathlibExt.AdaptedMetric

section model

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace ℝ F] {ι : Type*} [Fintype ι]
  (b : Module.Basis ι ℝ F) [FiniteDimensional ℝ F]

/-- The coordinate forms. -/
def co (i : ι) : F →L[ℝ] ℝ := (b.coord i).toContinuousLinearMap

/-- The coordinate forms, corrected so that they vanish on `r`. -/
def corr (p : (F →L[ℝ] ℝ) × F) (i : ι) : F →L[ℝ] ℝ := co b i - co b i p.2 • p.1

/-- The metric `a ⊗ a + ∑ i, f i ⊗ f i` on the model space. -/
def G (p : (F →L[ℝ] ℝ) × F) : F →L[ℝ] F →L[ℝ] ℝ :=
  p.1.smulRight p.1 + ∑ i, (corr b p i).smulRight (corr b p i)

theorem G_apply (p : (F →L[ℝ] ℝ) × F) (u w : F) :
    G b p u w = p.1 u * p.1 w + ∑ i, corr b p i u * corr b p i w := by
  simp [G, ContinuousLinearMap.sum_apply]

theorem contDiff_G : ContDiff ℝ ∞ (G b) := by
  have hc : ∀ i, ContDiff ℝ ∞ fun p : (F →L[ℝ] ℝ) × F => corr b p i := fun i =>
    contDiff_const.sub (((co b i).contDiff.comp contDiff_snd).smul contDiff_fst)
  have hs : ∀ {f : (F →L[ℝ] ℝ) × F → F →L[ℝ] ℝ}, ContDiff ℝ ∞ f →
      ContDiff ℝ ∞ fun p => (f p).smulRight (f p) := fun hf => hf.smulRight hf
  exact (hs contDiff_fst).add (ContDiff.sum fun i _ => hs (hc i))

variable {p : (F →L[ℝ] ℝ) × F}

theorem G_symm (u w : F) : G b p u w = G b p w u := by
  simp only [G_apply, mul_comm]

theorem G_left (hp : p.1 p.2 = 1) (w : F) : G b p p.2 w = p.1 w := by
  have : ∀ i, corr b p i p.2 = 0 := fun i => by simp [corr, hp]
  simp [G_apply, this, hp]

theorem G_pos {u : F} (hu : u ≠ 0) : 0 < G b p u u := by
  rw [G_apply]
  have h0 : 0 ≤ ∑ i, corr b p i u * corr b p i u := Finset.sum_nonneg fun i _ => mul_self_nonneg _
  rcases eq_or_ne (p.1 u) 0 with h | h
  · refine lt_of_le_of_ne (add_nonneg (mul_self_nonneg _) h0) fun h1 => hu ?_
    have h2 : ∑ i, corr b p i u * corr b p i u = 0 := by rw [h] at h1; linarith
    rw [Finset.sum_eq_zero_iff_of_nonneg fun i _ => mul_self_nonneg _] at h2
    refine b.repr.map_eq_zero_iff.1 (Finsupp.ext fun i => ?_)
    have := mul_self_eq_zero.1 (h2 i (Finset.mem_univ i))
    simpa [corr, h, co] using this
  · exact add_pos_of_pos_of_nonneg (mul_self_pos.2 h) h0

omit [Fintype ι] in
/-- The unit ball of a positive definite form on a finite-dimensional space is bounded. -/
theorem isBounded_unitBall (B : F →L[ℝ] F →L[ℝ] ℝ) (hB : ∀ u, u ≠ 0 → 0 < B u u) :
    IsBounded {u : F | B u u < 1} := by
  rcases subsingleton_or_nontrivial F with hF | hF
  · exact (Set.toFinite _).isBounded
  have hc : Continuous fun u : F => B u u := by fun_prop
  obtain ⟨u₀, hu₀, hmin⟩ := (isCompact_sphere (0 : F) 1).exists_isMinOn
    (NormedSpace.sphere_nonempty.2 zero_le_one) hc.continuousOn
  have hu₀' : u₀ ≠ 0 := by rintro rfl; simp at hu₀
  set c := B u₀ u₀ with hcdef
  have hc0 : 0 < c := hB _ hu₀'
  have key : ∀ u : F, c * ‖u‖ ^ 2 ≤ B u u := fun u => by
    rcases eq_or_ne u 0 with rfl | hu
    · simp
    · have hn : ‖u‖ ≠ 0 := norm_ne_zero_iff.2 hu
      have h1 : ‖u‖⁻¹ • u ∈ Metric.sphere (0 : F) 1 := by
        rw [mem_sphere_zero_iff_norm, norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ hn]
      have h2 : c ≤ B (‖u‖⁻¹ • u) (‖u‖⁻¹ • u) := hmin h1
      simp only [map_smul, ContinuousLinearMap.smul_apply, smul_eq_mul] at h2
      have h3 : B u u = ‖u‖ ^ 2 * (‖u‖⁻¹ * (‖u‖⁻¹ * B u u)) := by field_simp
      rw [h3, mul_comm]
      exact mul_le_mul_of_nonneg_left h2 (by positivity)
  refine (Metric.isBounded_closedBall (x := (0 : F)) (r := 1 + 1 / c)).subset fun u hu => ?_
  rw [mem_closedBall_zero_iff]
  have h1 := (key u).trans_lt hu
  have h2 : ‖u‖ ^ 2 < 1 / c := by rw [lt_div_iff₀ hc0, mul_comm]; exact h1
  nlinarith [norm_nonneg u, sq_nonneg (‖u‖ - 1), one_div_pos.2 hc0]

end model

/-- The pullback of a bilinear form along a linear map. -/
def pull {A B : Type*} [AddCommGroup A] [Module ℝ A] [TopologicalSpace A] [IsTopologicalAddGroup A]
    [ContinuousSMul ℝ A] [AddCommGroup B] [Module ℝ B] [TopologicalSpace B] [IsTopologicalAddGroup B]
    [ContinuousSMul ℝ B] (g : B →L[ℝ] B →L[ℝ] ℝ) (L : A →L[ℝ] B) : A →L[ℝ] A →L[ℝ] ℝ :=
  (ContinuousLinearMap.precomp ℝ L).comp (g.comp L)

theorem pull_apply {A B : Type*} [AddCommGroup A] [Module ℝ A] [TopologicalSpace A]
    [IsTopologicalAddGroup A] [ContinuousSMul ℝ A] [AddCommGroup B] [Module ℝ B] [TopologicalSpace B]
    [IsTopologicalAddGroup B] [ContinuousSMul ℝ B] (g : B →L[ℝ] B →L[ℝ] ℝ) (L : A →L[ℝ] B) (v w : A) :
    pull g L v w = g (L v) (L w) := rfl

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
  classical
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
  obtain ⟨s, hs⟩ := exists_contMDiffOn_section_forall_mem_convex_of_local (n := (⊤ : ℕ∞)) I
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
          simpa using this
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
