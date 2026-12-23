import QOU.Transcendental.MathlibExt.InvariantPrimitive.TotalRhoTotalD

/-!
# The invariant primitive of an invariant form with zero class, step 3 of 7: `formsρ_coneOp`

The overview is in `QOU.Transcendental.MathlibExt.InvariantPrimitive`.

Archimedean step: T3 `SmoothForms.SmoothAction.formsρ_coneOp`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare MeasureTheory
open scoped ContDiff

variable {Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E] [NormedAddCommGroup F]
  [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

namespace SmoothAction

variable (A : SmoothAction Γ U) (σ : Γ →* (F →L[ℝ] F))

/-- For an action by linear maps, the cone operator with vertex `p` is moved to the cone operator
with vertex `g p`. -/
theorem formsρ_coneOp {n : ℕ} (hU : Convex ℝ (U : Set E)) (L : Γ → E →L[ℝ] E)
    (hL : ∀ g, A.act g = L g) (g : Γ) (p p' : U) (hp : (p' : E) = A.act g p)
    (η : smoothForms F U (n + 1)) :
    A.formsρ σ n g (coneOp hU p η) = coneOp hU p' (A.formsρ σ (n + 1) g η) := by
  have h₁ : MapsTo (L g⁻¹) U U := hL g⁻¹ ▸ A.mapsTo g⁻¹
  have h₂ {m : ℕ} (ζ : smoothForms F U m) : pull (A.act g⁻¹) (A.contDiffOn _) (A.mapsTo _) ζ =
      pull (L g⁻¹) (L g⁻¹).contDiff.contDiffOn h₁ ζ := by
    refine ext fun x hx => ?_
    rw [pull_apply _ _ _ hx, pull_apply _ _ _ hx, hL]
  have h₃ : p = ⟨L g⁻¹ p', h₁ p'.2⟩ := Subtype.ext (by
    change (p : E) = L g⁻¹ p'
    rw [← hL, hp, A.act_inv_act g p.2])
  change postcomp (σ g) (pull (A.act g⁻¹) (A.contDiffOn _) (A.mapsTo _) (coneOp hU p η)) =
    coneOp hU p' (postcomp (σ g) (pull (A.act g⁻¹) (A.contDiffOn _) (A.mapsTo _) η))
  rw [h₂, h₂, h₃, pull_coneOp hU hU (L g⁻¹) h₁ p' η, postcomp_coneOp]

end SmoothAction

end MathlibExt.SmoothForms
