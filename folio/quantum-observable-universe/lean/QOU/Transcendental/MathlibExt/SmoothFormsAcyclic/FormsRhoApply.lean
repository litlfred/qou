import MathlibExt.GroupCohomologyResolution
import MathlibExt.SetAction
import QOU.Transcendental.MathlibExt.SmoothForms

/-!
# Smooth forms with a group action are acyclic, step 1 of 4: `formsρ_apply`

The overview is in `QOU.Transcendental.MathlibExt.SmoothFormsAcyclic`.

Archimedean step: T3 `SmoothForms.SmoothAction.formsρ_apply`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

open CategoryTheory CategoryTheory.Limits

variable {Γ E : Type} [Group Γ] [NormedAddCommGroup E] [NormedSpace ℝ E]

/-- An action of a group on an open set `U` by smooth maps. -/
structure SmoothAction (Γ : Type) [Group Γ] (U : Opens E) extends SetAction Γ (U : Set E) where
  contDiffOn (g : Γ) : ContDiffOn ℝ ∞ (act g) U

variable {U : Opens E} (A : SmoothAction Γ U) {F : Type} [NormedAddCommGroup F]
  [NormedSpace ℝ F] (σ : Γ →* (F →L[ℝ] F))

namespace SmoothAction

/-- The action of `Γ` on smooth forms with values in a representation: `g` sends `η` to
`σ(g) ∘ (g⁻¹)^* η`. -/
noncomputable def formsρ (n : ℕ) : Representation ℝ Γ (smoothForms F U n) where
  toFun g := postcomp (σ g) ∘ₗ pull (A.act g⁻¹) (A.contDiffOn _) (A.mapsTo _)
  map_one' := LinearMap.ext fun η => by
    refine (congrArg (postcomp (σ 1)) (pull_of_eqOn_id (A.contDiffOn 1⁻¹) (A.mapsTo 1⁻¹)
      (fun x hx => by rw [inv_one, A.one_act x hx]) η)).trans ?_
    refine ext fun x hx => ?_
    rw [postcomp_apply _ _ hx, map_one]
    rfl
  map_mul' g h := LinearMap.ext fun η => by
    refine (congrArg (postcomp (σ (g * h))) (pull_pull (A.contDiffOn g⁻¹) (A.mapsTo g⁻¹)
      (A.contDiffOn h⁻¹) (A.mapsTo h⁻¹) (A.contDiffOn (g * h)⁻¹) (A.mapsTo (g * h)⁻¹)
      (fun x hx => by rw [mul_inv_rev, A.mul_act _ _ x hx]) η).symm).trans ?_
    refine Eq.trans ?_ (congrArg (postcomp (σ g))
      (pull_postcomp (A.contDiffOn g⁻¹) (A.mapsTo g⁻¹) (σ h) _).symm)
    refine ext fun x hx => ?_
    rw [postcomp_apply _ _ hx, postcomp_apply _ _ hx, postcomp_apply _ _ hx, map_mul]
    rfl

/-- The representation of `Γ` on smooth forms of degree `n`. -/
noncomputable abbrev formsRep (n : ℕ) : Rep ℝ Γ :=
  Rep.of (A.formsρ σ n)

theorem formsρ_apply {n : ℕ} (g : Γ) (η : smoothForms F U n) {x : E} (hx : x ∈ U) :
    (A.formsρ σ n g η).1 x = (σ g).compContinuousAlternatingMap
      ((η.1 (A.act g⁻¹ x)).compContinuousLinearMap (fderiv ℝ (A.act g⁻¹) x)) := by
  refine (postcomp_apply _ _ hx).trans ?_
  rw [pull_apply _ _ _ hx]

end SmoothAction

end MathlibExt.SmoothForms
