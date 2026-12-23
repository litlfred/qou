import QOU.Transcendental.MathlibExt.CocycleForm.SignedConeMemEquivariantCochains

/-!
# The form of a cocycle, and its growth, step 9 of 13: `pull_totalAvg`

The overview is in `QOU.Transcendental.MathlibExt.CocycleForm`.

Archimedean step: T3 `SmoothForms.Cutoff.pull_totalAvg`
-/

namespace MathlibExt.SmoothForms

open AveragingZigzag HomotopyDescent Set TopologicalSpace Poincare
open scoped ContDiff Topology

variable {X Γ E F : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]
  [NormedAddCommGroup F] [NormedSpace ℝ F] [CompleteSpace F] {U : Opens E}

variable {a : X → E →L[ℝ] E} {ha : ∀ x, MapsTo (a x) U U} {o : E} {H : X → ℝ}

namespace Cutoff

variable {A : SmoothAction Γ U} (c : Cutoff A) (σ : Γ →* (F →L[ℝ] F))

omit [CompleteSpace F] in
/-- An average of forms that are invariant under a map is invariant under it, if the translates of
the cutoff function are. -/
theorem pull_totalAvg {z : E → E} (hz : ContDiffOn ℝ ∞ z U) (hzU : MapsTo z U U)
    (hχ : ∀ g, ∀ y ∈ U, c.χ (A.act g⁻¹ (z y)) = c.χ (A.act g⁻¹ y)) (n : ℕ)
    (w : Γ → TotalForms F U) (hw : ∀ g, pull z hz hzU (w g n) = w g n) :
    pull z hz hzU (c.totalAvg σ w n) = c.totalAvg σ w n := ext fun y hy => by
  have h₁ {y : E} (hy : y ∈ U) : (c.totalAvg σ w n).1 y = ∑ᶠ g, c.χ (A.act g⁻¹ y) • (w g n).1 y :=
    ofFun_apply (c.contDiffOn_average fun g => w g n) hy
  let M : (E [⋀^Fin n]→L[ℝ] F) →ₗ[ℝ] E [⋀^Fin n]→L[ℝ] F :=
    ContinuousAlternatingMap.compContinuousLinearMapₗ (fderiv ℝ z y)
  rw [pull_apply _ _ _ hy, h₁ hy, h₁ (hzU hy)]
  refine (M.toAddMonoidHom.map_finsum
    (c.finite_support_smul (fun g => w g n) (hzU hy))).trans (finsum_congr fun g => ?_)
  refine (map_smul M (c.χ (A.act g⁻¹ (z y))) _).trans ?_
  rw [hχ g y hy]
  refine congrArg (c.χ (A.act g⁻¹ y) • ·) ?_
  have h := pull_apply hz hzU (w g n) hy
  rw [hw g] at h
  exact h.symm

end Cutoff

end MathlibExt.SmoothForms
