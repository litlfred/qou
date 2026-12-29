import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive
import Mathlib.Topology.Baire.CompleteMetrizable
import Mathlib.Topology.Baire.Lemmas
import QOU.Transcendental.MathlibExt.ConstantRank
import QOU.Transcendental.MathlibExt.LocalActionRank

/-!
# Step 1 of 3: `exists_compact_orbit`

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleTransitiveSpan`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.exists_compact_orbit`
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
  have hA2 := hA.of_le MathlibExt.two_le_infty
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
    (finrank_range_orbit hA2 (chartAct_zero x) ((contDiffAt_chartProd hmul).of_le MathlibExt.two_le_infty)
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

end QOU.Eightfold.ButruilleNK
