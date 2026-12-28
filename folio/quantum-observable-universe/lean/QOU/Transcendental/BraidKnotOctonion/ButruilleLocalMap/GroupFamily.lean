import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap
import QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap.ChartLocalGroup
import QOU.Transcendental.MathlibExt.LocalGroupMap

/-!
# A map to a Lie group of automorphisms gives an orbit family

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`. Let `ψ` be a map to the
chart of a Lie group `G` at the unit, with the logarithmic derivative `Θ`. If `G` acts by
automorphisms, then the elements `ψ a` form an orbit family with the form `actionField G x ∘ Θ`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.exists_groupFamily`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {G : Type*} [TopologicalSpace G] [ChartedSpace V G] [Group G]
  {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] [MulAction G M]
  [IsManifold 𝓘(ℝ, V) ∞ G]
  {W : Type*} [NormedAddCommGroup W] [NormedSpace ℝ W]

/-- **A map to a Lie group of automorphisms gives an orbit family.** -/
theorem exists_groupFamily
    (hmul : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, V)) 𝓘(ℝ, V) ∞ fun p : G × G => p.1 * p.2)
    (hact : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, E6)) 𝓘(ℝ, E6) ∞ fun p : G × M => p.1 • p.2)
    {S : NKStructure M} (haut : ∀ h : G, IsNKMap S S fun y => h • y) {Θ : W → W →L[ℝ] V}
    {ψ : W → V} (h0 : ψ 0 = 0) (hψ : ∀ᶠ a in 𝓝 0, ContDiffAt ℝ ∞ ψ a ∧
      HasFDerivAt ψ ((leftField (chartProd G) (ψ a)).comp (Θ a)) a) (x : M) :
    ∃ B : W → M ≃ₜ M, IsOrbitFamily S x B fun a => (actionField G x).comp (Θ a) := by
  obtain ⟨s1, s2, s3, -⟩ := chart_localGroup (V := V) (G := G) hmul
  let B (a : W) : M ≃ₜ M :=
    { toFun := fun y => (unitChart (ψ a) : G) • y
      invFun := fun y => (unitChart (ψ a) : G)⁻¹ • y
      left_inv := inv_smul_smul _
      right_inv := smul_inv_smul _
      continuous_toFun := (haut _).1.continuous
      continuous_invFun := (haut _).1.continuous }
  have cψ : Tendsto ψ (𝓝 0) (𝓝 0) := by
    simpa only [h0] using hψ.self_of_nhds.1.continuousAt.tendsto
  have orb : ContMDiff 𝓘(ℝ, V) 𝓘(ℝ, E6) ∞ fun g : G => g • x :=
    hact.comp (contMDiff_id.prodMk contMDiff_const)
  have c1 : Tendsto (fun v : V => (v, (0 : V))) (𝓝 0) (𝓝 (0, 0)) :=
    (Continuous.prodMk_left (0 : V)).tendsto 0
  -- the derivative of the orbit in the chart of the group
  have key : ∀ᶠ v in 𝓝 (0 : V), ∀ ξ : V,
      mfderiv 𝓘(ℝ, V) 𝓘(ℝ, E6) (fun v : V => (unitChart v : G) • x) v
        (leftField (chartProd G) v ξ) =
      mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (fun y : M => (unitChart v : G) • y) x (actionField G x ξ) := by
    filter_upwards [s1, c1.eventually s2, c1.eventually s3.eventually_nhds,
      chartProd_right (V := V) G] with v k1 k2 k3 k4 ξ
    have d1 : HasMFDerivAt 𝓘(ℝ, V) 𝓘(ℝ, V) (fun z : V => chartProd G (v, z)) 0
        (show V →L[ℝ] V from leftField (chartProd G) v) := by
      have q : HasFDerivAt (fun z : V => chartProd G (v, z)) (leftField (chartProd G) v) 0 :=
        HasFDerivAt.comp (0 : V) (k2.differentiableAt (by simp)).hasFDerivAt
          ((hasFDerivAt_const v (0 : V)).prodMk (hasFDerivAt_id (0 : V)))
      exact q.hasMFDerivAt
    have d2 : HasMFDerivAt 𝓘(ℝ, V) 𝓘(ℝ, E6) (fun v : V => (unitChart v : G) • x)
        (chartProd G (v, 0)) (mfderiv 𝓘(ℝ, V) 𝓘(ℝ, E6) (fun v : V => (unitChart v : G) • x) v) := by
      rw [k4]
      exact ((ContMDiffAt.comp (I' := 𝓘(ℝ, V)) v (g := fun g : G => g • x)
        orb.contMDiffAt k1).mdifferentiableAt (by simp)).hasMFDerivAt
    have d3 : HasMFDerivAt 𝓘(ℝ, V) 𝓘(ℝ, E6) (fun z : V => (unitChart z : G) • x) 0
        ((actionField G x).comp (ContinuousLinearMap.id ℝ V)) := by
      refine HasMFDerivAt.comp (I' := 𝓘(ℝ, V)) (0 : V) (g := fun g : G => g • x) ?_
        hasMFDerivAt_unitChart
      rw [unitChart_zero]
      exact (orb.contMDiffAt.mdifferentiableAt (by simp)).hasMFDerivAt
    have d4 : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) (fun y : M => (unitChart v : G) • y)
        ((unitChart (0 : V) : G) • x)
        (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (fun y : M => (unitChart v : G) • y) x) := by
      rw [unitChart_zero, one_smul]
      exact ((haut _).1.contMDiffAt.mdifferentiableAt (by simp)).hasMFDerivAt
    have c2 : Tendsto (fun z : V => (v, z)) (𝓝 0) (𝓝 (v, 0)) :=
      (Continuous.prodMk_right v).tendsto 0
    have d5 := hasMFDerivAt_unique (d2.comp (0 : V) d1)
      ((d4.comp (0 : V) d3).congr_of_eventuallyEq (by
        filter_upwards [c2.eventually k3] with z hz
        change (unitChart (chartProd G (v, z)) : G) • x = _
        rw [hz, mul_smul]; rfl))
    exact DFunLike.congr_fun d5 ξ
  refine ⟨B, fun z => ?_, Eventually.of_forall fun a => ⟨haut _, haut _⟩, ?_, ?_⟩
  · change (unitChart (ψ 0) : G) • z = z
    rw [h0, unitChart_zero, one_smul]
  · filter_upwards [hψ, cψ.eventually s1] with a k1 k2
    exact ContMDiffAt.comp (I' := 𝓘(ℝ, V)) a (g := fun g : G => g • x) orb.contMDiffAt
      (ContMDiffAt.comp (I' := 𝓘(ℝ, V)) a (g := (unitChart : V → G)) k2 k1.1.contMDiffAt)
  · filter_upwards [hψ, cψ.eventually s1, cψ.eventually key] with a k1 k2 k3
    have d1 : HasMFDerivAt 𝓘(ℝ, V) 𝓘(ℝ, E6) (fun v : V => (unitChart v : G) • x) (ψ a)
        (mfderiv 𝓘(ℝ, V) 𝓘(ℝ, E6) (fun v : V => (unitChart v : G) • x) (ψ a)) :=
      ((ContMDiffAt.comp (I' := 𝓘(ℝ, V)) (ψ a) (g := fun g : G => g • x)
        orb.contMDiffAt k2).mdifferentiableAt (by simp)).hasMFDerivAt
    refine (d1.comp a (hasMFDerivAt_iff_hasFDerivAt.mpr k1.2)).congr_mfderiv ?_
    exact ContinuousLinearMap.ext fun w => k3 (Θ a w)

end QOU.Eightfold.ButruilleNK
