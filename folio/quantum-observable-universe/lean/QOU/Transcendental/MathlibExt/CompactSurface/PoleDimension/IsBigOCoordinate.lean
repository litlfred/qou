import QOU.Transcendental.MathlibExt.CompactSurface.Differential
import QOU.Transcendental.MathlibExt.CompactSurface.PoleSpace
import Mathlib.Analysis.Complex.RemovableSingularity

/-!
# `ℓ(nP)` in the function field: `isBigO_coordinate`

One step towards `ell_eq`; see `PoleDimension.lean`.

Archimedean step: T3 isBigO_coordinate
-/

set_option autoImplicit false
set_option linter.unusedSectionVars false
open Set Filter Topology RiemannRoch Asymptotics
open scoped Manifold ContDiff
open QOU.BringsSurface.ReyesCaroccaWeierstrass QOU.BringsSurface.ReyesCaroccaCorrected

namespace CompactSurface

variable {X : CompactRiemannSurface} {P : X.X} {n : ℕ}

theorem isBigO_coordinate {f : X.X → ℂ} :
    ((fun x => (chartAt ℂ P x - chartAt ℂ P P) ^ n * f x) =O[𝓝[≠] P] fun _ => (1 : ℂ)) ↔
      (fun w => (w - chartAt ℂ P P) ^ n * inChart f P w) =O[𝓝[≠] (chartAt ℂ P P)]
        fun _ => (1 : ℂ) := by
  have hP := mem_chart_source ℂ P
  have hPt := mem_chart_target ℂ P
  constructor
  · intro h
    refine (h.comp_tendsto (tendsto_coordinate_symm hP)).congr' ?_
        (Eventually.of_forall fun _ => rfl)
    filter_upwards [mem_nhdsWithin_of_mem_nhds ((chartAt ℂ P).open_target.mem_nhds hPt)] with w hw
    simp only [Function.comp_apply, (chartAt ℂ P).right_inv hw, inChart]
  · intro h
    refine (h.comp_tendsto (tendsto_coordinate hP)).congr' ?_ (Eventually.of_forall fun _ => rfl)
    filter_upwards [mem_nhdsWithin_of_mem_nhds ((chartAt ℂ P).open_source.mem_nhds hP)] with x hx
    simp only [Function.comp_apply, inChart, (chartAt ℂ P).left_inv hx]

end CompactSurface
