import QOU.Transcendental.MathlibExt.CocycleForm.TotalDHomogEqZero

/-!
# The form of a cocycle, and its growth, step 5 of 13: `totalD_signedCone`

The overview is in `QOU.Transcendental.MathlibExt.CocycleForm`.

Archimedean step: T3 `SmoothForms.totalD_signedCone`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

omit [Group Γ] in
/-- The derivative of a signed product is the coboundary of the one before it. -/
theorem totalD_signedCone (hU : Convex ℝ (U : Set E)) (x : Γ → U) (q : ℕ) {η : smoothForms F U q}
    (hη : d η = 0) (k : ℕ) (hk : k < q) (γ : Fin (k + 1) → Γ) :
    totalD (signedCone hU x q η (k + 1) γ) = cobd (R := ℝ) k (signedCone hU x q η k) γ := by
  refine (map_zsmul totalD _ _).trans ?_
  rw [totalD_coneProd hU x k γ _ (totalD_homog_eq_zero hη), cobd_signedCone,
    show totalEval (x (γ (Fin.last k))) (coneProd F hU x k (Fin.init γ) (homog U q η)) = 0 from
    (congrArg (fun y => constTotal U (eval _ y))
      (prod_apply_eq_zero hU k _ 0 _ (homog_of_ne η (by omega)))).trans
          (by rw [map_zero, map_zero]),
    sub_zero, HomotopyDescent.sign, smul_smul, mul_right_comm, ← mul_pow, neg_one_mul, neg_neg,
    one_pow, one_mul]

end MathlibExt.SmoothForms
