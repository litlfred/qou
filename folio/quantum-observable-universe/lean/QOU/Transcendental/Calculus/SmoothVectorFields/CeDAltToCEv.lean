import QOU.Transcendental.Calculus.SmoothVectorFields.CeDAltToCEvConst

/-!
# `SmoothVectorFields`, step 10 of 14: `ceDAlt_toCEv`

Split from `QOU.Transcendental.Calculus.SmoothVectorFields` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 ceDAlt_toCEv
-/

open scoped ContDiff
noncomputable section
namespace QOU.Transcendental.SmoothVectorFields
open VectorField QOU.LieDerivative
variable {𝕜 : Type*} [RCLike 𝕜] {E : Type*} [NormedAddCommGroup E] [NormedSpace 𝕜 E]
variable {n : ℕ}

/-- **Bridge to Mathlib's exterior derivative, for arbitrary smooth vector fields.** On a
finite-dimensional normed space, the Chevalley–Eilenberg differential of the cochain of a
smooth form `φ` is the cochain of `extDeriv φ`. The bracket terms of the Koszul formula are
the ones that make this hold for non-constant fields. -/
theorem ceDAlt_toCEv [FiniteDimensional 𝕜 E] (φ : E → E [⋀^Fin n]→L[𝕜] 𝕜)
    (hφ : ContDiff 𝕜 ∞ φ) :
    ceDAlt (toCEv φ hφ) = toCEv (extDeriv φ) (contDiff_extDeriv hφ) := by
  refine FunLinear.eq_of_span (funLinear_ceDAlt (funLinear_toCEv φ hφ))
    (funLinear_toCEv _ _) span_const fun v hv => ?_
  -- a constant field is determined by its value at `0`, so no choice is needed here
  have hv' : v = fun i => SVF.const (v i 0) := funext fun i => by
    obtain ⟨c, hc⟩ := hv i
    rw [← hc]; rfl
  rw [hv']
  exact SFun.ext fun y => ceDAlt_toCEv_const φ hφ (fun i => v i 0) y
end QOU.Transcendental.SmoothVectorFields
end
