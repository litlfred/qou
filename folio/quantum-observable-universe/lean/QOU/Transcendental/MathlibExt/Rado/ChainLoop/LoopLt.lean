/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.LoopEq
import MathlibExt.Rado.FloorRound

/-!
# The boundary loop of a cycle of arcs: `loop_lt`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `loop_lt`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

theorem loop_lt {ds : List (E × Bool)} {i : ℕ} (hi : i < ds.length) {s : ℝ} (h0 : 0 ≤ s)
    (h1 : s < 1) : loop p ds ((i + s) / ds.length) = orient p ds[i] s := by
  have hk : 0 < ds.length := by omega
  have hk' : (ds.length : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  rw [loop_eq (min_floor_mul_eq_of_mul_eq (t := ((i : ℝ) + s) / ds.length) hi h0 h1
    (by field_simp)) hi]
  congr 1; field_simp; ring

end Chain

end MathlibExt.Rado
