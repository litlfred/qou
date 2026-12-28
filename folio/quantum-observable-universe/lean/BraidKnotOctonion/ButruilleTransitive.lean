import BraidKnotOctonion.ButruilleHomogeneousNearlyKahler
import Mathlib.Geometry.Manifold.ContMDiff.Atlas
import Mathlib.Geometry.Manifold.ContMDiff.NormedSpace
import Mathlib.Geometry.Manifold.MFDeriv.Atlas
import MathlibExt.ThreeSymmetricAction
import MathlibExt.ThreeSymmetricIdentification

/-!
# Lie groups that act transitively on a nearly Kähler 6-manifold

Let a Lie group `G` act on a strict nearly Kähler 6-manifold `X` by automorphisms. Let the vector
fields of its Lie algebra `L` span each tangent space, and let only `0` in `L` have the vector field
`0`. This file proves that `L` is a nearly Kähler pair (`exists_isNearlyKahlerPair`). So the
stabiliser of a point has dimension `≤ 1`, `2`, `3`, `4` or `8`, and in the last four cases `L` is
`𝔰𝔲(3)`, `𝔰𝔬(3)³`, `𝔰𝔭(2)` or `𝔤₂` (`lieAlgebra_of_transitive`). The group is not assumed compact.
If `G` has a countable base and acts transitively, then the vector fields span each tangent space
(`surjective_actionField` in `ButruilleTransitiveSpan`).

The proof writes the product and the action in the preferred charts and applies
`MathlibExt.LocalAction.exists_pair_of_effective_action` at a point where `∇J ≠ 0`. A vector field
of `L` that vanishes near one point vanishes on `X`, because `X` is connected and a field that
preserves the metric is determined by its value and its first derivative at a point.

## References

* J.-B. Butruille, *Homogeneous nearly Kähler manifolds*, §5.
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction MathlibExt.ThreeSymmetric

/-! ## Charts -/

section chart

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] {N : Type*} [TopologicalSpace N]
  [ChartedSpace E N]

/-- The differential of the preferred chart at `x` is the identity at `x`. -/
theorem hasMFDerivAt_chartAt (x : N) :
    HasMFDerivAt 𝓘(ℝ, E) 𝓘(ℝ, E) (chartAt E x) x (ContinuousLinearMap.id ℝ E) := by
  refine ⟨(chartAt E x).continuousAt (mem_chart_source E x), ?_⟩
  refine (hasFDerivWithinAt_id _ _).congr_of_eventuallyEq ?_ ?_
  · refine mem_nhdsWithin_of_mem_nhds (Filter.mem_of_superset
      ((chartAt E x).open_target.mem_nhds (mem_chart_target E x)) fun u hu => ?_)
    simp [writtenInExtChartAt, (chartAt E x).right_inv hu]
  · simp [writtenInExtChartAt]

variable [IsManifold 𝓘(ℝ, E) ∞ N]

theorem mdiff_chart (x : N) : (chartAt E x).MDifferentiable 𝓘(ℝ, E) 𝓘(ℝ, E) := by
  have : IsManifold 𝓘(ℝ, E) 1 N := IsManifold.of_le (n := ∞) (by simp)
  exact mdifferentiable_chart x

/-- The differential of the inverse chart is the identity at the image of `x`. -/
theorem mfderiv_chartAt_symm (x : N) :
    (mfderiv 𝓘(ℝ, E) 𝓘(ℝ, E) (chartAt E x).symm (chartAt E x x) : E →L[ℝ] E) =
      ContinuousLinearMap.id ℝ E := by
  have h := (mdiff_chart x).symm_comp_deriv (mem_chart_source E x)
  rw [(hasMFDerivAt_chartAt x).mfderiv] at h
  exact h

end chart

theorem two_le_infty : (2 : WithTop ℕ∞) ≤ ∞ :=
  WithTop.coe_le_coe.2 (le_top : (2 : ℕ∞) ≤ ⊤)

theorem three_le_infty : (3 : WithTop ℕ∞) ≤ ∞ :=
  WithTop.coe_le_coe.2 (le_top : (3 : ℕ∞) ≤ ⊤)

/-- A map to linear maps on a finite-dimensional space is smooth if its values are smooth. -/
theorem contDiffAt_clm_of_apply {D E F : Type*} [NormedAddCommGroup D] [NormedSpace ℝ D]
    [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F] [NormedSpace ℝ F]
    [FiniteDimensional ℝ E] {n : WithTop ℕ∞} {f : D → E →L[ℝ] F} {x : D}
    (h : ∀ y, ContDiffAt ℝ n (fun u => f u y) x) : ContDiffAt ℝ n f x := by
  let d := Module.finrank ℝ E
  have hd : d = Module.finrank ℝ (Fin d → ℝ) := (Module.finrank_fin_fun ℝ).symm
  let e₁ := ContinuousLinearEquiv.ofFinrankEq hd
  let e₂ := (e₁.arrowCongr (1 : F ≃L[ℝ] F)).trans (ContinuousLinearEquiv.piRing (Fin d))
  rw [← Function.id_comp f, ← e₂.symm_comp_self]
  exact e₂.symm.contDiff.contDiffAt.comp x (contDiffAt_pi.mpr fun i => h _)

/-! ## The action in charts -/

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {G : Type*} [TopologicalSpace G] [ChartedSpace V G] [Group G]
  {M : Type} [TopologicalSpace M] [ChartedSpace E6 M] [MulAction G M]

