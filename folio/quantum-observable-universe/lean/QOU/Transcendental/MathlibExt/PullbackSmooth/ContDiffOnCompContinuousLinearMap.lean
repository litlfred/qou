import QOU.Transcendental.MathlibExt.PullbackSmooth.AlternatizationLApply

/-!
# The pullback of a smooth form is smooth, step 2 of 3: `contDiffOn_compContinuousLinearMap`

The overview is in `QOU.Transcendental.MathlibExt.PullbackSmooth`.

Archimedean step: T3 `ManifoldForms.contDiffOn_compContinuousLinearMap`
-/

namespace ManifoldForms

open ContinuousAlternatingMap Set
open scoped ContDiff

variable {𝕜 E E' F X : Type*} [NontriviallyNormedField 𝕜]
  [NormedAddCommGroup E] [NormedSpace 𝕜 E]
  [NormedAddCommGroup E'] [NormedSpace 𝕜 E']
  [NormedAddCommGroup F] [NormedSpace 𝕜 F]
  [NormedAddCommGroup X] [NormedSpace 𝕜 X] {n : ℕ}

variable [CharZero 𝕜]

/-- The composite of a continuous alternating map and a continuous linear map depends smoothly
on both. -/
theorem contDiffOn_compContinuousLinearMap {m : WithTop ℕ∞} {S : Set X}
    {f : X → E' [⋀^Fin n]→L[𝕜] F} {L : X → E →L[𝕜] E'} (hf : ContDiffOn 𝕜 m f S)
    (hL : ContDiffOn 𝕜 m L S) :
    ContDiffOn 𝕜 m (fun x => (f x).compContinuousLinearMap (L x)) S := by
  have h₁ : ContDiffOn 𝕜 m (fun x => (f x).toContinuousMultilinearMap) S :=
    ContDiff.comp_contDiffOn (g := (toContinuousMultilinearMapLI : (E' [⋀^Fin n]→L[𝕜] F) →ₗᵢ[𝕜] _))
      (LinearIsometry.contDiff _) hf
  have h₂ : ContDiffOn 𝕜 m (fun x =>
      ContinuousMultilinearMap.compContinuousLinearMapContinuousMultilinear 𝕜
        (fun _ : Fin n => E) (fun _ => E') F fun _ => L x) S :=
    (ContinuousMultilinearMap.contDiff _).comp_contDiffOn (contDiffOn_pi.2 fun _ => hL)
  have h₃ := ((alternatizationL 𝕜 E F n).contDiff.comp_contDiffOn (h₂.clm_apply h₁)).const_smul
    ((n.factorial : 𝕜)⁻¹)
  refine h₃.congr fun x _ => ?_
  have h := alternatizationL_apply ((f x).compContinuousLinearMap (L x))
  exact (inv_smul_eq_iff₀ (Nat.cast_ne_zero.2 n.factorial_ne_zero)).2 h |>.symm

end ManifoldForms
