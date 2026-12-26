import QOU.Transcendental.MathlibExt.CocycleForm.TotalDConeProd

/-!
# The form of a cocycle, and its growth, step 2 of 13: `cobd_signedCone`

The overview is in `QOU.Transcendental.MathlibExt.CocycleForm`.

Archimedean step: T3 `SmoothForms.cobd_signedCone`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

/-- The products of the cone operators applied to a form, with the signs of the descent. -/
noncomputable def signedCone (hU : Convex ℝ (U : Set E)) (x : Γ → U) (q : ℕ)
    (η : smoothForms F U q) (k : ℕ) (γ : Fin k → Γ) : TotalForms F U :=
  HomotopyDescent.sign k • coneProd F hU x k γ (homog U q η)

omit [Group Γ] [CompleteSpace F] in
/-- The coboundary of the signed products. -/
theorem cobd_signedCone (hU : Convex ℝ (U : Set E)) (x : Γ → U) (q : ℕ) (η : smoothForms F U q)
    (k : ℕ) (γ : Fin (k + 1) → Γ) : cobd (R := ℝ) k (signedCone hU x q η k) γ =
      HomotopyDescent.sign k •
        cobd (R := ℝ) k (fun δ => coneProd F hU x k δ (homog U q η)) γ :=
  congrFun (map_zsmul (cobd (R := ℝ) k) (HomotopyDescent.sign k)
    fun δ => coneProd F hU x k δ (homog U q η)) γ

end MathlibExt.SmoothForms
