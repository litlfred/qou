/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.LoopEq

/-!
# The boundary loop of a cycle of arcs: `idx_sector`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `idx_sector`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

theorem idx_sector {k i : ℕ} (hk : 0 < k) (hi : i < k) {s : ℝ} (h0 : 0 ≤ s) (h1 : s < 1) :
    idx k ((i + s) / k) = i := by
  have hk' : (k : ℝ) ≠ 0 := by exact_mod_cast hk.ne'
  have : (k : ℝ) * ((i + s) / k) = i + s := by field_simp
  have hf : ⌊(k : ℝ) * ((i + s) / k)⌋₊ = i := by
    rw [this, Nat.floor_eq_iff (by positivity)]; constructor <;> linarith
  unfold idx; rw [hf]; omega

end Chain

end MathlibExt.Rado
