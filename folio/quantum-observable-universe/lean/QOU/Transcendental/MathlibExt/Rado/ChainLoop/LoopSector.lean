/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.LoopLt
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.LoopEq

/-!
# The boundary loop of a cycle of arcs: `loop_sector`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `loop_sector`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

theorem loop_sector {ds : List (E × Bool)} (hc : IsCycle p ds) {i : ℕ} (hi : i < ds.length)
    {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1) :
    loop p ds ((i + s) / ds.length) = orient p ds[i] s := by
  rcases h1.lt_or_eq with h1 | rfl
  · exact loop_lt hi h0 h1
  have hk : 0 < ds.length := by omega
  have hk' : (ds.length : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  have hkt : (ds.length : ℝ) * ((i + 1) / ds.length) = ((i + 1 : ℕ) : ℝ) := by
    push_cast; field_simp
  have hf : ⌊(ds.length : ℝ) * ((i + 1) / ds.length)⌋₊ = i + 1 := by
    rw [hkt, Nat.floor_natCast]
  have hsucc := hc.getElem_succ hs i hi
  rw [orient_one]
  by_cases h' : i + 1 < ds.length
  · have hid : idx ds.length ((i + 1) / ds.length) = i + 1 := by unfold idx; rw [hf]; omega
    rw [loop_eq hid h', hsucc, dif_pos h', hkt, sub_self, orient_zero]
  · have hid : idx ds.length ((i + 1) / ds.length) = i := by unfold idx; rw [hf]; omega
    rw [loop_eq hid hi, hkt, ← orient_one]
    congr 1; push_cast; ring

end Chain

end MathlibExt.Rado
