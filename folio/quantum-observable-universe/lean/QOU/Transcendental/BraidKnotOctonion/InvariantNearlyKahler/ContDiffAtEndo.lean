import QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler.ContDiffAtMetric

/-!
# Invariant nearly Kähler structures on homogeneous spaces, step 27 of 30: `contDiffAt_endo`

The overview is in `QOU.Transcendental.BraidKnotOctonion.InvariantNearlyKahler`.

Archimedean step: T3 `QOU.Eightfold.ButruilleNK.InvariantHermitian.contDiffAt_endo`
-/

namespace QOU.Eightfold.ButruilleNK

open scoped Manifold ContDiff Topology
open Filter

namespace InvariantHermitian

variable {G M : Type} [Group G] [TopologicalSpace M] [MulAction G M] {C : ChartedAction G M}
  (D : InvariantHermitian C)

theorem contDiffAt_endo (v : E6) :
    ContDiffAt ℝ ∞ (fun u => (D.Θ u).inverse (D.J₀ (D.Θ u v))) 0 := by
  have h1 : ContDiffAt ℝ ∞ (fun u => (D.Θ u).inverse) 0 := by
    refine ContDiffAt.comp (0 : E6) (g := ContinuousLinearMap.inverse) ?_ D.Θ_smooth
    rw [D.Θ_zero]
    exact contDiffAt_map_inverse (ContinuousLinearEquiv.refl ℝ E6)
  exact h1.clm_apply (D.J₀.contDiff.contDiffAt.comp 0 (D.Θ_smooth.clm_apply contDiffAt_const))

end InvariantHermitian

end QOU.Eightfold.ButruilleNK
