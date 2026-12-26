/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.ContDiffNum0

set_option autoImplicit false

/-!
# EdgeSpace: `isOpen_dom`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

theorem isOpen_dom : IsOpen edgeDom := by
  have c1 := (contDiff_F1 (n := 0)).continuous
  have c2 := (contDiff_F2 (n := 0)).continuous
  have c3 := (contDiff_num0 (n := 0)).continuous
  have c4 := (contDiff_dd (n := 0)).continuous
  exact (isOpen_lt continuous_const continuous_fst).inter
    ((isOpen_lt continuous_const c1).inter ((isOpen_lt continuous_const c2).inter (isOpen_lt (c3.pow 2) c4)))

end EdgeSpace

end

end QOU.TaylorWoodward
