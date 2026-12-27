import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.FormAffine

/-!
# The integral of a potential along a curve: `form_congr`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 form_congr
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}

section defs

variable {M : Type*} [TopologicalSpace M] [ChartedSpace H M]

lemma form_congr (α : OneForm I M) {c c' : ℝ → M} {t : ℝ} (h : c' =ᶠ[𝓝 t] c) :
    α (c' t) (vel c' t) = α (c t) (vel c t) := by
  have h1 : (vel (I := I) c' t : KhesinCorrected.E3) = vel (I := I) c t := by
    unfold vel; rw [h.mfderiv_eq]; rfl
  have h2 : ∀ y (_ : y = c t) (v : KhesinCorrected.E3), (α y : KhesinCorrected.E3 →L[ℝ] ℝ) v =
      (α (c t) : KhesinCorrected.E3 →L[ℝ] ℝ) v := by rintro y rfl v; rfl
  exact (h2 _ h.self_of_nhds _).trans (congrArg _ h1)

end defs

end

end MathlibExt.KhesinClosed
