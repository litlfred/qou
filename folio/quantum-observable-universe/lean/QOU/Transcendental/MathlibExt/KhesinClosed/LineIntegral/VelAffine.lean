import QOU.Transcendental.MathlibExt.KhesinClosed.LineIntegral.IntegrableOnDot

/-!
# The integral of a potential along a curve: `vel_affine`

One step towards `abs_lint_le`; see `LineIntegral.lean`.

Archimedean step: T1 vel_affine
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

/-- The integral of a form along a curve. -/
def lint (α : OneForm I M) (c : ℝ → M) : ℝ := ∫ t in (0 : ℝ)..1, α (c t) (vel c t)

/-- The velocity of a curve that is run through at another speed, also where the curve is not
differentiable. -/
lemma vel_affine {c : ℝ → M} {k d s : ℝ} (hk : k ≠ 0) :
    vel (I := I) (fun s => c (k * s + d)) s = k • vel (I := I) c (k * s + d) := by
  by_cases h : MDifferentiableAt 𝓘(ℝ, ℝ) I c (k * s + d)
  · exact vel_comp_affine h
  · have h1 : ¬ MDifferentiableAt 𝓘(ℝ, ℝ) I (fun s => c (k * s + d)) s := fun h1 => h (by
      have h2 : k⁻¹ * (k * s + d) + -(k⁻¹ * d) = s := by field_simp; ring
      have h3 : MDifferentiableAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ℝ) (fun r : ℝ => k⁻¹ * r + -(k⁻¹ * d)) (k * s + d) :=
        mdifferentiableAt_iff_differentiableAt.2 (by fun_prop)
      have h4 : MDifferentiableAt 𝓘(ℝ, ℝ) I (fun s => c (k * s + d))
          (k⁻¹ * (k * s + d) + -(k⁻¹ * d)) := by rw [h2]; exact h1
      refine (MDifferentiableAt.comp (k * s + d) h4 h3).congr_of_eventuallyEq
        (Eventually.of_forall fun r => ?_)
      change c r = c (k * (k⁻¹ * r + -(k⁻¹ * d)) + d)
      congr 1; field_simp; ring)
    unfold vel
    rw [mfderiv_zero_of_not_mdifferentiableAt h, mfderiv_zero_of_not_mdifferentiableAt h1]
    exact (smul_zero k).symm

end defs

end

end MathlibExt.KhesinClosed
