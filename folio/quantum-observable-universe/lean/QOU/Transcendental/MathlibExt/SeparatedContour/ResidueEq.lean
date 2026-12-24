/-
Copyright (c) 2026 Frederick Leitner. All rights reserved.
Released under CC BY 4.0 as described in the repository LICENSE.
-/
import QOU.Transcendental.MathlibExt.SeparatedContour.Defs
import QOU.Transcendental.MathlibExt.LineResidue.EqZeroOfTendstoInv

/-!
# The residue does not depend on the polar part chosen

Archimedean step: T3 `residue_eq`
-/

set_option autoImplicit false

open Set Filter Topology Polynomial

namespace Complex.SeparatedContour
open Complex.LineResidue

/-- The residue is the coefficient of `(z - p)⁻¹` in any polar part. -/
theorem residue_eq {f : ℂ → ℂ} {p : ℂ} {A : ℂ[X]} (h : HasPolarPart f p A) : residue f p = A.coeff 1 := by
  have hex : ∃ A, HasPolarPart f p A := ⟨A, h⟩
  rw [residue, dif_pos hex]
  obtain ⟨g, hg, eg⟩ := h
  obtain ⟨g', hg', eg'⟩ := hex.choose_spec
  set B := hex.choose
  -- the difference of the polar parts is bounded at `p`, so it is constant
  set c : ℂ := g' p - g p
  have key : A - B - C c = 0 := by
    refine eq_zero_of_tendsto_inv ?_
    have h1 : Tendsto (fun z => g' z - g z - c) (𝓝[≠] p) (𝓝 0) := by
      have := ((hg'.continuousAt.sub hg.continuousAt).sub (continuousAt_const (y := c))).tendsto
      simp only [c, sub_self] at this
      exact this.mono_left nhdsWithin_le_nhds
    have ht : Tendsto (fun u : ℂ => p + u) (𝓝[≠] 0) (𝓝[≠] p) := by
      refine tendsto_nhdsWithin_iff.2 ⟨?_, ?_⟩
      · have : Continuous fun u : ℂ => p + u := by fun_prop
        simpa using (this.tendsto 0).mono_left nhdsWithin_le_nhds
      · filter_upwards [self_mem_nhdsWithin] with u hu
        simpa using hu
    refine (h1.comp ht).congr' ?_
    filter_upwards [ht.eventually eg, ht.eventually eg'] with u e1 e2
    simp only [Function.comp_apply, eval_sub, eval_C]
    rw [add_sub_cancel_left] at e1 e2
    rw [e1] at e2
    linear_combination -e2
  have := congrArg (fun P : ℂ[X] => P.coeff 1) key
  simp only [coeff_sub, coeff_C, coeff_zero] at this
  simp at this
  linear_combination -this

end Complex.SeparatedContour
