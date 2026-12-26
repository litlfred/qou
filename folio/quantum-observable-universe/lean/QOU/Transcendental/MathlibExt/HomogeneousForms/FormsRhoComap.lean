import QOU.Transcendental.MathlibExt.InvariantFormsComparison

/-!
# Invariant forms on a homogeneous open set, step 1 of 14: `formsρ_comap`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.formsρ_comap`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

namespace SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E}

/-- Restriction of an action along a group homomorphism. -/
def comap (f : Γ →* G) : SmoothAction Γ U where
  act g := A.act (f g)
  mapsTo g := A.mapsTo (f g)
  one_act x hx := by rw [map_one, A.one_act x hx]
  mul_act g h x hx := by rw [map_mul, A.mul_act _ _ x hx]
  contDiffOn g := A.contDiffOn (f g)

theorem formsρ_comap (f : Γ →* G) (g : Γ) (η : smoothForms F U n) :
    (A.comap f).formsρ (σ.comp f) n g η = A.formsρ σ n (f g) η := by
  refine ext fun x hx => ?_
  rw [formsρ_apply _ _ _ _ hx, formsρ_apply _ _ _ _ hx]
  simp only [comap, map_inv]
  rfl

end SmoothAction

end MathlibExt.SmoothForms
