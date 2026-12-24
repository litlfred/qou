import QOU.Transcendental.MathlibExt.CocycleForm.TotalDSignedCone

/-!
# The form of a cocycle, and its growth, step 6 of 13: `cobd_signedCone_self`

The overview is in `QOU.Transcendental.MathlibExt.CocycleForm`.

Archimedean step: T3 `SmoothForms.cobd_signedCone_self`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

omit [Group Γ] in
/-- The coboundary of the last signed product is constant. -/
theorem cobd_signedCone_self (hU : Convex ℝ (U : Set E)) (x : Γ → U) (q : ℕ)
    {η : smoothForms F U q} (hη : d η = 0) (γ : Fin (q + 1) → Γ) :
    cobd (R := ℝ) q (signedCone hU x q η q) γ = constTotal U (HomotopyDescent.sign (q + 1) •
      eval (x (γ (Fin.last q))) (coneProd F hU x q (Fin.init γ) (homog U q η) 0)) := by
  have h := totalD_coneProd hU x q γ _ (totalD_homog_eq_zero hη)
  rw [show coneProd F hU x (q + 1) γ (homog U q η) = 0 from
    funext fun n => prod_apply_eq_zero hU _ γ n _ (homog_of_ne η (by omega)), map_zero, eq_comm,
    sub_eq_zero] at h
  rw [cobd_signedCone, map_zsmul]
  refine Eq.trans ?_ (congrArg (HomotopyDescent.sign (q + 1) • ·) h)
  change _ = ((-1 : ℤ) ^ q * HomotopyDescent.sign q) • (-1 : ℤ) ^ q • _
  rw [smul_smul, mul_right_comm, ← mul_pow, neg_one_mul, neg_neg, one_pow, one_mul]

end MathlibExt.SmoothForms
