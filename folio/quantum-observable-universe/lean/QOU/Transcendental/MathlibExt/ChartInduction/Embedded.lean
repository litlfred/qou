import MathlibExt.OpenInduction
import QOU.Transcendental.MathlibExt.ChartInduction.SmallBall

/-!
# Induction over chart-convex open sets of a compact embedded manifold

Let `Y` be compact, embedded in an inner product space, with a chart at each point in which the
embedding is twice differentiable and immersive. A property of open sets of `Y` that holds for `∅`,
passes from `A`, `B`, `A ∩ B` to `A ∪ B`, and holds near each `y` for the open sets that are convex in
the chart at `y`, holds for `Y` (`chart_induction_of_embedding`).

**Why.** Fix a small radius `r`. The sets cut out by finitely many balls of radius `r` with centres on `Y`
are closed under intersection. If such a set is not empty, then all the centres are close to one point,
so in the chart there it is an intersection of convex sets (`exists_ball_convex`). By compactness
finitely many balls cover `Y`.

Archimedean step: T3 chart_induction_of_embedding
-/

set_option autoImplicit false

namespace MathlibExt.ChartInduction

open Set Topology Metric

/-- **Induction over chart-convex open sets**, for an embedded compact manifold. -/
theorem chart_induction_of_embedding {Y E H : Type*} [TopologicalSpace Y] [CompactSpace Y]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [NormedAddCommGroup H]
    [InnerProductSpace ℝ H] {ι : Y → H} (hι : IsEmbedding ι) (ψ : Y → OpenPartialHomeomorph Y E)
    (hy : ∀ y, y ∈ (ψ y).source) (hsm : ∀ y, ContDiffAt ℝ 2 (ι ∘ (ψ y).symm) (ψ y y))
    (hinj : ∀ y, Function.Injective (fderiv ℝ (ι ∘ (ψ y).symm) (ψ y y))) {Q : Set Y → Prop}
    (h0 : Q ∅) (hglue : ∀ A B, IsOpen A → IsOpen B → Q A → Q B → Q (A ∩ B) → Q (A ∪ B))
    (hQ : ∀ y, ∃ U ∈ 𝓝 y, ∀ W ⊆ U, IsOpen W → W.Nonempty → W ⊆ (ψ y).source →
      Convex ℝ (ψ y '' W) → Q W) : Q univ := by
  choose U hU hQU using hQ
  choose ε hε hball using fun y => exists_ball_convex hι (ψ y) (hy y) (hsm y) (hinj y) (hU y)
  -- a radius that works at all points
  obtain ⟨r, hr, hleb⟩ : ∃ r > 0, ∀ z : Y, ∃ y, 3 * r ≤ ε y ∧ ‖ι z - ι y‖ + 3 * r ≤ ε y := by
    obtain ⟨t, ht⟩ := isCompact_univ.elim_nhds_subcover (fun y => ι ⁻¹' ball (ι y) (ε y / 2))
      fun y _ => (hι.continuous.isOpen_preimage _ isOpen_ball).mem_nhds
        (mem_ball_self (half_pos (hε y)))
    rcases t.eq_empty_or_nonempty with rfl | hne
    · refine ⟨1, one_pos, fun z => ?_⟩
      simpa using ht.2 (mem_univ z)
    refine ⟨t.inf' hne ε / 6, div_pos ((Finset.lt_inf'_iff hne).2 fun y _ => hε y) (by norm_num),
      fun z => ?_⟩
    obtain ⟨y, hyt, hz⟩ := mem_iUnion₂.1 (ht.2 (mem_univ z))
    have h1 : t.inf' hne ε ≤ ε y := Finset.inf'_le _ hyt
    have h2 : ‖ι z - ι y‖ < ε y / 2 := by simpa [dist_eq_norm] using hz
    exact ⟨y, by linarith [hε y], by linarith⟩
  let N : Set Y → Set Y := fun T => ⋂ c ∈ T, {z | ‖ι z - ι c‖ < r}
  have hopen1 : ∀ c, IsOpen {z | ‖ι z - ι c‖ < r} := fun c =>
    isOpen_lt (hι.continuous.sub continuous_const).norm continuous_const
  have hopen : ∀ T : Set Y, T.Finite → IsOpen (N T) := fun T hT =>
    hT.isOpen_biInter fun c _ => hopen1 c
  have hN : ∀ T : Set Y, T.Finite → T.Nonempty → Q (N T) := fun T hTf hT => by
    rcases (N T).eq_empty_or_nonempty with he | ⟨w, hw⟩
    · rwa [he]
    obtain ⟨y, hy1, hy2⟩ := hleb w
    have hcy : ∀ c ∈ T, ‖ι c - ι y‖ < ε y := fun c hc => by
      have h1 : ‖ι w - ι c‖ < r := mem_iInter₂.1 hw c hc
      calc ‖ι c - ι y‖ = ‖(ι w - ι y) - (ι w - ι c)‖ := by congr 1; abel
        _ ≤ ‖ι w - ι y‖ + ‖ι w - ι c‖ := norm_sub_le _ _
        _ < ε y := by linarith
    have hB : ∀ c ∈ T, {z | ‖ι z - ι c‖ < r} ⊆ U y ∩ (ψ y).source ∧
        Convex ℝ (ψ y '' {z | ‖ι z - ι c‖ < r}) := fun c hc =>
      hball y (ι c) (hcy c hc) r (by linarith)
    obtain ⟨c₀, hc₀⟩ := hT
    have hsub : N T ⊆ U y ∩ (ψ y).source := (biInter_subset_of_mem hc₀).trans (hB c₀ hc₀).1
    refine hQU y (N T) (hsub.trans inter_subset_left) (hopen T hTf) ⟨w, hw⟩
      (hsub.trans inter_subset_right) ?_
    have himage : ψ y '' N T = ⋂ c ∈ T, ψ y '' {z | ‖ι z - ι c‖ < r} := by
      ext u
      constructor
      · rintro ⟨z, hz, rfl⟩
        exact mem_iInter₂.2 fun c hc => ⟨z, mem_iInter₂.1 hz c hc, rfl⟩
      · intro hu
        obtain ⟨z, hz, rfl⟩ := mem_iInter₂.1 hu c₀ hc₀
        refine ⟨z, mem_iInter₂.2 fun c hc => ?_, rfl⟩
        obtain ⟨z', hz', e⟩ := mem_iInter₂.1 hu c hc
        rwa [← (ψ y).injOn ((hB c hc).1 hz').2 ((hB c₀ hc₀).1 hz).2 e]
    rw [himage]
    exact convex_iInter₂ fun c hc => (hB c hc).2
  obtain ⟨t, ht⟩ := isCompact_univ.elim_nhds_subcover (fun c => {z | ‖ι z - ι c‖ < r})
    fun c _ => (hopen1 c).mem_nhds (by simpa using hr)
  let f : Fin t.card → Y := fun i => (t.equivFin.symm i : Y)
  have hcov : univ = ⋃ i ∈ (Finset.univ : Finset (Fin t.card)), N {f i} := by
    refine (univ_subset_iff.1 fun z hz => ?_).symm
    obtain ⟨c, hc, h⟩ := mem_iUnion₂.1 (ht.2 hz)
    exact mem_iUnion₂.2 ⟨t.equivFin ⟨c, hc⟩, Finset.mem_univ _, by simpa [N, f] using h⟩
  rw [hcov]
  refine OpenInduction.biUnion_mem (𝒢 := {W | ∃ T : Set Y, T.Finite ∧ T.Nonempty ∧ W = N T}) h0 hglue
    (by rintro _ ⟨T, hT, -, rfl⟩; exact hopen T hT) ?_
    (by rintro _ ⟨T, hTf, hT, rfl⟩; exact hN T hTf hT) Finset.univ
    (fun i => N {f i}) fun i _ => ⟨{f i}, finite_singleton _, singleton_nonempty _, rfl⟩
  rintro _ ⟨T, hTf, hT, rfl⟩ _ ⟨T', hTf', -, rfl⟩
  exact ⟨T ∪ T', hTf.union hTf', hT.mono subset_union_left, by
    ext z; simp only [N, mem_inter_iff, mem_iInter, mem_union, or_imp, forall_and]⟩

end MathlibExt.ChartInduction
