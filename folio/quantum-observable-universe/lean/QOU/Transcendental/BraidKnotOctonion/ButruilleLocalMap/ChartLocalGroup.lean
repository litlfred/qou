import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ChartProdLeft
import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ChartProdRight
import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.ContDiffAtChartProd
import QOU.Transcendental.BraidKnotOctonion.ButruilleTransitive.HasMFDerivAtUnitChart

/-!
# A Lie group in the chart at the unit is a smooth local group

The overview is in `QOU.Transcendental.BraidKnotOctonion.ButruilleLocalMap`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.chart_localGroup`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter MathlibExt.LocalAction

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {G : Type*} [TopologicalSpace G] [ChartedSpace V G] [Group G] [IsManifold 𝓘(ℝ, V) ∞ G]

/-- **A Lie group in the chart at the unit is a smooth local group.** -/
theorem chart_localGroup
    (hmul : ContMDiff (𝓘(ℝ, V).prod 𝓘(ℝ, V)) 𝓘(ℝ, V) ∞ fun p : G × G => p.1 * p.2) :
    (∀ᶠ v in 𝓝 (0 : V), ContMDiffAt 𝓘(ℝ, V) 𝓘(ℝ, V) ∞ (unitChart : V → G) v) ∧
    (∀ᶠ p in 𝓝 ((0, 0) : V × V), ContDiffAt ℝ ∞ (chartProd G) p) ∧
    (∀ᶠ p in 𝓝 ((0, 0) : V × V),
      (unitChart (chartProd G p) : G) = unitChart p.1 * unitChart p.2) ∧
    ∀ᶠ p : V × V × V in 𝓝 0, chartProd G (chartProd G (p.1, p.2.1), p.2.2) =
      chartProd G (p.1, chartProd G (p.2.1, p.2.2)) := by
  have s1 : ∀ᶠ v in 𝓝 (0 : V), ContMDiffAt 𝓘(ℝ, V) 𝓘(ℝ, V) ∞ (unitChart : V → G) v := by
    have k1 : ∀ᶠ v in 𝓝 (0 : V), chartAt V (1 : G) 1 + v ∈ (chartAt V (1 : G)).target := by
      have : ContinuousAt (fun v : V => chartAt V (1 : G) 1 + v) 0 :=
        (continuous_const.add continuous_id).continuousAt
      refine this.eventually_mem ((chartAt V (1 : G)).open_target.mem_nhds ?_)
      rw [add_zero]; exact mem_chart_target V 1
    filter_upwards [k1] with v hv
    exact ContMDiffAt.comp (I' := 𝓘(ℝ, V)) v (contMDiffOn_chart_symm.contMDiffAt
      ((chartAt V (1 : G)).open_target.mem_nhds hv))
      (contDiffAt_const.add contDiffAt_id).contMDiffAt
  have t1 : Tendsto (Prod.fst : V × V → V) (𝓝 (0, 0)) (𝓝 0) := continuous_fst.tendsto _
  have t2 : Tendsto (Prod.snd : V × V → V) (𝓝 (0, 0)) (𝓝 0) := continuous_snd.tendsto _
  have s2 : ∀ᶠ p in 𝓝 ((0, 0) : V × V),
      (unitChart p.1 * unitChart p.2 : G) ∈ (chartAt V (1 : G)).source := by
    refine (contMDiffAt_mul_unitChart hmul).continuousAt.eventually ?_
    simp only [unitChart_zero, one_mul]
    exact (chartAt V (1 : G)).open_source.mem_nhds (mem_chart_source V 1)
  have s3 : ∀ᶠ p in 𝓝 ((0, 0) : V × V),
      (unitChart (chartProd G p) : G) = unitChart p.1 * unitChart p.2 := by
    filter_upwards [s2] with p b
    rw [unitChart, chartProd, add_sub_cancel, (chartAt V (1 : G)).left_inv b]
  refine ⟨s1, ?_, s3, ?_⟩
  · filter_upwards [t1.eventually s1, t2.eventually s1, s2] with p k1 k2 k3
    have h1 : ContMDiffAt 𝓘(ℝ, V × V) 𝓘(ℝ, V) ∞ (fun p : V × V => (unitChart p.1 : G)) p :=
      ContMDiffAt.comp (I' := 𝓘(ℝ, V)) p (g := (unitChart : V → G)) k1 contDiffAt_fst.contMDiffAt
    have h2 : ContMDiffAt 𝓘(ℝ, V × V) 𝓘(ℝ, V) ∞ (fun p : V × V => (unitChart p.2 : G)) p :=
      ContMDiffAt.comp (I' := 𝓘(ℝ, V)) p (g := (unitChart : V → G)) k2 contDiffAt_snd.contMDiffAt
    have h3 := ContMDiffAt.comp (I' := 𝓘(ℝ, V).prod 𝓘(ℝ, V)) p (g := fun p : G × G => p.1 * p.2)
      hmul.contMDiffAt (h1.prodMk h2)
    have h4 : ContMDiffAt 𝓘(ℝ, V) 𝓘(ℝ, V) ∞ (chartAt V (1 : G))
        (unitChart p.1 * unitChart p.2) :=
      contMDiffOn_chart.contMDiffAt ((chartAt V (1 : G)).open_source.mem_nhds k3)
    exact (ContMDiffAt.comp p h4 h3).contDiffAt.sub contDiffAt_const
  · have u1 : Tendsto (fun p : V × V × V => (p.1, p.2.1)) (𝓝 0) (𝓝 (0, 0)) :=
      (continuous_fst.prodMk (continuous_fst.comp continuous_snd)).tendsto 0
    have u2 : Tendsto (fun p : V × V × V => p.2) (𝓝 0) (𝓝 (0, 0)) := continuous_snd.tendsto 0
    filter_upwards [u1.eventually s3, u2.eventually s3] with p k1 k2
    have e (a b : V) : chartProd G (a, b) =
        chartAt V (1 : G) (unitChart a * unitChart b) - chartAt V (1 : G) 1 := rfl
    have k2' : (unitChart (chartProd G (p.2.1, p.2.2)) : G) =
        unitChart p.2.1 * unitChart p.2.2 := k2
    rw [e _ p.2.2, e p.1 (chartProd G (p.2.1, p.2.2)), k1, k2', mul_assoc]

end QOU.Eightfold.ButruilleNK
