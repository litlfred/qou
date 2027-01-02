import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitiveSpan.ExistsCompactOrbit

/-!
# Step 2 of 3: `surjective_actionField`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitiveSpan`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.surjective_actionField`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction MathlibExt.ThreeSymmetric

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [FiniteDimensional ℝ V]
  {G : Type*} [TopologicalSpace G] [ChartedSpace V G] [Group G]
  {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] [MulAction G M]
  [IsManifold 𝓘(ℝ, V) ∞ G] [IsManifold 𝓘(ℝ, E6) ∞ M]
  (hmul : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, V)) 𝓘(ℝ, V) ∞ fun p : G × G => p.1 * p.2)
  (hact : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, E6)) 𝓘(ℝ, E6) ∞ fun p : G × M => p.1 • p.2)

include hmul hact in
/-- **The vector fields of a transitive action span each tangent space.** -/
theorem surjective_actionField [T2Space M] [SecondCountableTopology G]
    (htr : ∀ x y : M, ∃ g : G, g • x = y) (x : M) :
    Function.Surjective (actionField (V := V) G x) := by
  by_contra hs
  obtain ⟨C, hC, hCc, hCi⟩ := exists_compact_orbit hmul hact x hs
  set S := (fun g : G => g • x) '' C with hS
  have cact : ∀ g : G, Continuous fun y : M => g • y := fun g =>
    hact.continuous.comp (continuous_const.prodMk continuous_id)
  have cmul : ∀ g : G, Continuous fun h : G => g * h := fun g =>
    hmul.continuous.comp (continuous_const.prodMk continuous_id)
  -- the translates of `S`
  let T : G → Set M := fun g => (fun y => g⁻¹ • y) ⁻¹' S
  have hTc : ∀ g, IsClosed (T g) := fun g => hCc.isClosed.preimage (cact g⁻¹)
  have hTi : ∀ g, ∀ U : Set M, IsOpen U → U ⊆ T g → U = ∅ := fun g U hU hUT => by
    refine Set.eq_empty_iff_forall_notMem.mpr fun y hy => ?_
    have h1 : (fun z : M => g • z) ⁻¹' U ⊆ S := fun z hz => by
      have : g⁻¹ • g • z ∈ S := hUT hz
      rwa [inv_smul_smul] at this
    have h2 : g⁻¹ • y ∈ (fun z : M => g • z) ⁻¹' U := by
      change g • g⁻¹ • y ∈ U
      rwa [smul_inv_smul]
    have h3 := interior_maximal h1 (hU.preimage (cact g)) h2
    rw [hCi] at h3
    exact h3
  obtain ⟨s, hsc, hsU⟩ := TopologicalSpace.countable_cover_nhds
    (f := fun g : G => (fun h => g⁻¹ * h) ⁻¹' C) fun g =>
      (cmul g⁻¹).continuousAt.preimage_mem_nhds (by rwa [inv_mul_cancel])
  have hcov : ∀ y : M, ∃ g : s, y ∈ T g := fun y => by
    obtain ⟨h, rfl⟩ := htr x y
    have : h ∈ ⋃ g ∈ s, (fun h => g⁻¹ * h) ⁻¹' C := by rw [hsU]; trivial
    obtain ⟨g, hg, hh⟩ := Set.mem_iUnion₂.mp this
    exact ⟨⟨g, hg⟩, g⁻¹ * h, hh, mul_smul _ _ _⟩
  -- Baire's theorem in the chart at `x`
  set o := chartAt E6 x x with ho
  obtain ⟨ρ, hρ, hball⟩ := Metric.nhds_basis_closedBall.mem_iff.mp
    ((chartAt E6 x).open_target.mem_nhds (mem_chart_target E6 x))
  have := hsc.to_subtype
  let Q : Option s → Set E6 := fun i => i.elim {u | ρ ≤ dist u o} fun g =>
    Metric.closedBall o ρ ∩ (chartAt E6 x).symm ⁻¹' T g
  have hQc : ∀ i, IsClosed (Q i) := by
    rintro (_ | g)
    · exact isClosed_le continuous_const (continuous_id.dist continuous_const)
    · exact ((chartAt E6 x).continuousOn_symm.mono hball).preimage_isClosed_of_isClosed
        Metric.isClosed_closedBall (hTc g)
  have hQU : ⋃ i, Q i = Set.univ := by
    refine Set.eq_univ_of_forall fun u => Set.mem_iUnion.mpr ?_
    rcases le_total ρ (dist u o) with h | h
    · exact ⟨none, h⟩
    · obtain ⟨g, hg⟩ := hcov ((chartAt E6 x).symm u)
      exact ⟨some g, h, hg⟩
  obtain ⟨u, hu1, hu2⟩ := (dense_iUnion_interior_of_closed hQc hQU).inter_open_nonempty
    (Metric.ball o ρ) Metric.isOpen_ball ⟨o, Metric.mem_ball_self hρ⟩
  obtain ⟨i, hi⟩ := Set.mem_iUnion.mp hu2
  rcases i with _ | g
  · have h : u ∈ Q none := interior_subset hi
    exact (not_le.mpr (Metric.mem_ball.mp hu1)) h
  · have hsub : interior (Q (some g)) ⊆ (chartAt E6 x).symm.source :=
      interior_subset.trans (Set.inter_subset_left.trans hball)
    have h1 := (chartAt E6 x).symm.isOpen_image_of_subset_source isOpen_interior hsub
    have h2 := hTi g _ h1 (by
      rintro _ ⟨w, hw, rfl⟩
      exact (interior_subset hw).2)
    exact (Set.eq_empty_iff_forall_notMem.mp h2) _ ⟨u, hi, rfl⟩

end QOU.Eightfold.ButruilleNK
