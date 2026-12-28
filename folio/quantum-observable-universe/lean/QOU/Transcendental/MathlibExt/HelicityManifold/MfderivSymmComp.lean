import QOU.Transcendental.MathlibExt.HelicityManifold.PushFieldApply

/-!
# The helicity of a field on a three-manifold, and its invariance: `mfderiv_symm_comp`

One step towards Khesin's theorem on the invariance of helicity; see `HelicityManifold.lean`.

Archimedean step: T2 `mfderiv_symm_comp`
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

variable [MeasurableSpace M] [BorelSpace M] [MeasurableSpace N] [BorelSpace N]

omit [MeasurableSpace M] [BorelSpace M] [MeasurableSpace N] [BorelSpace N] in
lemma mfderiv_symm_comp (φ : M ≃ₘ^2⟮I, J⟯ N) (x : M) (v : E3) :
    (mfderiv J I φ.symm (φ x) (mfderiv I J φ x v : E3) : E3) = v := by
  have h1 : HasMFDerivAt I J φ x (mfderiv I J φ x) :=
    ((φ.contMDiff x).mdifferentiableAt (by norm_num)).hasMFDerivAt
  have h2 : HasMFDerivAt J I φ.symm (φ x) (mfderiv J I φ.symm (φ x)) :=
    ((φ.symm.contMDiff (φ x)).mdifferentiableAt (by norm_num)).hasMFDerivAt
  have h3 := h2.comp x h1
  have h4 : (φ.symm : N → M) ∘ φ = id := funext φ.symm_apply_apply
  rw [h4] at h3
  have h5 := hasMFDerivAt_unique h3 (hasMFDerivAt_id x)
  exact congrArg (fun T : E3 →L[ℝ] E3 => T v) h5

end

end MathlibExt.HelicityManifold
