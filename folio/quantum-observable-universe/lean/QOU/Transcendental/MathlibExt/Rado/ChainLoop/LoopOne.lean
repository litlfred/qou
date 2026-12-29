/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.LoopZero
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# The boundary loop of a cycle of arcs: `loop_one`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `loop_one`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

theorem loop_one {ds : List (E × Bool)} (hc : IsCycle p ds) :
    loop p ds 1 = src p (ds[0]'(hc.length_pos)) := by
  have hk := hc.length_pos
  have hk' : (ds.length : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  have := loop_sector hs hc (i := ds.length - 1) (by omega) zero_le_one le_rfl
  rw [show ((((ds.length - 1 : ℕ) : ℝ) + 1) / ds.length) = 1 by
    rw [Nat.cast_sub (by omega)]; field_simp; ring, orient_one] at this
  rw [this, hc.getElem_succ hs _ (by omega), dif_neg (by omega)]

end Chain

end MathlibExt.Rado
