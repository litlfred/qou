/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.Braiding.AngularMove
import QOU.BraidsAndKnots.GenBraid.WordRelBraid

set_option autoImplicit false

/-!
# Moving one vertex keeps the closed braid

Two data `D₀`, `D₁` of an angular closed braid differ at one vertex, no two strands of a sector meet
along the segment between them, and both ends are in general position. Then any cut of `D₀` and any
cut of `D₁` read words with the same closed braid (`move_vertex`): the two words are, after a
rotation, related by braid relations (`AngRead.move_vertex_rel`), braid relations do not change the
braid (`wordBraid_eq_of_rel`), and a rotation does not change the closed braid
(`close_wordBraid_rotate`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set QOU.LinkCarrier

variable {m M : ℕ} {σ : Equiv.Perm (Fin (m + 1))} {D₀ D₁ : Fin (m + 1) → ℕ → ℝ × ℝ}
  {p : Fin (m + 1)} {k N N' : ℕ} {c c' : ℕ → ℝ}

/-- **Moving one vertex keeps the closed braid.** -/
theorem move_vertex (hM : 2 ≤ M) (hk : k < M)
    (hD : ∀ q j, (q ≠ p ∨ j ≠ k) → D₁ q j = D₀ q j)
    (hS : ∀ s ∈ Icc (0 : ℝ) 1, SlabDistinct M σ (AngRead.Ds D₀ D₁ s))
    (h₀ : InGeneral M σ D₀) (h₁ : InGeneral M σ D₁)
    (hN : 1 ≤ N) (hc0 : c 0 = 0) (hcN : c N = 1) (hmono : ∀ a b, a < b → b ≤ N → c a < c b)
    (hG : AngRead.Generic (M * N) σ (AngRead.cutDat M N c σ D₀))
    (hN' : 1 ≤ N') (hc0' : c' 0 = 0) (hcN' : c' N' = 1)
    (hmono' : ∀ a b, a < b → b ≤ N' → c' a < c' b)
    (hG' : AngRead.Generic (M * N') σ (AngRead.cutDat M N' c' σ D₁)) :
    close (wordBraid (AngRead.word (M * N) σ (AngRead.cutDat M N c σ D₀))) =
      close (wordBraid (AngRead.word (M * N') σ (AngRead.cutDat M N' c' σ D₁))) := by
  obtain ⟨u, v, u', v', e, e', h⟩ := AngRead.move_vertex_rel hM hk hD hS h₀ h₁ hN hc0 hcN hmono hG
    hN' hc0' hcN' hmono' hG'
  rw [e, e', close_wordBraid_rotate u v, close_wordBraid_rotate u' v', wordBraid_eq_of_rel h]

end QOU.MathlibExt.PL
