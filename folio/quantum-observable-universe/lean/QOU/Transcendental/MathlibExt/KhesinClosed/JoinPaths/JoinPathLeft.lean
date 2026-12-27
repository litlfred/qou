import QOU.Transcendental.MathlibExt.KhesinClosed.ChartTranslation

/-!
# Paths that move every small set into one place: `joinPath_left`

One step towards `exists_moves`; see `JoinPaths.lean`.

Archimedean step: T2 joinPath_left
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

/-- First the path of `τ`, then the path of `ρ`. -/
def joinPath {M : Type*} (τ ρ : ℝ → M → M) (s : ℝ) (x : M) : M :=
  if s ≤ 1 / 2 then τ (2 * s) x else ρ (2 * s - 1) (τ 1 x)

lemma joinPath_left {M : Type*} (τ ρ : ℝ → M → M) {s : ℝ} (hs : s ≤ 1 / 2) (x : M) :
    joinPath τ ρ s x = τ (2 * s) x := if_pos hs

end

end MathlibExt.KhesinClosed
