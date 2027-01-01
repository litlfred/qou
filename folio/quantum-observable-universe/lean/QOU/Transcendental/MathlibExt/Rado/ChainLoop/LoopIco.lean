/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.LoopSector
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.LoopEq

/-!
# The boundary loop of a cycle of arcs: `loop_Ico`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `loop_Ico`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (hs : Sys p)

include hs

omit hs in
theorem loop_Ico {ds : List (E × Bool)} (hk : 0 < ds.length) {t : ℝ} (ht : t ∈ Ico (0 : ℝ) 1) :
    ∃ i, ∃ hi : i < ds.length, ∃ s : ℝ, 0 ≤ s ∧ s < 1 ∧ t = (i + s) / ds.length ∧
      loop p ds t = orient p ds[i] s := by
  have hk' : (0 : ℝ) < ds.length := by exact_mod_cast hk
  have hkt : 0 ≤ (ds.length : ℝ) * t := mul_nonneg hk'.le ht.1
  refine ⟨⌊(ds.length : ℝ) * t⌋₊, ?_, (ds.length : ℝ) * t - ⌊(ds.length : ℝ) * t⌋₊,
    by linarith [Nat.floor_le hkt], by linarith [Nat.lt_floor_add_one ((ds.length : ℝ) * t)],
    by field_simp; ring, ?_⟩
  · rw [Nat.floor_lt hkt]; nlinarith [ht.2]
  · have hi : ⌊(ds.length : ℝ) * t⌋₊ < ds.length := by rw [Nat.floor_lt hkt]; nlinarith [ht.2]
    exact loop_eq (by unfold idx; omega) hi

end Chain

end MathlibExt.Rado
