import QOU.Transcendental.MathlibExt.PrimitiveDescent.TotalConeTotalEval

/-!
# An explicit primitive of a form with zero class, step 5 of 7: `prod_apply_eq_zero`

The overview is in `QOU.Transcendental.MathlibExt.PrimitiveDescent`.

Archimedean step: T3 `SmoothForms.prod_apply_eq_zero`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable (F) in
/-- The product of the cone operators with vertices `x(γ₀), …, x(γₖ₋₁)`. -/
noncomputable def coneProd (hU : Convex ℝ (U : Set E)) (x : Γ → U) (k : ℕ) (γ : Fin k → Γ) :
    TotalForms F U →ₗ[ℝ] TotalForms F U :=
  prod (fun g => totalCone hU (x g)) k γ

variable (U) in
/-- The family with one term `ω`, in degree `n`. -/
noncomputable def homog (n : ℕ) : smoothForms F U n →ₗ[ℝ] TotalForms F U :=
  LinearMap.single ℝ (fun n => smoothForms F U n) n

variable {x : Γ → U}

omit [Group Γ] [CompleteSpace F] in
theorem prod_apply_eq_zero (hU : Convex ℝ (U : Set E)) (k : ℕ) (γ : Fin k → Γ) (n : ℕ)
    (t : TotalForms F U) (ht : t (n + k) = 0) :
    coneProd F hU x k γ t n = 0 := by
  induction k generalizing t with
  | zero => exact ht
  | succ k ih =>
    exact ih (Fin.tail γ) _ ((congrArg (coneOp hU (x (γ 0))) ht).trans (map_zero _))

end MathlibExt.SmoothForms
