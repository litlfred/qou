/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.EdgeSpace.ContDiffF2

set_option autoImplicit false

/-!
# EdgeSpace: `contDiff_dd`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt

noncomputable section

namespace EdgeSpace

section

variable {n : ℕ∞}

theorem contDiff_dd : ContDiff ℝ n faceProd := contDiff_F1.mul contDiff_F2

end

end EdgeSpace

end

end QOU.TaylorWoodward
