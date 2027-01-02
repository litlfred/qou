/-
Copyright (c) 2026 Leitner. Released under the CC BY 4.0 license.
-/
import QOU.Transcendental.MathlibExt.Rado.Chains.TgtMem
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil
import QOU.Transcendental.MathlibExt.Rado.Chains.PsetNil

/-!
# Paths and cycles of arcs in the plane: `meet_d`

One step of `QOU.Transcendental.MathlibExt.Rado.Chains`.

Archimedean step: T3 `meet_d`
-/

namespace MathlibExt.Rado

open Set Schoenflies unitInterval

namespace Chain

variable {E : Type*} (p : E → ℝ → Plane)

variable {p}

variable (hs : Sys p)

include hs

theorem meet_d {d d' : E × Bool} (h : d.1 ≠ d'.1) {z : Plane} (hz : z ∈ dset p d)
    (hz' : z ∈ dset p d') : z = src p d ∨ z = tgt p d := by
  obtain ⟨e, b⟩ := d
  rcases hs.meet e d'.1 h z hz hz' with h0 | h0 <;> cases b <;> simp [src, tgt, h0]

end Chain

end MathlibExt.Rado
