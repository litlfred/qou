import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.ExistsEquiv

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 21 of 30: `endo_chart`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantHermitian.endo_chart`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantHermitian

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantHermitian C)

/-- The almost complex structure in the chart at `x`. -/
theorem endo_chart (x : C.Space) {u : E6} (hu : u ∈ C.φ.target) (v : E6) :
    chartEndo (fun _ : C.Space => D.J₀) x v u = (D.Θ u).inverse (D.J₀ (D.Θ u v)) := by
  obtain ⟨e, he⟩ := D.exists_equiv hu
  obtain ⟨h, h0, h1⟩ := D.exists_dChartSymm x hu
  have h2 : D.Θ u (chartEndo (fun _ : C.Space => D.J₀) x v u) = D.J₀ (D.Θ u v) := by
    refine D.ext_g fun z => ?_
    have h3 := comp_chart x hu (D.J₀ (dChartSymm x u v))
    have h4 : fderiv ℝ (C.move h) 0 (D.Θ u (chartEndo (fun _ : C.Space => D.J₀) x v u)) =
        fderiv ℝ (C.move h) 0 (D.J₀ (D.Θ u v)) := by
      rw [D.J_inv h h0]
      rw [h1] at h3
      rw [chartEndo, h1]
      exact h3
    rw [← D.g_inv h h0, h4, D.g_inv h h0]
  rw [← h2, ← he, ContinuousLinearMap.inverse_equiv]
  exact (e.symm_apply_apply _).symm

end InvariantHermitian

end QOU.Eightfold.ButruilleNK
