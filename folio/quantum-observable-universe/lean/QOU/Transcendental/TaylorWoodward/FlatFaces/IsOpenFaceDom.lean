/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.FlatAngles
import QOU.Transcendental.TaylorWoodward.Transport

set_option autoImplicit false

/-!
# The recurrence where the faces are positive

The bounds on the coefficients of the recurrence hold as long as the two faces at the edge are nondegenerate, whatever
the sign of the Gram determinant.
-/

set_option linter.unusedVariables false

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

variable {K : Set EdgeSpace} {y : EdgeSpace}

/-- the two faces at the first edge are triangles -/
def faceDom : Set EdgeSpace :=
  {y | 0 < y.1 ∧ 0 < triDet y.1 y.2.2.1 y.2.2.2.1 ∧ 0 < triDet y.1 y.2.2.2.2.1 y.2.2.2.2.2}

theorem isOpen_faceDom : IsOpen faceDom :=
  (isOpen_lt continuous_const continuous_fst).inter ((isOpen_lt continuous_const (contDiff_F1 (n := 0)).continuous).inter
    (isOpen_lt continuous_const (contDiff_F2 (n := 0)).continuous))

end EdgeSpace

end

end QOU.TaylorWoodward
