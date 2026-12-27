import QOU.Transcendental.MathlibExt.KhesinClosed.LocalFlow.ExistsLocalFlowOfPos

/-!
# Liouville's theorem near a point

`X` is a field on an open set of `ℝ³` and `q` a function without zeros there, such that `q X` is a
curl. Near each point `X` agrees with a field on `ℝ³` with a flow for all times, and this flow
preserves a measure that has the density `|q|` near the point (`exists_local_flow`).

The proof cuts off the potential, not the field: `curl (χ a)` has no divergence.

Archimedean step: T2 exists_local_flow by smooth functions
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

local notation "V3" => EuclideanSpace ℝ (Fin 3)

/-- **Liouville's theorem near a point.** -/
theorem exists_local_flow {X a : V3 → V3} {q : V3 → ℝ} {u₀ : V3} {R : ℝ} (hR : 0 < R)
    (hX : ContDiffOn ℝ 1 X (Metric.ball u₀ R)) (hq : ContDiffOn ℝ 1 q (Metric.ball u₀ R))
    (hq0 : ∀ u ∈ Metric.ball u₀ R, q u ≠ 0) (ha : ContDiffOn ℝ 1 a (Metric.ball u₀ R))
    (hcurl : ∀ u ∈ Metric.ball u₀ R, curlE a u = q u • X u) :
    ∃ r Y K Ξ G w, 0 < r ∧ r < R ∧ IsLocalFlow X q u₀ r Y K Ξ G w := by
  have hc : IsPreconnected (Metric.ball u₀ R) := (convex_ball u₀ R).isPreconnected
  have hsign : (∀ u ∈ Metric.ball u₀ R, 0 < q u) ∨ ∀ u ∈ Metric.ball u₀ R, q u < 0 := by
    by_contra h
    push_neg at h
    obtain ⟨⟨u, hu, h1⟩, v, hv, h2⟩ := h
    obtain ⟨z, hz, h3⟩ := hc.intermediate_value hu hv hq.continuousOn ⟨h1, h2⟩
    exact hq0 z hz h3
  rcases hsign with h | h
  · exact exists_local_flow_of_pos hR hX hq h ha hcurl
  · obtain ⟨r, Y, K, Ξ, G, w, h1, h2, h3⟩ := exists_local_flow_of_pos (q := fun u => -q u)
      (a := fun u => -a u) hR hX hq.neg (fun u hu => neg_pos.2 (h u hu)) ha.neg fun u hu => by
        have : curlE (fun u => -a u) u = -curlE a u := by
          have e : ∀ j k, pd (fun u => -a u) j k u = -pd a j k u := fun j k => by
            simp only [pd]
            rw [show (fun u => -a u) = -a from rfl, fderiv_neg]
            simp
          ext i
          fin_cases i <;> simp [curlE, e] <;> ring
        rw [this, hcurl u hu, neg_smul]
    exact ⟨r, Y, K, Ξ, G, w, h1, h2, h3.lipschitz, h3.bound, h3.eqOn, h3.zero, h3.deriv,
      h3.continuous, fun x hx => (h3.density hx).trans (abs_neg _), h3.pres⟩

end MathlibExt.KhesinClosed
