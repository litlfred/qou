/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesEdge.ContDiffIN0

set_option autoImplicit false

/-!
# Isosceles tetrahedra with a short edge: `contDiff_iD`
-/

namespace QOU.TaylorWoodward

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

namespace IsoSpace

theorem contDiff_iD {n : ℕ∞} : ContDiff ℝ n iD := by
  have c := Real.contDiff_cosh (n := n)
  have x := c.comp (contDiff_fst : ContDiff ℝ n fun z : IsoSpace => z.1)
  have q : ContDiff ℝ n fun z : IsoSpace => z.2 := contDiff_snd
  have a := c.comp (contDiff_fst.comp (contDiff_snd.comp q))
  have b := c.comp (contDiff_snd.comp (contDiff_snd.comp q))
  exact (((contDiff_const.mul (a.pow 2)).sub contDiff_const).sub x).mul
    (((contDiff_const.mul (b.pow 2)).sub contDiff_const).sub x)

end IsoSpace

end

end QOU.TaylorWoodward
