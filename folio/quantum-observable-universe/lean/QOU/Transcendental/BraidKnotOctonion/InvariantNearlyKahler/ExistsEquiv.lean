import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.CompChart

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 20 of 30: `exists_equiv`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantHermitian.exists_equiv`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantHermitian

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantHermitian C)

/-- The coframe is invertible. -/
theorem exists_equiv {u : E6} (hu : u ∈ C.φ.target) :
    ∃ e : E6 ≃L[ℝ] E6, (e : E6 →L[ℝ] E6) = D.Θ u := by
  have hinj : Function.Injective (D.Θ u) := (injective_iff_map_eq_zero _).mpr fun v hv => by
    by_contra hne
    obtain ⟨h, -, h1⟩ := D.exists_dChartSymm C.base hu
    have h2 := chart_comp (C.base : C.Space) hu v
    rw [h1, ContinuousLinearMap.comp_apply, hv, map_zero] at h2
    erw [map_zero] at h2
    exact hne h2.symm
  exact ⟨(LinearEquiv.ofInjectiveEndo (D.Θ u).toLinearMap hinj).toContinuousLinearEquiv,
    ContinuousLinearMap.ext fun v => rfl⟩

end InvariantHermitian

end QOU.Eightfold.ButruilleNK
