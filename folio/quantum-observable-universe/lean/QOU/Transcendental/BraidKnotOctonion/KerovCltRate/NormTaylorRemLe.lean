/-
Copyright (c) 2026 Quantum Observable Universe Contributors. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
-/
import QOU.Transcendental.BraidKnotOctonion.KerovCltRate.SumTaylorRem
import QOU.Transcendental.MathlibExt.ExpTaylorTwo

/-!
# The remainder in even powers

Archimedean step: T3 `norm_taylorRem_le`
-/

set_option autoImplicit false

namespace QOU.BraidKnot.PlancherelContentMoments

open Finset QOU.Mathlib QOU.BraidKnot.SpechtClassification
open QOU.BraidKnot.JucysMurphy (cellContent)

/-- The remainder at `s c`, bounded by even powers of `c`. -/
theorem norm_taylorRem_le {ε : ℝ} (hε : 0 < ε) (s : ℝ) (c : ℤ) :
    ‖taylorRem (s * c)‖ ≤ (ε * s ^ 2 * c ^ 2 + s ^ 4 / ε * c ^ 4) / 12 := by
  have h1 := MathlibExt.norm_exp_sub_taylor_two (s * c)
  have h2 := abs_cube_le hε (s * c)
  refine h1.trans ?_
  calc |s * c| ^ 3 / 6 ≤ (ε * (s * c) ^ 2 + (s * c) ^ 4 / ε) / 2 / 6 := by gcongr
    _ = _ := by ring

end QOU.BraidKnot.PlancherelContentMoments
