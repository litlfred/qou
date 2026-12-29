import QOU.Transcendental.MathlibExt.KhesinClosed.SmoothApproximation.SmoothStep

/-!
# Smooth approximation of a map of the plane into a compact manifold

A continuous map `f : ℂ → M` is approximated by a `C¹` map, with an error below a given positive
continuous function (`exists_smooth_near`). The map is made smooth in finitely many steps, one for
each chart of a finite cover (`smooth_step`).

Archimedean step: T1 exists_smooth_near partition of unity on the plane
-/

set_option autoImplicit false
open Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.KhesinCorrected

namespace MathlibExt.KhesinClosed

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
  {M : Type*} [MetricSpace M] [ChartedSpace H M]

/-- **Smooth approximation** of a continuous map of the plane into a compact manifold. -/
theorem exists_smooth_near [CompactSpace M] [IsManifold I ∞ M]
    (hI : ∀ x : M, extChartAt I x x ∈ interior (range I)) {f : ℂ → M} (hf : Continuous f)
    {e : ℂ → ℝ} (he : Continuous e) (he0 : ∀ z, 0 < e z) :
    ∃ f' : ℂ → M, ContMDiff 𝓘(ℝ, ℂ) I 1 f' ∧ ∀ z, dist (f' z) (f z) < e z := by
  obtain ⟨δ, hδ, hch⟩ := exists_chart_radius (I := I) (M := M) hI one_pos
  have h2 : 0 < δ / 2 := by linarith
  have key : ∀ s : Finset M, ∀ e : ℂ → ℝ, Continuous e → (∀ z, 0 < e z) →
      ∃ f' : ℂ → M, Continuous f' ∧ (∀ z, dist (f' z) (f z) < e z) ∧
        ∀ z, (∃ x ∈ s, dist (f z) x ≤ δ / 2) → ContMDiffAt 𝓘(ℝ, ℂ) I 1 f' z := fun s => by
    induction s using Finset.cons_induction with
    | empty =>
      exact fun e _ he0 => ⟨f, hf, fun z => by rw [dist_self]; exact he0 z,
        fun z ⟨x, hx, _⟩ => absurd hx (Finset.notMem_empty x)⟩
    | cons x s _ ih =>
      intro e he he0
      obtain ⟨f₁, c₁, d₁, s₁⟩ := ih (fun z => min (e z / 2) (δ / 4))
        ((he.div_const 2).min continuous_const) fun z =>
          lt_min (by linarith [he0 z]) (by linarith)
      obtain ⟨k, hk, hks, -⟩ := hch x
      obtain ⟨f₂, c₂, d₂, s₂⟩ := smooth_step hk c₁ (A := {z | dist (f z) x ≤ δ / 2})
        (isClosed_le (hf.dist continuous_const) continuous_const) (fun z hz => hks (by
          have h3 : dist (f z) x ≤ δ / 2 := hz
          have h4 := (d₁ z).trans_le (min_le_right _ _)
          rw [Metric.mem_ball]
          linarith [dist_triangle (f₁ z) (f z) x]))
        (e := fun z => e z / 2) (he.div_const 2) fun z => by linarith [he0 z]
      refine ⟨f₂, c₂, fun z => ?_, fun z ⟨y, hy, hd⟩ => s₂ z ?_⟩
      · have h4 := (d₁ z).trans_le (min_le_left _ _)
        linarith [d₂ z, dist_triangle (f₂ z) (f₁ z) (f z)]
      · rcases Finset.mem_cons.1 hy with rfl | hy
        · exact Or.inr hd
        · exact Or.inl (s₁ z ⟨y, hy, hd⟩)
  obtain ⟨s, -, hs⟩ := (isCompact_univ (X := M)).elim_nhds_subcover (fun x => Metric.ball x (δ / 2))
    fun x _ => Metric.ball_mem_nhds x h2
  obtain ⟨f', -, d, hs'⟩ := key s e he he0
  refine ⟨f', fun z => hs' z ?_, d⟩
  obtain ⟨x, hx, h⟩ := mem_iUnion₂.1 (hs (mem_univ (f z)))
  exact ⟨x, hx, (Metric.mem_ball.1 h).le⟩

end MathlibExt.KhesinClosed
