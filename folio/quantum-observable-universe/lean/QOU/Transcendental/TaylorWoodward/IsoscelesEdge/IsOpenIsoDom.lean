/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.IsoscelesEdge.ContDiffID

set_option autoImplicit false

/-!
# Isosceles tetrahedra with a short edge: `isOpen_isoDom`
-/

namespace QOU.TaylorWoodward

open Topology Filter Set MathlibExt MathlibExt.SlowOscillation

noncomputable section

namespace IsoSpace

theorem isOpen_isoDom : IsOpen isoDom :=
  (isOpen_lt continuous_const (contDiff_iD (n := 0)).continuous).inter
    (isOpen_lt ((contDiff_iN0 (n := 0)).continuous.pow 2) (contDiff_iD (n := 0)).continuous)

end IsoSpace

end

end QOU.TaylorWoodward
