import QOU.Transcendental.MathlibExt.CompactSurface.Values.FiniteOrdNeZero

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