/-- The inverse of the chart at the unit, moved to `0`. -/
noncomputable def unitChart (a : V) : G := (chartAt V (1 : G)).symm (chartAt V (1 : G) 1 + a)

/-- The product in the chart at the unit. -/
noncomputable def chartProd (G : Type*) [TopologicalSpace G] [ChartedSpace V G] [Group G]
    (p : V × V) : V :=
  chartAt V (1 : G) (unitChart p.1 * unitChart p.2) - chartAt V (1 : G) 1

/-- The action in the chart at `x`. -/
noncomputable def chartAct (G : Type*) [TopologicalSpace G] [ChartedSpace V G] [Group G]
    [MulAction G M] (x : M) (p : V × E6) : E6 :=
  chartAt E6 x ((unitChart p.1 : G) • (chartAt E6 x).symm p.2)

/-- The vector field on `M` of a tangent vector `a` of `G` at `1`. -/
noncomputable def actionField (G : Type*) [TopologicalSpace G] [ChartedSpace V G] [Group G]
    [MulAction G M] (y : M) : V →L[ℝ] E6 :=
  mfderiv 𝓘(ℝ, V) 𝓘(ℝ, E6) (fun g : G => g • y) 1

omit [NormedSpace ℝ V] in
theorem unitChart_zero : (unitChart (0 : V) : G) = 1 := by
  rw [unitChart, add_zero, (chartAt V (1 : G)).left_inv (mem_chart_source V 1)]

variable [IsManifold 𝓘(ℝ, V) ∞ G] [IsManifold 𝓘(ℝ, E6) ∞ M]

theorem contMDiffAt_unitChart : ContMDiffAt 𝓘(ℝ, V) 𝓘(ℝ, V) ∞ (unitChart : V → G) 0 := by
  have h1 : ContMDiffAt 𝓘(ℝ, V) 𝓘(ℝ, V) ∞ (fun a : V => chartAt V (1 : G) 1 + a) 0 :=
    (contDiffAt_const.add contDiffAt_id).contMDiffAt
  have h2 : ContMDiffAt 𝓘(ℝ, V) 𝓘(ℝ, V) ∞ (chartAt V (1 : G)).symm (chartAt V (1 : G) 1 + 0) := by
    rw [add_zero]
    exact contMDiffOn_chart_symm.contMDiffAt
      ((chartAt V (1 : G)).open_target.mem_nhds (mem_chart_target V 1))
  exact h2.comp 0 h1

theorem hasMFDerivAt_unitChart : HasMFDerivAt 𝓘(ℝ, V) 𝓘(ℝ, V) (unitChart : V → G) 0
    (ContinuousLinearMap.id ℝ V) := by
  have h1 : HasMFDerivAt 𝓘(ℝ, V) 𝓘(ℝ, V) (fun a : V => chartAt V (1 : G) 1 + a) 0
      (ContinuousLinearMap.id ℝ V) :=
    ((hasFDerivAt_id (0 : V)).const_add _).hasMFDerivAt
  have h2 : HasMFDerivAt 𝓘(ℝ, V) 𝓘(ℝ, V) (chartAt V (1 : G)).symm (chartAt V (1 : G) 1 + 0)
      (ContinuousLinearMap.id ℝ V) := by
    rw [add_zero, ← mfderiv_chartAt_symm (1 : G)]
    exact ((mdiff_chart (1 : G)).mdifferentiableAt_symm (mem_chart_target V 1)).hasMFDerivAt
  exact HasMFDerivAt.comp (0 : V) h2 h1

variable (hmul : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, V)) 𝓘(ℝ, V) ∞ fun p : G × G => p.1 * p.2)
  (hact : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, E6)) 𝓘(ℝ, E6) ∞ fun p : G × M => p.1 • p.2)

