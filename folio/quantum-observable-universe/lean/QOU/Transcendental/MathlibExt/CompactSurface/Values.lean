import QOU.Transcendental.MathlibExt.CompactSurface.Points
import QOU.MathlibExt.RiemannHurwitz.PointValues

/-!
# Zeros, poles and values

`finite_ord_ne_zero`: a function has finitely many zeros and poles. `hasValues`: a function
without a pole at `x` has a value there.

Archimedean step: T3 hasValues
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false

universe u

open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- A nonzero function has order zero at all points near a given point. -/
theorem eventually_ord_eq_zero {F : Mero X} (hF : F ≠ 0) (x : X) :
    ∀ᶠ y in 𝓝[≠] x, ord y F = 0 := by
  obtain ⟨f, rfl⟩ := mk_surjective F
  have hx : x ∈ (chartAt ℂ x).source := mem_chart_source ℂ x
  refine (eventually_coordinate hx).1 ?_
  have h1 : ∀ᶠ w in 𝓝[≠] (chartAt ℂ x x), (f : X → ℂ) ((chartAt ℂ x).symm w) ≠ 0 :=
    (eventually_coordinate hx (p := fun y => (f : X → ℂ) y ≠ 0)).2
      (eventually_ne_zero (fun h => hF (mk_eq_zero.2 h)) x)
  filter_upwards [(f.2 x).eventually_analyticAt, h1,
    mem_nhdsWithin_of_mem_nhds ((chartAt ℂ x).open_target.mem_nhds ((chartAt ℂ x).map_source hx))]
    with w h2 h3 hwt
  have hs := (chartAt ℂ x).map_target hwt
  have h4 : AnalyticAt ℂ (fun w => (f : X → ℂ) ((chartAt ℂ x).symm w))
      (chartAt ℂ x ((chartAt ℂ x).symm w)) := by rwa [(chartAt ℂ x).right_inv hwt]
  have h5 : ordAt (chartAt ℂ x) f ((chartAt ℂ x).symm w) = 0 := by
    refine h4.meromorphicOrderAt_eq.trans ?_
    rw [h4.analyticOrderAt_eq_zero.2 (by rwa [(chartAt ℂ x).right_inv hwt])]; rfl
  have h6 := ordAt_eq (mdifferentiable_chart ((chartAt ℂ x).symm w)) (mdifferentiable_chart x)
    (mem_chart_source ℂ _) hs h4.meromorphicAt
  rw [ord_mk, h6.2, h5]; rfl

/-- **A function has finitely many zeros and poles.** -/
theorem finite_ord_ne_zero (F : Mero X) : {x | ord x F ≠ 0}.Finite := by
  rcases eq_or_ne F 0 with rfl | hF
  · convert Set.finite_empty (α := X)
    ext x; simp [ord_zero]
  have h := isCompact_univ (X := X)
  obtain ⟨t, -, ht⟩ := h.elim_nhds_subcover (fun x => insert x {y | ord y F = 0}) fun x _ =>
    insert_mem_nhds_iff.2 (eventually_ord_eq_zero hF x)
  refine t.finite_toSet.subset fun y hy => ?_
  obtain ⟨x, hx, hxy⟩ := mem_iUnion₂.1 (ht (mem_univ y))
  rcases hxy with rfl | h0
  · exact hx
  · exact absurd h0 hy

/-- **Values**: the residue field at a point is `ℂ`. -/
theorem hasValues (x : X) : HasValues ℂ (ord x : Mero X → ℤ) := fun F hF => by
  have h0 : 0 ≤ ord x F := hF.elim (fun h => by rw [h, ord_zero]) id
  obtain ⟨f, rfl⟩ := mk_surjective F
  obtain ⟨g, hg, hfg⟩ := exists_analytic h0
  refine ⟨g (chartAt ℂ x x), ?_⟩
  rw [← mk.commutes, ← map_sub]
  by_cases h1 : mk (f - algebraMap ℂ (merFun X) (g (chartAt ℂ x x))) = 0
  · exact .inl h1
  refine .inr ?_
  have h2 := coe_ord h1 x
  have h3 : 0 < ordAt (chartAt ℂ x)
      (f - algebraMap ℂ (merFun X) (g (chartAt ℂ x x)) : merFun X) x := by
    refine (tendsto_zero_iff_meromorphicOrderAt_pos
      ((f - algebraMap ℂ (merFun X) (g (chartAt ℂ x x)) : merFun X).2 x)).1 ?_
    have h4 : Tendsto (fun w => g w - g (chartAt ℂ x x)) (𝓝[≠] (chartAt ℂ x x)) (𝓝 0) := by
      have := (hg.continuousAt.tendsto.mono_left (nhdsWithin_le_nhds
          (s := {chartAt ℂ x x}ᶜ))).sub_const (g (chartAt ℂ x x))
      rwa [sub_self] at this
    refine h4.congr' (hfg.mono fun w hw => ?_)
    change _ = (f : X → ℂ) _ - g (chartAt ℂ x x)
    rw [hw]
  rw [h2] at h3
  exact_mod_cast h3

end CompactSurface
