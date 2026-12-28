import BraidKnotOctonion.ButruilleTransitive
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import MathlibExt.ConstantRank
import MathlibExt.LocalActionRank

/-!
# The vector fields of a transitive action span the tangent spaces

Let a Lie group `G` with a countable base act smoothly and transitively on a manifold `M`. Then the
vector fields of the action span each tangent space of `M` (`surjective_actionField`).

The orbit map `g ↦ g • x` has constant rank near `1`. If the rank were less than the dimension of
`M`, then `1` would have a compact neighbourhood `C` such that `C • x` has empty interior. Countably
many translates of `C` cover `G`, so countably many translates of `C • x` cover `M`. They are closed
and have empty interior. This contradicts Baire's theorem in a chart.

With this, `lieAlgebra_of_transitive_action` states the list of Lie algebras for each transitive
group of automorphisms of a strict nearly Kähler 6-manifold.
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
/-- If the vector fields do not span the tangent space at `x`, a compact neighbourhood of `1` moves
`x` in a compact set with empty interior. -/
theorem exists_compact_orbit (x : M) (hs : ¬ Function.Surjective (actionField (V := V) G x)) :
    ∃ C ∈ 𝓝 (1 : G), IsCompact ((fun g : G => g • x) '' C) ∧
      interior ((fun g : G => g • x) '' C) = ∅ := by
  set o := chartAt E6 x x with ho
  set F : V → E6 := fun b => chartAct G x (b, o) with hF
  have hA := contDiffAt_chartAct (V := V) (G := G) hact x
  have hA2 := hA.of_le two_le_infty
  have hF1 : ContDiffAt ℝ 1 F 0 :=
    ContDiffAt.comp (0 : V) (g := chartAct (V := V) G x) (hA2.of_le one_le_two)
      (contDiffAt_id.prodMk contDiffAt_const)
  have hD : fderiv ℝ F 0 = actionField G x := ContinuousLinearMap.ext fun a => by
    rw [(hasFDerivAt_orbit hA2).fderiv]
    exact field_chartAct_center hact x a
  have hr : Module.finrank ℝ (LinearMap.range (fderiv ℝ F 0).toLinearMap) <
      Module.finrank ℝ E6 := by
    refine Submodule.finrank_lt fun h => hs ?_
    rw [hD] at h
    exact LinearMap.range_eq_top.mp h
  obtain ⟨K, -, hK, hKi⟩ := MathlibExt.ConstantRank.exists_compact_interior_image_eq_empty hF1 hr
    (finrank_range_orbit hA2 (chartAct_zero x) ((contDiffAt_chartProd hmul).of_le two_le_infty)
      (chartProd_left G) (chartProd_right G) (chartAct_mul hmul hact x))
  have hx : (chartAt E6 x).symm o = x := (chartAt E6 x).left_inv (mem_chart_source E6 x)
  have ti : Tendsto (fun b : V => ((b, o) : V × E6)) (𝓝 0) (𝓝 (0, o)) :=
    (continuous_id.prodMk continuous_const).tendsto _
  have g1 : ∀ᶠ b in 𝓝 (0 : V), (unitChart b : G) • x ∈ (chartAt E6 x).source :=
    (ti.eventually (eventually_chart (V := V) (G := G) hact x)).mono fun b hb => by
      have := hb.2.1
      rwa [hx] at this
  have g2 : ∀ᶠ b in 𝓝 (0 : V), chartAt V (1 : G) 1 + b ∈ (chartAt V (1 : G)).target :=
    (continuous_const.add continuous_id).continuousAt.eventually (by
      change ∀ᶠ y in 𝓝 (chartAt V (1 : G) 1 + 0), _
      rw [add_zero]
      exact (chartAt V (1 : G)).open_target.mem_nhds (mem_chart_target V 1))
  obtain ⟨K', hK', hsub, hKc⟩ := local_compact_nhds (inter_mem hK (g1.and g2))
  have himg : (fun g : G => g • x) '' (unitChart '' K') =
      (fun b : V => (unitChart b : G) • x) '' K' :=
    Set.image_image _ _ _
  refine ⟨unitChart '' K', ?_, ?_, ?_⟩
  · have c1 : Tendsto (fun g : G => chartAt V (1 : G) g - chartAt V (1 : G) 1) (𝓝 1) (𝓝 0) := by
      have := ((chartAt V (1 : G)).continuousAt (mem_chart_source V 1)).tendsto.sub_const
        (chartAt V (1 : G) 1)
      rwa [sub_self] at this
    filter_upwards [c1 hK', (chartAt V (1 : G)).open_source.mem_nhds (mem_chart_source V 1)]
      with g h1 h2
    refine ⟨_, h1, ?_⟩
    rw [unitChart, add_sub_cancel, (chartAt V (1 : G)).left_inv h2]
  · rw [himg]
    refine hKc.image_of_continuousOn ?_
    have c1 : ContinuousOn (unitChart : V → G) K' :=
      (chartAt V (1 : G)).continuousOn_symm.comp
        (continuous_const.add continuous_id).continuousOn fun b hb => (hsub hb).2.2
    exact (hact.continuous.comp_continuousOn (c1.prodMk continuousOn_const) :)
  · rw [himg, Set.eq_empty_iff_forall_notMem]
    intro y hy
    have hsS : interior ((fun b : V => (unitChart b : G) • x) '' K') ⊆ (chartAt E6 x).source := by
      refine interior_subset.trans ?_
      rintro _ ⟨b, hb, rfl⟩
      exact (hsub hb).2.1
    have hopen := (chartAt E6 x).isOpen_image_of_subset_source isOpen_interior hsS
    have hle : chartAt E6 x '' interior ((fun b : V => (unitChart b : G) • x) '' K') ⊆ F '' K := by
      rintro _ ⟨z, hz, rfl⟩
      obtain ⟨b, hb, rfl⟩ := interior_subset hz
      refine ⟨b, (hsub hb).1, ?_⟩
      change chartAt E6 x ((unitChart b : G) • (chartAt E6 x).symm o) = _
      rw [hx]
    have := interior_maximal hle hopen ⟨y, hy, rfl⟩
    rw [hKi] at this
    exact this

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

variable {S : NKStructure M} (haut : ∀ h : G, IsNKMap S S fun y => h • y)
  {L : Type*} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]

include hmul hact haut in
/-- **The transitive groups of automorphisms of a strict nearly Kähler 6-manifold.** The group `G`
has a countable base and acts transitively and almost effectively. Then `G` has dimension at most
`7`, or its Lie algebra is `𝔰𝔲(3)`, `𝔰𝔬(3)³`, `𝔰𝔭(2)` or `𝔤₂`. -/
theorem lieAlgebra_of_transitive_action [T2Space M] [ConnectedSpace M] [SecondCountableTopology G]
    (htr : ∀ x y : M, ∃ g : G, g • x = y)
    (heff : ∀ a : V, (∀ x : M, actionField G x a = 0) → a = 0) (e : L ≃ₗ[ℝ] V)
    (he : IsLieAlgebraOf G e) :
    Module.finrank ℝ L ≤ 7 ∨
    (Module.finrank ℝ L = 8 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ FlagModel.Su3)) ∨
    (Module.finrank ℝ L = 9 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ Triple (So3 ℝ))) ∨
    (Module.finrank ℝ L = 10 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ TwistorModel.Sp2)) ∨
    (Module.finrank ℝ L = 14 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ MathlibExt.ThreeSymmetric.G2 ℝ ℂ)) :=
  lieAlgebra_of_transitive hmul hact haut (surjective_actionField hmul hact htr) heff e he

end QOU.Eightfold.ButruilleNK
