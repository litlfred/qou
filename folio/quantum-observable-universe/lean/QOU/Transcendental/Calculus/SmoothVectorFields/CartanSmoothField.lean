import QOU.Transcendental.Calculus.SmoothVectorFields.ToCEvCurryLeft

/-!
# `SmoothVectorFields`, step 14 of 14: `cartan_smoothField`

Split from `QOU.Transcendental.Calculus.SmoothVectorFields` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 cartan_smoothField
-/

open scoped ContDiff
noncomputable section
namespace QOU.Transcendental.SmoothVectorFields
open VectorField QOU.LieDerivative
variable {𝕜 : Type*} [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {n : ℕ}

/-- **Cartan's magic formula for arbitrary smooth vector fields on a finite-dimensional
normed space**, with Mathlib's `extDeriv` and `curryLeft`:
`(L_X φ)(v) = d(ι_X φ)(v) + (dφ)(X, v)`, where `L_X φ` is the algebraic Lie derivative
`X(φ(v)) - Σᵢ φ(…, ⁅X, vᵢ⁆, …)` and `⁅X, vᵢ⁆` is Mathlib's `VectorField.lieBracket`. -/
theorem cartan_smoothField [FiniteDimensional 𝕜 E] (X : SVF 𝕜 E)
    (φ : E → E [⋀^Fin (n + 1)]→L[𝕜] 𝕜) (hφ : ContDiff 𝕜 ∞ φ) (v : Fin (n + 1) → SVF 𝕜 E)
    (y : E) :
    lieDerivAlt X (toCEv φ hφ) v y =
      extDeriv (fun z => (φ z).curryLeft (X z)) y (fun i => v i y) +
        extDeriv φ y (Fin.cons (X y) (fun i => v i y)) := by
  rw [← ceDAlt_toCEv_apply _ (contDiff_curryLeft_field hφ X), ← eval_cons,
    ← ceDAlt_toCEv_apply φ hφ, toCEv_curryLeft, ceDAlt_apply, ceDAlt_apply, lieDerivAlt_apply,
    ← cartan_formula X (toCEv φ hφ) v]
  rfl

end QOU.Transcendental.SmoothVectorFields

end