include hmul in
theorem contMDiffAt_mul_unitChart : ContMDiffAt 𝓘(ℝ, V × V) 𝓘(ℝ, V) ∞
    (fun p : V × V => (unitChart p.1 * unitChart p.2 : G)) (0, 0) := by
  have h1 : ContMDiffAt 𝓘(ℝ, V × V) 𝓘(ℝ, V) ∞ (fun p : V × V => (unitChart p.1 : G)) (0, 0) :=
    ContMDiffAt.comp (I' := 𝓘(ℝ, V)) (0, 0) (g := (unitChart : V → G)) contMDiffAt_unitChart
      contDiffAt_fst.contMDiffAt
  have h2 : ContMDiffAt 𝓘(ℝ, V × V) 𝓘(ℝ, V) ∞ (fun p : V × V => (unitChart p.2 : G)) (0, 0) :=
    ContMDiffAt.comp (I' := 𝓘(ℝ, V)) (0, 0) (g := (unitChart : V → G)) contMDiffAt_unitChart
      contDiffAt_snd.contMDiffAt
  exact ContMDiffAt.comp (I' := 𝓘(ℝ, V).prod 𝓘(ℝ, V)) (0, 0) (g := fun p : G × G => p.1 * p.2)
    hmul.contMDiffAt (h1.prodMk h2)

include hmul in
theorem contDiffAt_chartProd : ContDiffAt ℝ ∞ (chartProd (V := V) G) (0, 0) := by
  have h4 : ContMDiffAt 𝓘(ℝ, V) 𝓘(ℝ, V) ∞ (chartAt V (1 : G))
      (unitChart (0 : V) * unitChart (0 : V)) := by
    rw [unitChart_zero, one_mul]
    exact contMDiffOn_chart.contMDiffAt
      ((chartAt V (1 : G)).open_source.mem_nhds (mem_chart_source V 1))
  exact (ContMDiffAt.comp (0, 0) h4 (contMDiffAt_mul_unitChart hmul)).contDiffAt.sub
    contDiffAt_const

/-- The moved point `h • φ⁻¹ u`. -/
theorem contMDiffAt_moved (hact : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, E6)) 𝓘(ℝ, E6) ∞
    fun p : G × M => p.1 • p.2) (x : M) :
    ContMDiffAt 𝓘(ℝ, V × E6) 𝓘(ℝ, E6) ∞
      (fun p : V × E6 => (unitChart p.1 : G) • (chartAt E6 x).symm p.2) (0, chartAt E6 x x) := by
  have h1 : ContMDiffAt 𝓘(ℝ, V × E6) 𝓘(ℝ, V) ∞ (fun p : V × E6 => (unitChart p.1 : G))
      (0, chartAt E6 x x) :=
    ContMDiffAt.comp (I' := 𝓘(ℝ, V)) (0, chartAt E6 x x) (g := (unitChart : V → G))
      contMDiffAt_unitChart contDiffAt_fst.contMDiffAt
  have h2 : ContMDiffAt 𝓘(ℝ, V × E6) 𝓘(ℝ, E6) ∞ (fun p : V × E6 => (chartAt E6 x).symm p.2)
      (0, chartAt E6 x x) :=
    ContMDiffAt.comp (0, chartAt E6 x x) (contMDiffOn_chart_symm.contMDiffAt
      ((chartAt E6 x).open_target.mem_nhds (mem_chart_target E6 x))) contDiffAt_snd.contMDiffAt
  exact ContMDiffAt.comp (I' := 𝓘(ℝ, V).prod 𝓘(ℝ, E6)) (0, chartAt E6 x x)
    (g := fun p : G × M => p.1 • p.2) hact.contMDiffAt (h1.prodMk h2)

omit [NormedSpace ℝ V] [IsManifold 𝓘(ℝ, V) ∞ G] [IsManifold 𝓘(ℝ, E6) ∞ M] in
theorem moved_center (x : M) :
    (unitChart (0 : V) : G) • (chartAt E6 x).symm (chartAt E6 x x) = x := by
  rw [unitChart_zero, one_smul, (chartAt E6 x).left_inv (mem_chart_source E6 x)]

include hact in
theorem contDiffAt_chartAct (x : M) :
    ContDiffAt ℝ ∞ (chartAct (V := V) G x) (0, chartAt E6 x x) := by
  have h4 : ContMDiffAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ (chartAt E6 x)
      ((unitChart (0 : V) : G) • (chartAt E6 x).symm (chartAt E6 x x)) := by
    rw [moved_center]
    exact contMDiffOn_chart.contMDiffAt
      ((chartAt E6 x).open_source.mem_nhds (mem_chart_source E6 x))
  exact (ContMDiffAt.comp (0, chartAt E6 x x) h4 (contMDiffAt_moved hact x)).contDiffAt

include hact in
/-- Near the centre, the point and its image stay in the chart. -/
theorem eventually_chart (x : M) : ∀ᶠ p in 𝓝 ((0, chartAt E6 x x) : V × E6),
    p.2 ∈ (chartAt E6 x).target ∧
      (unitChart p.1 : G) • (chartAt E6 x).symm p.2 ∈ (chartAt E6 x).source ∧
      DifferentiableAt ℝ (chartAct (V := V) G x) p := by
  have h1 : ∀ᶠ p in 𝓝 ((0, chartAt E6 x x) : V × E6), p.2 ∈ (chartAt E6 x).target :=
    continuous_snd.continuousAt.eventually
      ((chartAt E6 x).open_target.mem_nhds (mem_chart_target E6 x))
  have h2 : ∀ᶠ p in 𝓝 ((0, chartAt E6 x x) : V × E6),
      (unitChart p.1 : G) • (chartAt E6 x).symm p.2 ∈ (chartAt E6 x).source :=
    (contMDiffAt_moved hact x).continuousAt.eventually (by
      change ∀ᶠ y in 𝓝 ((unitChart (0 : V) : G) • (chartAt E6 x).symm (chartAt E6 x x)), _
      rw [moved_center]
      exact (chartAt E6 x).open_source.mem_nhds (mem_chart_source E6 x))
  have h3 : ContDiffAt ℝ 1 (chartAct (V := V) G x) (0, chartAt E6 x x) :=
    (contDiffAt_chartAct hact x).of_le (by simp)
  filter_upwards [h1, h2, h3.eventually (by simp)] with p a b c
  exact ⟨a, b, c.differentiableAt le_rfl⟩

omit [IsManifold 𝓘(ℝ, V) ∞ G] in
/-- The derivative of the action in the direction of `M`. -/
theorem fderiv_chartAct_snd {x : M} {p : V × E6} (h1 : p.2 ∈ (chartAt E6 x).target)
    (h2 : (unitChart p.1 : G) • (chartAt E6 x).symm p.2 ∈ (chartAt E6 x).source)
    (h3 : DifferentiableAt ℝ (chartAct (V := V) G x) p)
    (h4 : ContMDiff 𝓘(ℝ, E6) 𝓘(ℝ, E6) ∞ fun y : M => (unitChart p.1 : G) • y) (v : E6) :
    fderiv ℝ (chartAct (V := V) G x) p (0, v) =
      (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x)
        ((unitChart p.1 : G) • (chartAt E6 x).symm p.2) : E6 →L[ℝ] E6)
      ((mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (fun y : M => (unitChart p.1 : G) • y)
        ((chartAt E6 x).symm p.2) : E6 →L[ℝ] E6) (dChartSymm x p.2 v)) := by
  have a0 : HasFDerivAt (fun u : E6 => ((p.1, u) : V × E6)) (ContinuousLinearMap.inr ℝ V E6) p.2 :=
    (hasFDerivAt_const p.1 p.2).prodMk (hasFDerivAt_id p.2)
  have a1 := HasFDerivAt.comp p.2 (g := chartAct (V := V) G x) h3.hasFDerivAt a0
  have b1 := ((mdiff_chart x).mdifferentiableAt_symm h1).hasMFDerivAt
  have b2 := ((h4.contMDiffAt (x := (chartAt E6 x).symm p.2)).mdifferentiableAt
    (by simp)).hasMFDerivAt
  have b3 := ((mdiff_chart x).mdifferentiableAt h2).hasMFDerivAt
  have b4 := (HasMFDerivAt.comp p.2 b3 (HasMFDerivAt.comp p.2 b2 b1)).hasFDerivAt
  exact DFunLike.congr_fun (a1.unique b4) v

include hact in
/-- The vector field of `a` in the chart. -/
theorem field_chartAct {x : M} {u : E6} (h1 : u ∈ (chartAt E6 x).target)
    (h3 : DifferentiableAt ℝ (chartAct (V := V) G x) (0, u)) (a : V) :
    field (chartAct G x) a u = (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x)
      ((chartAt E6 x).symm u) : E6 →L[ℝ] E6) (actionField G ((chartAt E6 x).symm u) a) := by
  set y := (chartAt E6 x).symm u with hy
  have hys : y ∈ (chartAt E6 x).source := (chartAt E6 x).map_target h1
  have a0 : HasFDerivAt (fun a : V => ((a, u) : V × E6)) (ContinuousLinearMap.inl ℝ V E6) 0 :=
    (hasFDerivAt_id (0 : V)).prodMk (hasFDerivAt_const u 0)
  have a1 := HasFDerivAt.comp (0 : V) (g := chartAct (V := V) G x) h3.hasFDerivAt a0
  have horb : ContMDiff 𝓘(ℝ, V) 𝓘(ℝ, E6) ∞ fun g : G => g • y :=
    hact.comp (contMDiff_id.prodMk contMDiff_const)
  have b2 : HasMFDerivAt 𝓘(ℝ, V) 𝓘(ℝ, E6) (fun g : G => g • y) (unitChart (0 : V))
      (actionField G y : V →L[ℝ] E6) := by
    rw [unitChart_zero]
    exact ((horb.contMDiffAt (x := 1)).mdifferentiableAt (by simp)).hasMFDerivAt
  have b3 : HasMFDerivAt 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((unitChart (0 : V) : G) • y)
      (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) y : E6 →L[ℝ] E6) := by
    rw [unitChart_zero, one_smul]
    exact ((mdiff_chart x).mdifferentiableAt hys).hasMFDerivAt
  have b4 := (HasMFDerivAt.comp (0 : V) b3
    (HasMFDerivAt.comp (0 : V) b2 hasMFDerivAt_unitChart)).hasFDerivAt
  exact DFunLike.congr_fun (a1.unique b4) a

