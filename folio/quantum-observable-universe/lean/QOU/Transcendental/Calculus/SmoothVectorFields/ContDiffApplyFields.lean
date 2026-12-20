import QOU.Transcendental.Calculus.SmoothVectorFields.ContDiffCurryLeftGen

/-!
# `SmoothVectorFields`, step 5 of 14: `contDiff_apply_fields`

Split from `QOU.Transcendental.Calculus.SmoothVectorFields` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 contDiff_apply_fields
-/

open scoped ContDiff
noncomputable section
namespace QOU.Transcendental.SmoothVectorFields
open VectorField QOU.LieDerivative
variable {𝕜 : Type*} [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {n : ℕ}

/-- A smooth form applied to smooth vector fields is a smooth function. -/
lemma contDiff_apply_fields : ∀ {n : ℕ} {φ : E → E [⋀^Fin n]→L[𝕜] 𝕜},
    ContDiff 𝕜 ∞ φ → ∀ (v : Fin n → SVF 𝕜 E), ContDiff 𝕜 ∞ (fun y => φ y (fun i => v i y))
  | 0, φ, hφ, v => by
    have e : (fun y => φ y (fun i => v i y)) = fun y => φ y Fin.elim0 := by
      funext y; congr 1; funext i; exact i.elim0
    rw [e]; exact (ContinuousAlternatingMap.apply 𝕜 E 𝕜 Fin.elim0).contDiff.comp hφ
  | m + 1, φ, hφ, v => by
    have hψ : ContDiff 𝕜 ∞ (fun y => (φ y).curryLeft (v 0 y)) :=
      contDiff_curryLeft_gen hφ (v 0).contDiff
    have := contDiff_apply_fields hψ (Fin.tail v)
    convert this using 2 with y
    rw [ContinuousAlternatingMap.curryLeft_apply_apply]
    congr 1; funext i; refine Fin.cases ?_ (fun i => ?_) i <;> simp [Fin.tail]
end QOU.Transcendental.SmoothVectorFields
end
