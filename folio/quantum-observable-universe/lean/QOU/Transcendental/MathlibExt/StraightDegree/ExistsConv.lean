import MathlibExt.StraightDegree.Geometry
import Mathlib.Analysis.Normed.Module.Convex

/-!
# Small convex neighbourhoods

Archimedean step: T3 exists_conv

In a geometry `L : Y → ℝᵈ⁺¹` every point has arbitrarily small open neighbourhoods that contain the
hull of each finite family of their points.

**Why.** The topology of `Y` is induced by `L`, and the preimage of a ball is convex: in the
hyperplane `φ = 1` a point of the cone on `L vᵢ` is a convex combination of the `L vᵢ`.
-/

set_option autoImplicit false

namespace MathlibExt.StraightDegree

open Set Topology MathlibExt.OrderedConeCocycle

/-- **Small convex neighbourhoods exist.** -/
theorem Geom.exists_conv {d : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] (g : Geom d V Y) {y : Y} {U : Set Y}
    (hUo : IsOpen U) (hy : y ∈ U) : ∃ C, IsOpen C ∧ y ∈ C ∧ C ⊆ U ∧ g.Conv C := by
  have hU := hUo.mem_nhds hy
  rw [g.ind.nhds_eq_comap, Filter.mem_comap] at hU
  obtain ⟨T, hT, hTU⟩ := hU
  obtain ⟨ε, hε, hb⟩ := Metric.mem_nhds_iff.1 hT
  refine ⟨g.L ⁻¹' Metric.ball (g.L y) ε, Metric.isOpen_ball.preimage g.ind.continuous,
    Metric.mem_ball_self hε, (preimage_mono hb).trans hTU, ?_⟩
  rintro ι _ v hv p ⟨r, hr, c, hc, h⟩
  have hsum : r = ∑ i, c i := by
    have := congrArg g.φ h
    simpa [g.φ_L] using this
  have h2 : g.L p = ∑ i, (r⁻¹ * c i) • (g.L ∘ v) i := by
    simp only [MulAction.mul_smul, ← Finset.smul_sum]
    rw [← h, smul_smul, inv_mul_cancel₀ hr.ne', one_smul]
  show g.L p ∈ Metric.ball (g.L y) ε
  rw [h2]
  refine (convex_ball _ _).sum_mem (fun i _ => mul_nonneg (inv_nonneg.2 hr.le) (hc i)) ?_
    fun i _ => hv i
  rw [← Finset.mul_sum, ← hsum, inv_mul_cancel₀ hr.ne']

end MathlibExt.StraightDegree
