/-
Copyright (c) 2026 QOU contributors. All rights reserved.
Released under Apache 2.0 license.
-/
import BraidKnotOctonion.Topology.PL.ConnectedSum.Carry

set_option autoImplicit false

/-!
# A point and a segment that move without meeting stay apart

Archimedean step: the distance from the moving point to the points of the moving segment is
continuous on a compact square, so it has a positive minimum (`exists_uniform_ball`).

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.MathlibExt.PL

open Set Metric

variable {E : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E]

lemma Straight.continuous {f : unitInterval → E} (hf : Straight f) : Continuous f := by
  obtain ⟨a, v, e⟩ := hf; rw [funext e]; fun_prop

/-- Points of a moving segment stay away from a moving point that never lies on it. -/
lemma exists_uniform_ball {z s t : unitInterval → E} (hz : Straight z) (hs : Straight s)
    (ht : Straight t) (h : ∀ θ, z θ ∉ segment ℝ (s θ) (t θ)) :
    ∃ δ > 0, ∀ θ, Disjoint (ball (z θ) δ) (segment ℝ (s θ) (t θ)) := by
  let f : unitInterval × unitInterval → ℝ := fun x =>
    dist ((1 - x.2.1) • s x.1 + x.2.1 • t x.1) (z x.1)
  have hf : Continuous f := by
    have := hz.continuous; have := hs.continuous; have := ht.continuous; fun_prop
  obtain ⟨x, -, hx⟩ := isCompact_univ.exists_isMinOn univ_nonempty hf.continuousOn
  have mem : ∀ (θ u : unitInterval), (1 - u.1) • s θ + u.1 • t θ ∈ segment ℝ (s θ) (t θ) :=
    fun θ u => ⟨1 - u.1, u.1, by linarith [u.2.2], u.2.1, by ring, rfl⟩
  refine ⟨f x, dist_pos.2 fun e => h x.1 (e ▸ mem x.1 x.2), fun θ => ?_⟩
  rw [Set.disjoint_left]
  rintro y hy ⟨u, v, hu, hv, huv, rfl⟩
  obtain rfl : u = 1 - v := by linarith
  have h1 : f x ≤ f (θ, (⟨v, hv, by linarith⟩ : unitInterval)) := hx (mem_univ _)
  exact h1.not_gt (mem_ball.1 hy)

end QOU.MathlibExt.PL