include hact in
theorem field_chartAct_center (x : M) (a : V) :
    field (chartAct G x) a (chartAt E6 x x) = actionField G x a := by
  have h := field_chartAct hact (mem_chart_target E6 x)
    ((contDiffAt_chartAct hact x).differentiableAt (by simp)) a
  rw [(chartAt E6 x).left_inv (mem_chart_source E6 x), (hasMFDerivAt_chartAt x).mfderiv] at h
  exact h

omit [NormedSpace ℝ V] [IsManifold 𝓘(ℝ, V) ∞ G] in
theorem chartProd_left (G : Type*) [TopologicalSpace G] [ChartedSpace V G] [Group G] :
    ∀ᶠ h in 𝓝 (0 : V), chartProd G (0, h) = h := by
  have h1 : ∀ᶠ h in 𝓝 (0 : V), chartAt V (1 : G) 1 + h ∈ (chartAt V (1 : G)).target :=
    (continuous_const.add continuous_id).continuousAt.eventually (by
      change ∀ᶠ y in 𝓝 (chartAt V (1 : G) 1 + 0), _
      rw [add_zero]
      exact (chartAt V (1 : G)).open_target.mem_nhds (mem_chart_target V 1))
  filter_upwards [h1] with h hh
  rw [chartProd, unitChart_zero, one_mul, unitChart, (chartAt V (1 : G)).right_inv hh,
    add_sub_cancel_left]

omit [NormedSpace ℝ V] in
theorem chartProd_right (G : Type*) [TopologicalSpace G] [ChartedSpace V G] [Group G] :
    ∀ᶠ h in 𝓝 (0 : V), chartProd G (h, 0) = h := by
  filter_upwards [chartProd_left (V := V) G] with h hh
  rw [chartProd, unitChart_zero, one_mul] at hh
  rw [chartProd, unitChart_zero, mul_one, hh]

omit [NormedSpace ℝ V] [IsManifold 𝓘(ℝ, V) ∞ G] [IsManifold 𝓘(ℝ, E6) ∞ M] in
theorem chartAct_zero (x : M) :
    ∀ᶠ u in 𝓝 (chartAt E6 x x), chartAct (V := V) G x (0, u) = u := by
  filter_upwards [(chartAt E6 x).open_target.mem_nhds (mem_chart_target E6 x)] with u hu
  rw [chartAct, unitChart_zero, one_smul, (chartAt E6 x).right_inv hu]

