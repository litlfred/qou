/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.ContDiffTri

set_option autoImplicit false

/-!
# EdgeSpace: `contDiff_angleNum`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

section

variable {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] {n : ℕ∞} {h x f a b c d : V → ℝ}

theorem contDiff_angleNum (hh : ContDiff ℝ n h) (hx : ContDiff ℝ n x) (hf : ContDiff ℝ n f) (ha : ContDiff ℝ n a)
    (hb : ContDiff ℝ n b) (hc : ContDiff ℝ n c) (hd : ContDiff ℝ n d) :
    ContDiff ℝ n (fun z => angleNum (h z) (x z) (f z) (a z) (b z) (c z) (d z)) := by
  have h' := Real.contDiff_cosh.comp hh
  have x' := Real.contDiff_cosh.comp hx
  have f' := Real.contDiff_cosh.comp hf
  have a' := Real.contDiff_cosh.comp ha
  have b' := Real.contDiff_cosh.comp hb
  have c' := Real.contDiff_cosh.comp hc
  have d' := Real.contDiff_cosh.comp hd
  exact ((((x'.pow 2).sub (h'.pow 2)).mul f').add (h'.mul ((a'.mul c').add (b'.mul d')))).sub
    (x'.mul ((a'.mul d').add (b'.mul c')))

end

end EdgeSpace

end

end QOU.TaylorWoodward
