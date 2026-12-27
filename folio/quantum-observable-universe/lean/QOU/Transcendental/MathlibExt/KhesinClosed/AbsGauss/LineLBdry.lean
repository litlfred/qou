import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.LineLJn

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `lineL_bdry`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 lineL_bdry
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

/-- The integral along the boundary of a cell. -/
lemma lineL_bdry (hF : Homog F) (e₁ e₂ e₃ e₄ : ℝ → M) : lineL k F (bdry e₁ e₂ e₃ e₄) =
    lineL k F e₁ + lineL k F e₂ + lineL k F e₃ + lineL k F e₄ := by
  rw [bdry, lineL_jn hF, lineL_jn hF, lineL_jn hF, lineL_rev hF, lineL_rev hF, add_assoc, add_assoc,
    add_assoc]

end

end MathlibExt.KhesinClosed
