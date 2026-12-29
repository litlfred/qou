/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Fan.PsiNone
import QOU.Transcendental.MathlibExt.Rado.Fan.AlphaPos

/-!
# `MathlibExt.Rado.Fan` — the fan triangulation of the closed disc: `ψ_some`

One step of `QOU.Transcendental.MathlibExt.Rado.Fan`.

Archimedean step: T3 `ψ_some`
-/

namespace MathlibExt.Rado

open Set Finset

namespace Fan

variable (m : ℕ)

variable {m}

variable (m)

variable {m}

theorem ψ_some (hm : 3 ≤ m) {z : ℂ} {k : Fin m} {s : ℝ} (h0 : 0 ≤ s) (h1 : s ≤ 1)
    (harg : (Complex.arg z : Real.Angle) = ((((k : ℕ) + s) * α m : ℝ) : Real.Angle))
    (v : Fin m) :
    ψ m z (some v) =
      ‖z‖ * ((if v = k then 1 - s else 0) + (if v = succ (by omega) k then s else 0)) := by
  show ‖z‖ * wt v (Complex.arg z : Real.Angle) = _
  rw [harg, wt_eq hm k v h0 h1]

end Fan

end MathlibExt.Rado
