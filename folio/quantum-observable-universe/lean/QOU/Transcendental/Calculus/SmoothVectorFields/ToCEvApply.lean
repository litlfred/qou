import QOU.Transcendental.Calculus.SmoothVectorFields.ContDiffApplyFields

/-!
# `SmoothVectorFields`, step 6 of 14: `toCEv_apply`

Split from `QOU.Transcendental.Calculus.SmoothVectorFields` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 toCEv_apply
-/

open scoped ContDiff
noncomputable section
namespace QOU.Transcendental.SmoothVectorFields
open VectorField QOU.LieDerivative
variable {𝕜 : Type*} [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {n : ℕ}

/-- A smooth scalar form `φ : E → E [⋀^Fin n]→L[𝕜] 𝕜` as a cochain on smooth vector fields:
`v ↦ (y ↦ φ y (v₀ y, …, vₙ₋₁ y))`. -/
def toCEv (φ : E → E [⋀^Fin n]→L[𝕜] 𝕜) (hφ : ContDiff 𝕜 ∞ φ) :
    SVF 𝕜 E [⋀^Fin n]→ₗ[𝕜] SFun 𝕜 E where
  toFun v := (⟨fun y => φ y (fun i => v i y), contDiff_apply_fields hφ v⟩ : smoothAlg 𝕜 E)
  map_update_add' v i X Y := SFun.ext fun y => by
    change φ y _ = φ y _ + φ y _
    rw [eval_update, eval_update, eval_update, SVF.add_apply, (φ y).map_update_add]
  map_update_smul' v i c X := SFun.ext fun y => by
    change φ y _ = c • φ y _
    rw [eval_update, eval_update, SVF.const_smul_apply, (φ y).map_update_smul]
  map_eq_zero_of_eq' v i j h hij := SFun.ext fun y =>
    (φ y).map_eq_zero_of_eq (fun k => v k y) (congrArg (fun X : SVF 𝕜 E => X y) h) hij

@[simp] lemma toCEv_apply (φ : E → E [⋀^Fin n]→L[𝕜] 𝕜) (hφ : ContDiff 𝕜 ∞ φ)
    (v : Fin n → SVF 𝕜 E) (y : E) : toCEv φ hφ v y = φ y (fun i => v i y) := rfl
end QOU.Transcendental.SmoothVectorFields
end
