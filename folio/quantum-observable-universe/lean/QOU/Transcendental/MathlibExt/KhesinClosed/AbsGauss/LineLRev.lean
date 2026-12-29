import QOU.Transcendental.MathlibExt.KhesinClosed.AbsGauss.LineLMono

/-!
# The absolute Gauss integral of two curves in a ball of a chart: `lineL_rev`

One step towards `absGauss_le_kap`; see `AbsGauss.lean`.

Archimedean step: T2 lineL_rev
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking

namespace MathlibExt.KhesinClosed

noncomputable section

variable {M : Type*} [TopologicalSpace M]
variable {k : OpenPartialHomeomorph M R3} {F : M → R3 → ℝ≥0∞}

/-- The integral along the reversed curve. -/
lemma lineL_rev (hF : Homog F) (c : ℝ → M) : lineL k F (rev 1 c) = lineL k F c := by
  have h1 := lintegral_affine (k := k) hF c (α := -1) (β := 1) (by norm_num) (Icc 0 1)
  have h2 : (fun t : ℝ => -1 * t + 1) ⁻¹' Icc 0 1 = Icc 0 1 := by
    ext t; simp only [mem_preimage, mem_Icc]; constructor <;> rintro ⟨h, h'⟩ <;>
      constructor <;> linarith
  rw [h2] at h1
  refine Eq.trans ?_ h1
  have h3 : rev 1 c = fun t => c (-1 * t + 1) := funext fun t => by
    rw [rev]; congr 1; ring
  rw [h3]; rfl

end

end MathlibExt.KhesinClosed
