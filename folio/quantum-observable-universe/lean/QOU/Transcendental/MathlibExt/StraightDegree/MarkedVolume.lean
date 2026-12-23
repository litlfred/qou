import QOU.Transcendental.MathlibExt.StraightDegree.VolumeDefs
import QOU.Transcendental.MathlibExt.StraightDegree.IntegrableDegree

/-!
# The volume of a marking simplex near its point

Archimedean step: T3 Quot.eventually_svol

Over small measurable sets `A` around `y`, the signed volume of a marking simplex at `y` is the
volume of `A`.

**Why.** The degree is `1` near the marked point, and `p` is injective on the hull.
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory Finsupp CategoryTheory MathlibExt.OrderedConeCocycle
  MathlibExt.LinearSimplices MathlibExt.SubdivisionDetection
  MathlibExt.SingularSubdivision MathlibExt.SmallSingularChains MathlibExt.SingularAffine
  MathlibExt.MayerVietorisChains MathlibExt.SingularNaturality MathlibExt.RelativeChains
  MathlibExt.LocalHomology MathlibExt.ManifoldLocalHomology MathlibExt.CycleClass

variable {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type} [TopologicalSpace Y] {g : Geom (m + 1) V Y} [MeasurableSpace Y]
  [BorelSpace Y] {ν : Measure Y} {M : Type} [TopologicalSpace M] [MeasurableSpace M] [BorelSpace M]
  {p : C(Y, M)}
  (hf : g.FinHull ν)
  {y : M} {τ : C(Δ (m + 1), Y)} {x : Y}

include hf in
/-- Near `y`, the signed volume of the marking simplex over `A` is the volume of `A`. -/
theorem Geom.Quot.eventually_svol (h : g.Quot ν p) {μ : Measure M} (hμ : Descends p ν μ)
    (H : g.Marks p y τ x) :
    ∀ᶠ A in smalls y, g.svol ν (p ⁻¹' A) (vts τ) = (μ A).toReal ∧ μ A ≠ ⊤ := by
  let U := {x | (∀ j : Fin (m + 2), x ∉ g.hull (vts τ ∘ j.succAbove)) ∧ g.dg (vts τ) x = 1}
  have hUo : IsOpen U := Geom.isOpen_dg H.vol_ne_zero 1
  have hxU : x ∈ U := ⟨H.off, H.pos⟩
  have hU1 : ∀ q ∈ U, g.dg (vts τ) q = 1 := fun q hq => hq.2
  have hUh : U ⊆ g.hull (vts τ) := fun q hq => by
    by_contra hn
    have := hU1 q hq
    rw [Geom.dg, deg_of_notMem hn] at this
    exact zero_ne_one this
  have hpU : p '' U ∈ 𝓝 y := by
    rw [← H.map_eq]
    exact h.cov.isLocalHomeomorph.isOpenMap.image_mem_nhds (hUo.mem_nhds hxU)
  filter_upwards [mem_inf_of_left (eventually_smallSets.2 ⟨_, hpU, fun _ h => h⟩),
    mem_inf_of_right (mem_principal_self _)] with A hA hAm
  have hAm' : MeasurableSet (p ⁻¹' A) := p.continuous.measurable hAm
  rw [hμ U hUo (H.inj.mono hUh) A hAm hA]
  refine ⟨?_, ((measure_mono (inter_subset_right.trans hUh)).trans_lt (hf _).lt_top).ne⟩
  have e : ∀ q ∈ p ⁻¹' A, (g.dg (vts τ) q : ℝ) = U.indicator 1 q := fun q hq => by
    by_cases hqU : q ∈ U
    · rw [Set.indicator_of_mem hqU, hU1 q hqU]; simp
    · rw [Set.indicator_of_notMem hqU, Geom.dg, deg_of_notMem, Int.cast_zero]
      intro hqh
      obtain ⟨u, hu, hpu⟩ := hA hq
      exact hqU (H.inj (hUh hu) hqh hpu ▸ hu)
  rw [Geom.svol, setIntegral_congr_fun hAm' e, integral_indicator_one hUo.measurableSet,
    Measure.real, Measure.restrict_apply hUo.measurableSet, inter_comm]

end MathlibExt.StraightDegree
