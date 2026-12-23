/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import QOU.Transcendental.BraidKnotOctonion.Markov.PathAssembly
import QOU.BraidsAndKnots.GenBraid.MoveVertex

set_option autoImplicit false

/-!
# The one-vertex move theorem in the form of `MoveVertexAll`

`move_vertex` (T3 braid thread) says that a one-vertex move keeps the closed braid read through any
generic cuts of its two ends. A `PathStep` is exactly its hypothesis, so it gives `MoveVertexAll`.

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

/-- **The one-vertex move theorem**, in the form used by the path half of Markov's theorem. -/
theorem moveVertexAll : MoveVertexAll := by
  intro m M σ d D₀ D₁ β₀ β₁ hst h₀ h₁
  obtain ⟨p, k, hk, hD, hA, hG₀, hG₁⟩ := hst
  obtain ⟨N, c, hc, hG, rfl⟩ := h₀
  obtain ⟨N', c', hc', hG', rfl⟩ := h₁
  have hM : 2 ≤ M := by have := (hA 0 ⟨le_rfl, zero_le_one⟩).three; omega
  exact move_vertex hM hk hD (fun s hs => (hA s hs).slab) hG₀ hG₁ hc.one hc.zero hc.last hc.mono hG
    hc'.one hc'.zero hc'.last hc'.mono hG'

end QOU.MathlibExt.PL
