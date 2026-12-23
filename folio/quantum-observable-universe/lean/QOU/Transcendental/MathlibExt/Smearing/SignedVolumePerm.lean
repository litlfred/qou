/- Copyright (c) 2026 Quantum Observable Universe Contributors. Released under Apache 2.0 license. -/
import MathlibExt.Smearing.HullPerm
import QOU.Transcendental.MathlibExt.StraightDegree.SignedVolume

/-!
# An odd permutation of the vertices changes the sign of the volume

Archimedean step: T3 Geom.svol_perm
-/

set_option autoImplicit false

noncomputable section

namespace MathlibExt.StraightDegree

open Set Filter Topology MeasureTheory MathlibExt.OrderedConeCocycle

variable {d : ℕ} {V Y : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V] [TopologicalSpace Y]
  (g : Geom d V Y) [MeasurableSpace Y] {ν : Measure Y}

/-- **An odd permutation of the vertices changes the sign of the volume.** -/
theorem Geom.svol_perm [BorelSpace Y] {σ : Equiv.Perm (Fin (d + 1))} (hσ : Equiv.Perm.sign σ = -1)
    (w : Fin (d + 1) → Y) : g.svol ν univ (w ∘ σ) = - g.svol ν univ w := by
  rw [Geom.svol_univ, Geom.svol_univ, g.hull_perm]
  have h : g.ω (g.L ∘ (w ∘ σ)) = -g.ω (g.L ∘ w) := by
    have := g.ω.map_perm (g.L ∘ w) σ
    rw [hσ] at this
    simpa [Function.comp_assoc] using this
  rw [h, Left.sign_neg]
  push_cast
  ring

end MathlibExt.StraightDegree
