import MathlibExt.AlternatingInsertion
import Mathlib.Analysis.Calculus.DifferentialForm.Basic
import Mathlib.Analysis.Calculus.FDeriv.Analytic
import Mathlib.Analysis.Calculus.FDeriv.CompCLM

/-!
# The exterior derivative in terms of the translates of a form, step 1 of 2: `hasFDerivAt_pullback_apply`

The overview is in `QOU.Transcendental.MathlibExt.InvariantDerivative`.

Archimedean step: T3 `InvariantDerivative.hasFDerivAt_pullback_apply`
-/

namespace MathlibExt.InvariantDerivative

open Function

variable {E F B : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [NormedAddCommGroup B] [NormedSpace ℝ B] {n : ℕ}

/-- The derivative of the value at a point of the pullbacks of a form. -/
theorem hasFDerivAt_pullback_apply {η : E → E [⋀^Fin n]→L[ℝ] F} {p : E} {L : B → E →L[ℝ] E}
    {L' : E →ₗ[ℝ] B →L[ℝ] E} {b₀ : B} (hη : DifferentiableAt ℝ η p)
    (hL : ∀ x, HasFDerivAt (fun b => L b x) (L' x) b₀)
    (hL₀ : L b₀ = 1) (w : Fin n → E) :
    ∃ D : B →L[ℝ] F, HasFDerivAt (fun b => η (L b p) fun j => L b (w j)) D b₀ ∧
      ∀ β, D β = fderiv ℝ η p (L' p β) w + ∑ j, η p (update w j (L' (w j) β)) := by
  have h₀ (x : E) : L b₀ x = x := by rw [hL₀]; rfl
  have h₂ : HasFDerivAt (fun b => (η (L b p)).toContinuousMultilinearMap)
      ((ContinuousAlternatingMap.toContinuousMultilinearMapCLM ℝ).comp
        ((fderiv ℝ η p).comp (L' p))) b₀ := by
    refine (ContinuousAlternatingMap.toContinuousMultilinearMapCLM ℝ : E [⋀^Fin n]→L[ℝ] F →L[ℝ]
      ContinuousMultilinearMap ℝ (fun _ : Fin n => E) F).hasFDerivAt.comp b₀ ?_
    refine HasFDerivAt.comp b₀ ?_ (hL p)
    rw [h₀]
    exact hη.hasFDerivAt
  refine ⟨_, h₂.continuousMultilinearMap_apply fun j => hL (w j), fun β => ?_⟩
  simp only [h₀, ContinuousLinearMap.add_apply, ContinuousLinearMap.sum_apply]
  rfl

end MathlibExt.InvariantDerivative
