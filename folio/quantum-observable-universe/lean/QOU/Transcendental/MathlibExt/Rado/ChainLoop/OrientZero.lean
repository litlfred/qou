/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains
import QOU.Transcendental.MathlibExt.Rado.Assembly
import QOU.Transcendental.MathlibExt.Rado.JordanFan
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# The boundary loop of a cycle of arcs: `orient_zero`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `orient_zero`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

theorem orient_zero (d : E × Bool) : orient p d 0 = src p d := by
  unfold orient src; split_ifs <;> simp

end Chain

end MathlibExt.Rado
