import QOU.Transcendental.MathlibExt.HomogeneousForms.ExtendAct

/-!
# Invariant forms on a homogeneous open set, step 9 of 14: `isBoundedBilinearMap_compAlternating`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.isBoundedBilinearMap_compAlternating`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

namespace SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E}

variable {A σ}

theorem isBoundedBilinearMap_compAlternating :
    IsBoundedBilinearMap ℝ (fun q : (F →L[ℝ] F) × (E [⋀^Fin n]→L[ℝ] F) =>
      q.1.compContinuousAlternatingMap q.2) where
  add_left _ _ _ := rfl
  smul_left _ _ _ := rfl
  add_right T _ _ := ContinuousAlternatingMap.ext fun _ => map_add T _ _
  smul_right c T _ := ContinuousAlternatingMap.ext fun _ => map_smul T c _
  bound := ⟨1, one_pos, fun T α => by
    rw [one_mul]
    exact T.norm_compContinuousAlternatingMap_le α⟩

end SmoothAction

end MathlibExt.SmoothForms
