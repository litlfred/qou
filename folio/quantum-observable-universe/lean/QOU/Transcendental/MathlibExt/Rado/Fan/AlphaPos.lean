/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.MemSimplexIff

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `α_pos`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `α_pos`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

/-- The angle `2π / m` of one sector. -/
noncomputable def α : ℝ := 2 * Real.pi / m

/-- The next boundary vertex, `k + 1 mod m`. -/
def succ {m : ℕ} (hm : 0 < m) (k : Fin m) : Fin m := ⟨(k.val + 1) % m, Nat.mod_lt _ hm⟩

/-- The tent weight of boundary vertex `v` at angle `θ`: one at the vertex's own angle, falling
linearly to zero one sector away. -/
noncomputable def wt {m : ℕ} (v : Fin m) (θ : Real.Angle) : ℝ :=
  max 0 (1 - ‖θ - (((v : ℕ) : ℝ) * α m : ℝ)‖ / α m)

variable {m}

theorem α_pos (hm : 0 < m) : 0 < α m := by
  unfold α; have : (0 : ℝ) < m := by exact_mod_cast hm
  positivity

end Fan

end MathlibExt.Rado
