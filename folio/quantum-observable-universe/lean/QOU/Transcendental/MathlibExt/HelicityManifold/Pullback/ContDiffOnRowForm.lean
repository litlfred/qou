import QOU.Transcendental.MathlibExt.HelicityManifold.Pullback.Coeff1PullOne

/-!
# The pull-back of a potential: `contDiffOn_rowForm`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `contDiffOn_rowForm`
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.KhesinClosed

namespace MathlibExt.HelicityManifold

noncomputable section

variable {H H' : Type*} [TopologicalSpace H] [TopologicalSpace H']
  {I : ModelWithCorners ℝ E3 H} {J : ModelWithCorners ℝ E3 H'}
  {M N : Type*} [TopologicalSpace M] [ChartedSpace H M]
  [TopologicalSpace N] [ChartedSpace H' N]

variable [IsManifold I ∞ M] [IsManifold J ∞ N]

omit [IsManifold J ∞ N] in
lemma contDiffOn_rowForm {α : OneForm J N} (hα : SmoothOne α) (y₀ : N) :
    ContDiffOn ℝ 1 (fun u => rowForm (coeffVec α y₀ u)) (extChartAt J y₀).target :=
  ContDiffOn.sum fun i _ =>
    ((contDiffOn_piLp 2).1 (contDiffOn_coeffVec hα y₀) i).smul contDiffOn_const

end

end MathlibExt.HelicityManifold
