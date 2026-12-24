import QOU.Transcendental.Calculus.SmoothVectorFields.ContDiffCurryLeftField

/-!
# `SmoothVectorFields`, step 13 of 14: `toCEv_curryLeft`

Split from `QOU.Transcendental.Calculus.SmoothVectorFields` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 toCEv_curryLeft
-/

open scoped ContDiff
noncomputable section
namespace QOU.Transcendental.SmoothVectorFields
open VectorField QOU.LieDerivative
variable {𝕜 : Type*} [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {n : ℕ}

lemma toCEv_curryLeft (φ : E → E [⋀^Fin (n + 1)]→L[𝕜] 𝕜) (hφ : ContDiff 𝕜 ∞ φ)
    (X : SVF 𝕜 E) :
    toCEv (fun z => (φ z).curryLeft (X z)) (contDiff_curryLeft_field hφ X) =
      (toCEv φ hφ).curryLeft X := by
  ext v y
  change (φ y).curryLeft (X y) (fun i => v i y) = φ y _
  rw [ContinuousAlternatingMap.curryLeft_apply_apply]
  congr 1; funext i; refine Fin.cases ?_ (fun i => ?_) i <;> simp
end QOU.Transcendental.SmoothVectorFields
end