include hmul hact in
/-- The chart of the action satisfies the equation of an action. -/
theorem chartAct_mul (x : M) : ∀ᶠ p in 𝓝 ((0, 0) : V × V),
    chartAct G x (p.1, chartAct G x (p.2, chartAt E6 x x)) =
      chartAct G x (chartProd G p, chartAt E6 x x) := by
  have h1 : ∀ᶠ p in 𝓝 ((0, 0) : V × V),
      (unitChart p.2 : G) • (chartAt E6 x).symm (chartAt E6 x x) ∈ (chartAt E6 x).source := by
    have := (eventually_chart (V := V) (G := G) hact x).mono fun p hp => hp.2.1
    have ti : Tendsto (fun p : V × V => ((p.2, chartAt E6 x x) : V × E6)) (𝓝 (0, 0))
        (𝓝 (0, chartAt E6 x x)) := (continuous_snd.prodMk continuous_const).tendsto (0, 0)
    exact ti.eventually this
  have h2 : ∀ᶠ p in 𝓝 ((0, 0) : V × V),
      (unitChart p.1 * unitChart p.2 : G) ∈ (chartAt V (1 : G)).source := by
    have c2 := (contMDiffAt_mul_unitChart hmul).continuousAt
    refine c2.eventually ?_
    simp only [unitChart_zero, one_mul]
    exact (chartAt V (1 : G)).open_source.mem_nhds (mem_chart_source V 1)
  filter_upwards [h1, h2] with p a b
  have h3 : (unitChart (chartProd G p) : G) = unitChart p.1 * unitChart p.2 := by
    rw [unitChart, chartProd, add_sub_cancel, (chartAt V (1 : G)).left_inv b]
  simp only [chartAct]
  rw [(chartAt E6 x).left_inv a, h3, mul_smul]

/-! ## The nearly Kähler structure in charts -/

/-- The metric in the chart at `x`. -/
noncomputable def metricAt (S : NKStructure M) (x : M) (u : E6) : E6 →L[ℝ] E6 →L[ℝ] ℝ :=
  (S.g ((chartAt E6 x).symm u)).bilinearComp (dChartSymm x u) (dChartSymm x u)

/-- The almost complex structure in the chart at `x`. -/
noncomputable def endoAt (S : NKStructure M) (x : M) (u : E6) : E6 →L[ℝ] E6 :=
  (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((chartAt E6 x).symm u) : E6 →L[ℝ] E6).comp
    ((S.J ((chartAt E6 x).symm u)).comp (dChartSymm x u))

omit [IsManifold 𝓘(ℝ, E6) ∞ M] in
theorem contDiffAt_metricAt (S : NKStructure M) (x : M) :
    ContDiffAt ℝ ∞ (metricAt S x) (chartAt E6 x x) :=
  contDiffAt_clm_of_apply fun v => contDiffAt_clm_of_apply fun w => S.g_smooth x v w

omit [IsManifold 𝓘(ℝ, E6) ∞ M] in
theorem contDiffAt_endoAt (S : NKStructure M) (x : M) :
    ContDiffAt ℝ ∞ (endoAt S x) (chartAt E6 x x) :=
  contDiffAt_clm_of_apply fun v => S.J_smooth x v

theorem dChartSymm_center (x : M) :
    dChartSymm x (chartAt E6 x x) = ContinuousLinearMap.id ℝ E6 :=
  mfderiv_chartAt_symm x

theorem dChartSymm_mfderiv {x y : M} (hy : y ∈ (chartAt E6 x).source) (v : E6) :
    dChartSymm x (chartAt E6 x y)
      ((mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) y : E6 →L[ℝ] E6) v) = v :=
  DFunLike.congr_fun ((mdiff_chart x).symm_comp_deriv hy) v

theorem metricAt_center (S : NKStructure M) (x : M) (v w : E6) :
    metricAt S x (chartAt E6 x x) v w = S.g x v w := by
  change S.g ((chartAt E6 x).symm (chartAt E6 x x)) (dChartSymm x (chartAt E6 x x) v)
    (dChartSymm x (chartAt E6 x x) w) = _
  rw [(chartAt E6 x).left_inv (mem_chart_source E6 x), dChartSymm_center]
  rfl

theorem endoAt_center (S : NKStructure M) (x : M) (v : E6) :
    endoAt S x (chartAt E6 x x) v = S.J x v := by
  change (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((chartAt E6 x).symm (chartAt E6 x x)) :
    E6 →L[ℝ] E6) (S.J ((chartAt E6 x).symm (chartAt E6 x x)) (dChartSymm x (chartAt E6 x x) v)) = _
  rw [(chartAt E6 x).left_inv (mem_chart_source E6 x), dChartSymm_center,
    (hasMFDerivAt_chartAt x).mfderiv]
  rfl

variable {S : NKStructure M} (haut : ∀ h : G, IsNKMap S S fun y => h • y)

