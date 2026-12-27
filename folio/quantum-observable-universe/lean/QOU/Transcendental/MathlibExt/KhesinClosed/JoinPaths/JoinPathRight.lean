import QOU.Transcendental.MathlibExt.KhesinClosed.JoinPaths.JoinPathLeft

/-!
# Paths that move every small set into one place: `joinPath_right`

One step towards `exists_moves`; see `JoinPaths.lean`.

Archimedean step: T2 joinPath_right
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff NNReal ENNReal
open MathlibExt.ArnoldSphere MathlibExt.KhesinCorrected MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ E3 H}
  {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma joinPath_right {M : Type*} {τ ρ : ℝ → M → M} {s : ℝ} (hs : 1 / 2 ≤ s) {x : M}
    (h : ρ 0 (τ 1 x) = τ 1 x) : joinPath τ ρ s x = ρ (2 * s - 1) (τ 1 x) := by
  rcases hs.lt_or_eq with h1 | h1
  · exact if_neg (not_le.2 h1)
  · subst h1
    rw [joinPath_left _ _ le_rfl]
    norm_num [h]

end

end MathlibExt.KhesinClosed
