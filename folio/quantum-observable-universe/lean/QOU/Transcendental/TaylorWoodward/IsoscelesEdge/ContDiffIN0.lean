/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesEdge.ContDiffIN

set_option autoImplicit false

/-!
# Isosceles tetrahedra with a short edge: `contDiff_iN0`
-/

namespace QOU.TaylorWoodward

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

namespace IsoSpace

theorem contDiff_iN0 {n : ℕ∞} : ContDiff ℝ n (iN 0) := by
  have c := Real.contDiff_cosh (n := n)
  have x := c.comp (contDiff_fst : ContDiff ℝ n fun z : IsoSpace => z.1)
  have q : ContDiff ℝ n fun z : IsoSpace => z.2 := contDiff_snd
  have f := c.comp (contDiff_fst.comp q)
  have a := c.comp (contDiff_fst.comp (contDiff_snd.comp q))
  have b := c.comp (contDiff_snd.comp (contDiff_snd.comp q))
  exact ((x.add contDiff_const).mul f).sub ((contDiff_const.mul a).mul b)

end IsoSpace

end

end QOU.TaylorWoodward
