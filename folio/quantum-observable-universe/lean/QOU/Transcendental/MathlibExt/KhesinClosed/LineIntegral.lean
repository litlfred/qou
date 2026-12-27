import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.LintJn

/-!
# The integral of a potential along a curve

`lint α c` is the integral of the form `α` along `c`. For a potential `α` of the field it exists for
every piecewise `C¹` curve (`integrable_lint`), adds up over the pieces of a curve (`lint_pieces`)
and over joined curves (`lint_jn`), and changes sign for the reversed curve (`lint_rev`). The
absolute value of `α` is a gauge (`isGauge_form`), so that curves of bounded speed have bounded
integrals.

Archimedean step: T1 abs_lint_le substitution rule
-/

set_option autoImplicit false
open MeasureTheory Filter Topology Set
open scoped Manifold ContDiff ENNReal Matrix
open MathlibExt.KhesinCorrected MathlibExt.GaussLinking MathlibExt.AsymptoticLinking
  QOU.FluidDynamics.KhesinHelicityR3

namespace MathlibExt.KhesinClosed

noncomputable section

variable {H : Type*} [TopologicalSpace H] {I : ModelWithCorners ℝ KhesinCorrected.E3 H}
variable {M : Type*} [TopologicalSpace M] [T2Space M] [ChartedSpace H M] [IsManifold I ∞ M]
  {μ : ThreeForm I M} {ξ : Field I M} {α : OneForm I M}

omit [T2Space M] [IsManifold I ∞ M] in
/-- The integral along a curve of bounded speed. -/
lemma abs_lint_le {c : ℝ → M} {C : ℝ}
    (h : ∀ᵐ t : ℝ, t ∈ Icc (0 : ℝ) 1 → |α (c t) (vel c t)| ≤ C) : |lint α c| ≤ C := by
  have h1 := intervalIntegral.norm_integral_le_of_norm_le_const_ae (a := 0) (b := 1)
    (f := fun t => α (c t) (vel c t)) (C := C) (by
      filter_upwards [h] with t h1 ht
      rw [uIoc_of_le zero_le_one] at ht
      exact h1 (Ioc_subset_Icc_self ht))
  simpa using h1

end

end MathlibExt.KhesinClosed
