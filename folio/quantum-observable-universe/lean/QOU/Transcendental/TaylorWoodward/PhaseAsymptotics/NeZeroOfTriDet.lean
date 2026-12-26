/-
Copyright (c) 2026 litlfred. All rights reserved.
-/
import QOU.Transcendental.TaylorWoodward.PhaseAsymptotics.ThAbsE

set_option autoImplicit false

/-!
# The symmetric form of the asymptotics: `ne_zero_of_triDet`
-/

namespace QOU.TaylorWoodward

open MathlibExt.Tetrahedron

open Topology Filter Set MathlibExt EdgeSpace

noncomputable section

namespace EdgeSpace

theorem ne_zero_of_triDet {x a b : ℝ} (h : 0 < triDet x a b) : a ≠ 0 := by
  rintro rfl
  unfold triDet at h
  rw [Real.cosh_zero] at h
  nlinarith [sq_nonneg (Real.cosh x - Real.cosh b)]

end EdgeSpace

end

end QOU.TaylorWoodward
