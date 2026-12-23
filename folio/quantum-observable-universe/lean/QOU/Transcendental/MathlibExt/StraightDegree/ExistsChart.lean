import MathlibExt.SmallCentredSimplex
import MathlibExt.StraightDegree.Geometry
import Mathlib.Analysis.Normed.Module.Ball.Homeomorph
import Mathlib.Analysis.InnerProductSpace.PiL2

/-!
# The space of a geometry is a manifold

Archimedean step: T3 exists_chart

A Hausdorff space with a geometry of dimension `m + 1` that fills its hyperplane locally has
arbitrarily small open sets around each point that are homeomorphic to `ℝᵐ⁺¹`.

**Why.** `L` is a homeomorphism from a small neighbourhood of `x` to a ball in the hyperplane `φ =
1`.
-/

set_option autoImplicit false

namespace MathlibExt.StraightDegree

open Set Filter Topology MathlibExt.SmallCentredSimplex

/-- A geometry of dimension `m + 1` that fills its hyperplane locally is a manifold of dimension
`m + 1`. -/
theorem Geom.Full.exists_chart {m : ℕ} {V : Type*} [NormedAddCommGroup V] [NormedSpace ℝ V]
  {Y : Type*} [TopologicalSpace Y] {g : Geom (m + 1) V Y}
    [T2Space Y] (hg : g.Full) (x : Y) {N : Set Y} (hNo : IsOpen N) (hxN : x ∈ N) :
    ∃ U : Set Y, IsOpen U ∧ x ∈ U ∧ U ⊆ N ∧ Nonempty (U ≃ₜ EuclideanSpace ℝ (Fin (m + 1))) := by
  have hC' : ∀ᶠ w in 𝓝 (g.L x), ∀ y, g.L y = w → y ∈ N := by
    have hN := hNo.mem_nhds hxN
    rw [g.ind.nhds_eq_comap, mem_comap] at hN
    obtain ⟨T, hT, hTC⟩ := hN
    filter_upwards [hT] with w hw y hy
    exact hTC (by rw [mem_preimage, hy]; exact hw)
  obtain ⟨W, hWo, hxW, hW⟩ := hg x
  obtain ⟨ε, hε, hb⟩ := Metric.eventually_nhds_iff_ball.1
    ((eventually_of_mem (hWo.mem_nhds hxW) hW).and hC')
  have hemb : IsEmbedding g.L := ⟨g.ind, fun a b h => (g.ind.inseparable_iff.1 (h ▸ .refl _)).eq⟩
  haveI := g.finiteDimensional
  let K := LinearMap.ker g.φ
  let U : Set Y := g.L ⁻¹' Metric.ball (g.L x) ε
  have hmem : ∀ y : Y, g.L y - g.L x ∈ K := fun y => by simp [K, g.φ_L]
  let F : U → Metric.ball (0 : K) ε := fun y => ⟨⟨g.L y - g.L x, hmem _⟩, by
    have h : g.L y ∈ Metric.ball (g.L x) ε := y.2
    rw [Metric.mem_ball, dist_eq_norm] at h
    rw [Metric.mem_ball, dist_zero_right]; exact h⟩
  have hFs : Function.Surjective F := fun k => by
    have hk : ‖((k : K) : V)‖ < ε := by
      have := k.2
      rwa [Metric.mem_ball, dist_zero_right] at this
    have h1 : g.L x + (k : K) ∈ Metric.ball (g.L x) ε := by
      rw [Metric.mem_ball, dist_eq_norm, add_sub_cancel_left]; exact hk
    obtain ⟨y, hy⟩ := (hb _ h1).1 (by
      have : g.φ ((k : K) : V) = 0 := (k : K).2
      rw [map_add, g.φ_L, this, add_zero])
    exact ⟨⟨y, by rw [mem_preimage, hy]; exact h1⟩,
      Subtype.ext (Subtype.ext (by simp [F, hy]))⟩
  have hFe : IsEmbedding F := by
    refine IsEmbedding.of_comp (f := F)
      (g := fun k : Metric.ball (0 : K) ε => g.L x + ((k : K) : V)) ?_ ?_ ?_
    · exact Continuous.subtype_mk (Continuous.subtype_mk
        ((g.ind.continuous.comp continuous_subtype_val).sub continuous_const) _) _
    · exact continuous_const.add (continuous_subtype_val.comp continuous_subtype_val)
    · convert hemb.comp (IsEmbedding.subtypeVal (p := (· ∈ U))) using 1
      funext y; simp [F]
  let e₁ : U ≃ₜ Metric.ball (0 : K) ε := hFe.toHomeomorphOfSurjective hFs
  let e₂ : K ≃ₜ Metric.ball (0 : K) ε :=
    ((Homeomorph.Set.univ K).symm.trans (Homeomorph.setCongr
      (OpenPartialHomeomorph.univBall_source (0 : K) ε).symm)).trans
      ((OpenPartialHomeomorph.univBall (0 : K) ε).toHomeomorphSourceTarget.trans
        (Homeomorph.setCongr (OpenPartialHomeomorph.univBall_target (0 : K) hε)))
  have hfr : Module.finrank ℝ K = Module.finrank ℝ (EuclideanSpace ℝ (Fin (m + 1))) := by
    rw [finrank_ker g.rank (g.φ_L x)]; simp
  exact ⟨U, Metric.isOpen_ball.preimage g.ind.continuous, Metric.mem_ball_self hε,
    fun y hy => (hb _ hy).2 y rfl,
    ⟨(e₁.trans e₂.symm).trans (ContinuousLinearEquiv.ofFinrankEq hfr).toHomeomorph⟩⟩

end MathlibExt.StraightDegree
