import QOU.Transcendental.MathlibExt.PrimitiveDescent.ProdApplyEqZero

/-!
# An explicit primitive of a form with zero class, step 6 of 7: `eval_prod`

The overview is in `QOU.Transcendental.MathlibExt.PrimitiveDescent`.

Archimedean step: T3 `SmoothForms.eval_prod`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {x : Γ → U}

omit [Group Γ] [CompleteSpace F] in
theorem eval_prod (hU : Convex ℝ (U : Set E)) (k : ℕ) (γ : Fin (k + 1) → Γ) (t : TotalForms F U) :
    eval (x (γ (Fin.last k))) (coneProd F hU x k (Fin.init γ) t 0) =
      simplexIntegral hU k (x ∘ γ) (t k) := by
  induction k generalizing t with
  | zero => rfl
  | succ k ih => exact ih (Fin.tail γ) (totalCone hU (x (γ 0)) t)

end MathlibExt.SmoothForms
