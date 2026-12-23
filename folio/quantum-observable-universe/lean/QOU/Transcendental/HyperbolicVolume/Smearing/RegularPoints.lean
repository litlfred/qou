import QOU.Transcendental.HyperbolicVolume.Smearing.Near
import QOU.Transcendental.HyperbolicVolume.Cone
import QOU.Core.HyperbolicVolume.RegularVertices

/-!
# Points over the vertices of the regular ideal tetrahedron

The points `(b, s)` of `H³` over the vertices `b` tend to them as `s → 0`, and so do all points within a
fixed distance `C` of them, at the same rate: these are within `2 s cosh C` of `b` in the coordinates of
the upper half space (`near`).

Archimedean step: T3 exists_regP
-/

set_option autoImplicit false

noncomputable section

namespace QOU.HyperbolicVolume

open Complex Set Filter Topology QOU.FluidDynamics

/-- The point at height `s` over a vertex. -/
def regP (w : ℂ) (s : ℝ) (hs : 0 < s) (i : Fin 4) : H3 := ⟨regV w i, s, hs⟩

/-- **All points within `C` of the points over the vertices tend to the vertices.** -/
theorem exists_regP (w : ℂ) (C : ℝ) {U : Set (Fin 4 → ℝ × ℂ × ℝ)} (hU : U ∈ 𝓝 (regE w)) :
    ∃ (s : ℝ) (hs : 0 < s), ∀ q : Fin 4 → H3, (∀ i, dist (q i) (regP w s hs i) ≤ C) →
      liftH ∘ q ∈ U := by
  let F : (Fin 4 → ℂ × ℝ) → Fin 4 → ℝ × ℂ × ℝ := fun x i =>
    (‖(x i).1‖ ^ 2 + (x i).2 ^ 2, (x i).1, 1)
  have hF : Continuous F := by fun_prop
  have h0 : F (fun i => (regV w i, 0)) = regE w := by
    funext i; simp [F, regE, Complex.normSq_eq_norm_sq]
  rw [← h0] at hU
  obtain ⟨δ, hδ, hb⟩ := Metric.mem_nhds_iff.1 (hF.continuousAt.preimage_mem_nhds hU)
  have hc : 0 < 2 * Real.cosh C := by have := Real.cosh_pos C; positivity
  refine ⟨δ / 2 / (2 * Real.cosh C), by positivity, fun q hq => ?_⟩
  refine hb (a := fun i => ((q i).z, (q i).t)) ?_
  rw [Metric.mem_ball, dist_pi_lt_iff hδ]
  intro i
  have h := near (hq i)
  have e : 2 * Real.cosh C * (δ / 2 / (2 * Real.cosh C)) = δ / 2 := by field_simp
  have h1 : (q i).t ≤ δ / 2 := h.1.trans_eq e
  have h2 : ‖(q i).z - regV w i‖ ≤ δ / 2 := h.2.trans_eq e
  rw [Prod.dist_eq, max_lt_iff, dist_eq_norm, Real.dist_eq, sub_zero, abs_of_pos (q i).pos]
  exact ⟨h2.trans_lt (half_lt_self hδ), h1.trans_lt (half_lt_self hδ)⟩

end QOU.HyperbolicVolume
