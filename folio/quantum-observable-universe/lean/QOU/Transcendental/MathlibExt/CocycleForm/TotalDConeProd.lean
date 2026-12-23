import MathlibExt.AveragingCocycle
import QOU.Transcendental.MathlibExt.PrimitiveGrowth
import QOU.Transcendental.MathlibExt.AveragedDescent.FillTotalAvgSmul

/-!
# The form of a cocycle, and its growth, step 1 of 13: `totalD_coneProd`

The overview is in `QOU.Transcendental.MathlibExt.CocycleForm`.

Archimedean step: T3 `SmoothForms.totalD_coneProd`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

omit [Group Γ] in
/-- The formula of Stokes type for the products of cone operators applied to a closed family. -/
theorem totalD_coneProd (hU : Convex ℝ (U : Set E)) (x : Γ → U) (k : ℕ) (γ : Fin (k + 1) → Γ)
    (t : TotalForms F U) (ht : totalD t = 0) : totalD (coneProd F hU x (k + 1) γ t) =
      (-1 : ℤ) ^ k • cobd (R := ℝ) k (fun δ => coneProd F hU x k δ t) γ -
        totalEval (x (γ (Fin.last k))) (coneProd F hU x k (Fin.init γ) t) := by
  have h := D_prod_succ (R := ℝ) (T := TotalForms F U) (Γ := Γ) (D := totalD)
    (P := fun g => totalCone hU (x g)) (ε := fun g => totalEval (x g))
    (fun γ t => totalD_totalCone hU (x γ) t) (fun γ δ t => totalCone_totalEval hU _ _ t) k γ t
  rw [ht, map_zero (HomotopyDescent.prod _ (k + 1) γ), sub_zero] at h
  exact h

end MathlibExt.SmoothForms
