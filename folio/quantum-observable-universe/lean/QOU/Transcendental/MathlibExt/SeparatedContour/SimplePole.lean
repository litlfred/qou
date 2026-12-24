/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.SeparatedContour.ResidueEq
import Mathlib.Analysis.Calculus.DSlope
import Mathlib.Analysis.Complex.RemovableSingularity

/-!
# The residue at a simple pole

Archimedean step: T3 `residue_of_simple`
-/

set_option autoImplicit false

open Set Filter Topology Polynomial

namespace Complex.SeparatedContour
open Complex.LineResidue

/-- `Res_p g(w)/(w − p) = g(p)`. -/
theorem residue_of_simple {f g : ℂ → ℂ} {p : ℂ} (hg : AnalyticAt ℂ g p) (h : ∀ᶠ w in 𝓝[≠] p, f w = g w / (w - p)) :
    residue f p = g p := by
  have hd : AnalyticAt ℂ (dslope g p) p := by
    obtain ⟨s, hs, hso⟩ := hg.exists_mem_nhds_analyticOnNhd
    have := (differentiableOn_dslope hs).2 hso.differentiableOn
    exact this.analyticAt hs
  have hp : HasPolarPart f p (C (g p) * X) := by
    refine ⟨dslope g p, hd, ?_⟩
    filter_upwards [h, self_mem_nhdsWithin] with w hw hne
    have hne' : w - p ≠ 0 := sub_ne_zero.2 hne
    simp only [hw, eval_mul, eval_C, eval_X]
    rw [dslope_of_ne _ hne, slope_def_field]
    field_simp
    ring
  rw [residue_eq hp]; simp

end Complex.SeparatedContour