include hact haut in
/-- The action preserves the metric in the chart. -/
theorem metricAt_invariant (x : M) : ∀ᶠ p in 𝓝 ((0, chartAt E6 x x) : V × E6), ∀ v w,
    metricAt S x (chartAct G x p) (fderiv ℝ (chartAct (V := V) G x) p (0, v))
      (fderiv ℝ (chartAct (V := V) G x) p (0, w)) = metricAt S x p.2 v w := by
  filter_upwards [eventually_chart hact x] with p ⟨h1, h2, h3⟩ v w
  rw [fderiv_chartAct_snd h1 h2 h3 (haut _).1, fderiv_chartAct_snd h1 h2 h3 (haut _).1]
  set y := (unitChart p.1 : G) • (chartAt E6 x).symm p.2 with hy
  change S.g ((chartAt E6 x).symm (chartAt E6 x y)) (dChartSymm x (chartAt E6 x y) _)
    (dChartSymm x (chartAt E6 x y) _) = _
  rw [(chartAt E6 x).left_inv h2, dChartSymm_mfderiv h2, dChartSymm_mfderiv h2]
  exact (haut (unitChart p.1)).2.1 _ _ _

include hact haut in
/-- The action preserves the almost complex structure in the chart. -/
theorem endoAt_invariant (x : M) : ∀ᶠ p in 𝓝 ((0, chartAt E6 x x) : V × E6), ∀ v,
    endoAt S x (chartAct G x p) (fderiv ℝ (chartAct (V := V) G x) p (0, v)) =
      fderiv ℝ (chartAct (V := V) G x) p (0, endoAt S x p.2 v) := by
  filter_upwards [eventually_chart hact x] with p ⟨h1, h2, h3⟩ v
  rw [fderiv_chartAct_snd h1 h2 h3 (haut _).1, fderiv_chartAct_snd h1 h2 h3 (haut _).1]
  have e1 : dChartSymm x p.2 (endoAt S x p.2 v) =
      S.J ((chartAt E6 x).symm p.2) (dChartSymm x p.2 v) := by
    have h := dChartSymm_mfderiv ((chartAt E6 x).map_target h1)
      (S.J ((chartAt E6 x).symm p.2) (dChartSymm x p.2 v))
    rw [(chartAt E6 x).right_inv h1] at h
    exact h
  rw [e1]
  have e2 := (haut (unitChart p.1)).2.2 ((chartAt E6 x).symm p.2) (dChartSymm x p.2 v)
  rw [e2]
  set y := (unitChart p.1 : G) • (chartAt E6 x).symm p.2 with hy
  change (mfderiv 𝓘(ℝ, E6) 𝓘(ℝ, E6) (chartAt E6 x) ((chartAt E6 x).symm (chartAt E6 x y)) :
    E6 →L[ℝ] E6) (S.J ((chartAt E6 x).symm (chartAt E6 x y)) (dChartSymm x (chartAt E6 x y) _)) = _
  rw [(chartAt E6 x).left_inv h2, dChartSymm_mfderiv h2]

/-! ## A vector field that vanishes near a point vanishes -/

omit [IsManifold 𝓘(ℝ, E6) ∞ M] in
theorem metricAt_symm (S : NKStructure M) (x : M) (u v w : E6) :
    metricAt S x u v w = metricAt S x u w v := S.g_symm _ _ _

include hact in
/-- The vector field in the chart vanishes near the centre if and only if it vanishes near `x`. -/
theorem field_eventually_zero_iff (x : M) (a : V) :
    (∀ᶠ u in 𝓝 (chartAt E6 x x), field (chartAct G x) a u = 0) ↔
      ∀ᶠ y in 𝓝 x, actionField G y a = 0 := by
  have ti : Tendsto (fun u : E6 => ((0, u) : V × E6)) (𝓝 (chartAt E6 x x))
      (𝓝 (0, chartAt E6 x x)) := (continuous_const.prodMk continuous_id).tendsto _
  have h1 := ti.eventually (eventually_chart (V := V) (G := G) hact x)
  have c1 : Tendsto (chartAt E6 x) (𝓝 x) (𝓝 (chartAt E6 x x)) :=
    (chartAt E6 x).continuousAt (mem_chart_source E6 x)
  constructor
  · intro h
    filter_upwards [c1.eventually (h.and h1),
      (chartAt E6 x).open_source.mem_nhds (mem_chart_source E6 x)] with y ⟨k1, k2⟩ k3
    rw [field_chartAct hact k2.1 k2.2.2, (chartAt E6 x).left_inv k3] at k1
    have := dChartSymm_mfderiv k3 (actionField G y a)
    rw [← this, k1, map_zero]
  · intro h
    have c2 := (chartAt E6 x).tendsto_symm (mem_chart_source E6 x)
    filter_upwards [c2.eventually h, h1] with u k1 k2
    rw [field_chartAct hact k2.1 k2.2.2, k1, map_zero]

