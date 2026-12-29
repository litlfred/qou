/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.ChainLoop.IsCycleLengthPos

/-!
# The boundary loop of a cycle of arcs: `loop_eq`

One step of `QOU.Transcendental.MathlibExt.Rado.ChainLoop`.

Archimedean step: T3 `loop_eq`
-/

namespace MathlibExt.Rado

open Set Metric Schoenflies unitInterval

/-- Which of `k` equal sectors of `[0, 1]` the time `t` is in. -/
noncomputable def idx (k : ℕ) (t : ℝ) : ℕ := min ⌊k * t⌋₊ (k - 1)

namespace Chain

variable {E : Type*} {p : E → ℝ → Plane}

variable (p) in
/-- The loop that runs the `i`-th arc of `ds` during the `i`-th of `ds.length` equal sectors. -/
noncomputable def loop (ds : List (E × Bool)) (t : ℝ) : Plane :=
  if h : idx ds.length t < ds.length then
    orient p ds[idx ds.length t] (ds.length * t - idx ds.length t)
  else 0

theorem loop_eq {ds : List (E × Bool)} {t : ℝ} {j : ℕ} (h : idx ds.length t = j)
    (hj : j < ds.length) : loop p ds t = orient p ds[j] (ds.length * t - j) := by
  subst h
  simp only [loop, dif_pos hj]

end Chain

end MathlibExt.Rado
