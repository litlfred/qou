import QOU.Transcendental.MathlibExt.CompactSurface.Places
import QOU.Transcendental.MathlibExt.CompactSurface.DerivOrder
import Mathlib.Analysis.Calculus.InverseFunctionTheorem.Deriv
import Mathlib.Analysis.Calculus.ContDiff.RCLike

/-!
# A field automorphism gives a holomorphic map of the surface: `near_regular`

One step towards `mdifferentiable_pointMap`; see `PointMap.lean`.

Archimedean step: T3 near_regular
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
universe u
open Set Filter Topology RiemannRoch
open scoped Manifold ContDiff

namespace CompactSurface

variable {X : Type u} [TopologicalSpace X] [ChartedSpace ℂ X] [T2Space X] [IsManifold 𝓘(ℂ) 1 X]
  [CompactSpace X] [ConnectedSpace X]

/-- **The value of the regular representative.** -/
theorem near_regular {F : Mero X} {x : X} (h : 0 ≤ ord x F) :
    Near (ord x) 1 (F - algebraMap ℂ _ (regular F x)) := by
  obtain ⟨c, hc⟩ := hasValues x F (.inr h)
  have hx := mem_chart_source ℂ x
  have h2 : ∀ᶠ y in 𝓝[≠] x, regular F y = (rep F : X → ℂ) y := (regular_spec F (mk_rep F) x).1
  have h3 : Tendsto (regular F) (𝓝[≠] x) (𝓝 c) := by
    set f : merFun X := rep F - algebraMap ℂ (merFun X) c with hf
    have h4 : mk f = F - algebraMap ℂ _ c := by rw [hf, map_sub, mk_rep, mk.commutes]
    have h5 : Tendsto (f : X → ℂ) (𝓝[≠] x) (𝓝 0) := by
      by_cases h0 : mk f = 0
      · exact tendsto_const_nhds.congr' ((mk_eq_zero.1 h0 x).mono fun y hy => hy.symm)
      · have h6 : 1 ≤ ord x (mk f) := by rw [h4] at h0 ⊢; exact hc.resolve_left h0
        have h7 := (tendsto_zero_iff_meromorphicOrderAt_pos (f.2 x)).2 (by
          rw [show meromorphicOrderAt _ _ = _ from coe_ord h0 x]
          exact_mod_cast (by omega : 0 < ord x (mk f)))
        refine (h7.comp (tendsto_coordinate hx)).congr' ?_
        filter_upwards [mem_nhdsWithin_of_mem_nhds ((chartAt ℂ x).open_source.mem_nhds hx)]
          with y hy
        simp only [Function.comp_apply, (chartAt ℂ x).left_inv hy]
    have h8 := h5.add_const c
    rw [zero_add] at h8
    refine h8.congr' (h2.mono fun y hy => ?_)
    rw [hy]
    change (rep F : X → ℂ) y - c + c = _
    ring
  haveI := neBot_punctured x
  have h1 : regular F x = c := tendsto_nhds_unique
    ((regular_mdifferentiableAt h).continuousAt.tendsto.mono_left
      (nhdsWithin_le_nhds (s := {x}ᶜ))) h3
  rw [h1]; exact hc

end CompactSurface
