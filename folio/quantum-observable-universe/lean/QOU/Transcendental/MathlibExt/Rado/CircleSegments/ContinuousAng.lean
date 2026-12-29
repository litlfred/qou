/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.CircleSegments.ExistsTurn

/-!
# Cutting a round circle into arcs at marked points: `continuous_ang`

One step of `QOU.Transcendental.MathlibExt.Rado.CircleSegments`.

Archimedean step: T3 `continuous_ang`
-/

namespace MathlibExt.Rado

open Set Complex

namespace Arcs

variable {T : ℕ → ℝ} {n : ℕ}

theorem continuous_ang (k : ℕ) : Continuous (ang T k) := by unfold ang; fun_prop

end Arcs

end MathlibExt.Rado