include hact haut in
theorem actionField_eq_zero [ConnectedSpace M] {x : M} {a : V}
    (h : ∀ᶠ y in 𝓝 x, actionField G y a = 0) (y : M) : actionField G y a = 0 := by
  let Z : Set M := {x | ∀ᶠ y in 𝓝 x, actionField G y a = 0}
  have hopen : IsOpen Z := isOpen_iff_mem_nhds.mpr fun x hx => hx.eventually_nhds
  have hclosed : IsClosed Z := by
    refine isClosed_of_closure_subset fun x hx => ?_
    set F := field (chartAct G x) a with hF
    have hA := contDiffAt_chartAct (V := V) (G := G) hact x
    have ti : ContDiffAt ℝ 2 (fun u : E6 => ((0, u) : V × E6)) (chartAt E6 x x) :=
      contDiffAt_const.prodMk contDiffAt_id
    have hF2 : ContDiffAt ℝ 2 F (chartAt E6 x x) :=
      (ContDiffAt.comp (chartAt E6 x x)
        ((hA.of_le three_le_infty).fderiv_right (m := 2) (by norm_num)) ti).clm_apply
        contDiffAt_const
    have c1 : Tendsto (chartAt E6 x) (𝓝 x) (𝓝 (chartAt E6 x x)) :=
      (chartAt E6 x).continuousAt (mem_chart_source E6 x)
    have h1 := c1.eventually (ti.continuousAt.eventually
      (eventually_chart (V := V) (G := G) hact x)).eventually_nhds
    have hfr : ∃ᶠ y in 𝓝 x, F =ᶠ[𝓝 (chartAt E6 x y)] 0 := by
      refine ((mem_closure_iff_frequently.mp hx).and_eventually (h1.and
        ((chartAt E6 x).open_source.mem_nhds (mem_chart_source E6 x)))).mono ?_
      rintro y ⟨k1, k2, k3⟩
      filter_upwards [((chartAt E6 x).tendsto_symm k3).eventually k1, k2] with u m1 m2
      rw [hF, field_chartAct hact m2.1 m2.2.2, m1, map_zero]; rfl
    have z1 : F (chartAt E6 x x) = 0 := tendsto_nhds_unique_of_frequently_eq
      (hF2.continuousAt.tendsto.comp c1) (tendsto_const_nhds (x := (0 : E6)))
      (hfr.mono fun y hy => hy.self_of_nhds)
    have z2 : fderiv ℝ F (chartAt E6 x x) = 0 := tendsto_nhds_unique_of_frequently_eq
      ((hF2.fderiv_right (m := 1) le_rfl).continuousAt.tendsto.comp c1)
      (tendsto_const_nhds (x := (0 : E6 →L[ℝ] E6)))
      (hfr.mono fun y hy => by
        change fderiv ℝ F (chartAt E6 x y) = 0
        rw [hy.fderiv_eq]; exact fderiv_const_apply 0)
    refine (field_eventually_zero_iff hact x a).mp (field_eq_zero (hA.of_le three_le_infty)
      (chartAct_zero x) ((contDiffAt_metricAt S x).of_le two_le_infty)
      (Eventually.of_forall fun u v w => metricAt_symm S x u v w)
      (fun v hv => by rw [metricAt_center]; exact S.g_pos x v hv)
      (metricAt_invariant hact haut x) z1 fun v => ?_)
    rw [← fderiv_field (hA.of_le two_le_infty), ← hF, z2]; rfl
  have hZ := IsClopen.eq_univ ⟨hclosed, hopen⟩ ⟨x, h⟩
  have : y ∈ Z := by rw [hZ]; trivial
  exact this.self_of_nhds

/-! ## The Lie algebra -/

/-- `L` is the Lie algebra of `G`: it is the tangent space at `1`, and the bracket is the commutator
of the mixed second derivative of the product in the chart at `1`. -/
def IsLieAlgebraOf (G : Type*) [TopologicalSpace G] [ChartedSpace V G] [Group G] {L : Type*}
    [LieRing L] [LieAlgebra ℝ L] (e : L ≃ₗ[ℝ] V) : Prop :=
  ∀ a b, e ⁅a, b⁆ = mixed (chartProd G) (e a) (e b) - mixed (chartProd G) (e b) (e a)

variable {L : Type*} [LieRing L] [LieAlgebra ℝ L] [FiniteDimensional ℝ L]

include hmul hact haut in
/-- **The Lie algebra of a transitive group of automorphisms of a nearly Kähler 6-manifold is a
nearly Kähler pair.** The projection of the pair is the map from `L` to the tangent space at a
point `x`. -/
theorem exists_isNearlyKahlerPair [ConnectedSpace M]
    (htrans : ∀ x : M, Function.Surjective (actionField (V := V) G x))
    (heff : ∀ a : V, (∀ x : M, actionField G x a = 0) → a = 0) (e : L ≃ₗ[ℝ] V)
    (he : IsLieAlgebraOf G e) :
    ∃ (x : M) (ι : E6 →ₗ[ℝ] L) (Λ : E6 →ₗ[ℝ] Module.End ℝ E6),
      IsNearlyKahlerPair (formMap (S.g x)) (endoMap (S.J x)) Λ ι
        ((actionField (V := V) G x).toLinearMap ∘ₗ e.toLinearMap) ∧
        ∀ v w, covDerivJ (endoMap (S.J x)) Λ v w = S.nablaJ x v w := by
  obtain ⟨x, hx⟩ := S.strict
  have hg0 : metricAt S x (chartAt E6 x x) = S.g x := by
    ext v w; exact metricAt_center S x v w
  have hJ0 : endoAt S x (chartAt E6 x x) = S.J x := by
    ext1 v; exact endoAt_center S x v
  have hgs := contDiffAt_metricAt S x
  have hJs := contDiffAt_endoAt S x
  have hgd := hgs.differentiableAt (by simp)
  have hJd := hJs.differentiableAt (by simp)
  have dg : ∀ u v w, fderiv ℝ (metricAt S x) (chartAt E6 x x) u v w =
      fderiv ℝ (chartMetric S.g x v w) (chartAt E6 x x) u := fun u v w => by
    have h := HasFDerivAt.clm_apply (HasFDerivAt.clm_apply
      (DifferentiableAt.hasFDerivAt (𝕜 := ℝ) (F := E6 →L[ℝ] E6 →L[ℝ] ℝ) hgd)
      (hasFDerivAt_const v (chartAt E6 x x))) (hasFDerivAt_const w (chartAt E6 x x))
    have h2 := DFunLike.congr_fun (HasFDerivAt.fderiv h) u
    have h3 : (fun u => metricAt S x u v w) = chartMetric S.g x v w := rfl
    rw [h3] at h2
    rw [h2]
    simp
  have dJ : ∀ u v, fderiv ℝ (endoAt S x) (chartAt E6 x x) u v =
      fderiv ℝ (chartEndo S.J x v) (chartAt E6 x x) u := fun u v => by
    have h := hJd.hasFDerivAt.clm_apply (hasFDerivAt_const v (chartAt E6 x x))
    have h2 := DFunLike.congr_fun h.fderiv u
    have h3 : (fun u => endoAt S x u v) = chartEndo S.J x v := rfl
    rw [h3] at h2
    rw [h2]
    simp
  have hA := contDiffAt_chartAct (V := V) (G := G) hact x
  have ti : Tendsto (fun h : V => ((h, chartAt E6 x x) : V × E6)) (𝓝 0)
      (𝓝 (0, chartAt E6 x x)) := (continuous_id.prodMk continuous_const).tendsto _
  have key := exists_pair_of_effective_action (L := L) (J := endoAt S x) (g := metricAt S x)
    ((contDiffAt_chartProd hmul).of_le two_le_infty) (chartProd_left G) (chartProd_right G)
    e.toLinearMap he (hA.of_le three_le_infty) (chartAct_zero x) (chartAct_mul hmul hact x)
    (hgs.of_le two_le_infty) (Eventually.of_forall fun u v w => metricAt_symm S x u v w)
    (fun v hv => by rw [hg0]; exact S.g_pos x v hv) hJd
    (fun v => by rw [hJ0]; exact S.J_sq x v)
    (fun v w => by
      rw [hJ0, hg0, ← S.J_orth x (S.J x v) w, S.J_sq, map_neg, ContinuousLinearMap.neg_apply])
    (metricAt_invariant hact haut x)
    ((ti.eventually (endoAt_invariant hact haut x)).mono fun h hh v => hh v)
    (nJ := endoMap ∘ₗ (S.nablaJ x).toLinearMap)
    (fun u v w => by
      rw [hg0, hJ0]
      have h := S.nablaJ_eq x u v w
      simp only [ButruilleNK.christoffel, ← dg, ← dJ] at h
      exact h)
    (fun u => S.nearlyKahler x u)
    (fun h => hx (by ext1 u; ext1 v; exact LinearMap.congr_fun (LinearMap.congr_fun h u) v))
    (fun v => by
      obtain ⟨a, ha⟩ := htrans x v
      refine ⟨e.symm a, ?_⟩
      rw [LinearEquiv.coe_coe, e.apply_symm_apply, field_chartAct_center hact, ha])
    fun a ha => by
      have h := actionField_eq_zero hact haut ((field_eventually_zero_iff hact x _).mp ha)
      exact e.map_eq_zero_iff.mp (heff _ h)
  obtain ⟨ι, Λ, h1, h2⟩ := key
  have hπ : fieldMap (chartAct (V := V) G x) (chartAt E6 x x) =
      (actionField (V := V) G x).toLinearMap :=
    LinearMap.ext fun a => field_chartAct_center hact x a
  rw [hπ, hg0, hJ0] at h1
  rw [hJ0] at h2
  exact ⟨x, ι, Λ, h1, h2⟩

include hmul hact haut in
/-- **The transitive groups of automorphisms of a strict nearly Kähler 6-manifold.** The stabiliser
of a point has dimension at most `1`, or the Lie algebra is `𝔰𝔲(3)`, `𝔰𝔬(3)³`, `𝔰𝔭(2)` or `𝔤₂`, with
stabiliser of dimension `2`, `3`, `4`, `8`. -/
theorem lieAlgebra_of_transitive [ConnectedSpace M]
    (htrans : ∀ x : M, Function.Surjective (actionField (V := V) G x))
    (heff : ∀ a : V, (∀ x : M, actionField G x a = 0) → a = 0) (e : L ≃ₗ[ℝ] V)
    (he : IsLieAlgebraOf G e) :
    Module.finrank ℝ L ≤ 7 ∨
    (Module.finrank ℝ L = 8 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ FlagModel.Su3)) ∨
    (Module.finrank ℝ L = 9 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ Triple (So3 ℝ))) ∨
    (Module.finrank ℝ L = 10 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ TwistorModel.Sp2)) ∨
    (Module.finrank ℝ L = 14 ∧ Nonempty (L ≃ₗ⁅ℝ⁆ MathlibExt.ThreeSymmetric.G2 ℝ ℂ)) := by
  obtain ⟨x, ι, Λ, h, -⟩ := exists_isNearlyKahlerPair hmul hact haut htrans heff e he
  have h6 : Module.finrank ℝ E6 = 6 := by simp
  have hs : Function.Surjective ((actionField (V := V) G x).toLinearMap ∘ₗ e.toLinearMap) :=
    (htrans x).comp e.surjective
  have hd := LinearMap.finrank_range_add_finrank_ker
    ((actionField (V := V) G x).toLinearMap ∘ₗ e.toLinearMap)
  rw [LinearMap.range_eq_top.2 hs, finrank_top, h6] at hd
  rcases h.lieAlgebra h6 with k | ⟨k, m⟩ | ⟨k, m⟩ | ⟨k, m⟩ | ⟨k, m⟩
  · exact Or.inl (by omega)
  · exact Or.inr (Or.inl ⟨by omega, m⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨by omega, m⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨by omega, m⟩)))
  · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨by omega, m⟩)))

end QOU.Eightfold.ButruilleNK
