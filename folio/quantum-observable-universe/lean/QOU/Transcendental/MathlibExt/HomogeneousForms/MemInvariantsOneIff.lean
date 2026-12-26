import QOU.Transcendental.MathlibExt.HomogeneousForms.ExtendMemInvariants

/-!
# Invariant forms on a homogeneous open set, step 12 of 14: `mem_invariants_one_iff`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.mem_invariants_one_iff`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

namespace SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E}

variable {A σ}

/-- **Invariant forms on a homogeneous open set** are the alternating forms at `p` that are fixed
by the stabiliser of `p`. -/
noncomputable def evalEquiv (hp : p ∈ U) (ht : ∀ x ∈ U, ∃ g, A.act g p = x)
    (S : A.LocalSection σ p) (n : ℕ) :
    (A.formsρ σ n).invariants ≃ₗ[ℝ] A.isotropyInvariants σ n p where
  toFun η := ⟨η.1.1 p, A.apply_mem_isotropyInvariants σ hp η.2⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  invFun α := ⟨_, extend_mem_invariants hp ht S α.2⟩
  left_inv η := Subtype.ext (A.eq_of_apply_eq σ hp ht (extend_mem_invariants hp ht S
      (A.apply_mem_isotropyInvariants σ hp η.2)) η.2 (by
    rw [ofFun_apply _ hp]
    have h := extend_act hp (A.apply_mem_isotropyInvariants σ hp η.2) 1
    rwa [A.one_act p hp, A.transport_one σ hp] at h))
  right_inv α := Subtype.ext (by
    refine (ofFun_apply (contDiffOn_extend hp ht S α.2) hp).trans ?_
    have h := extend_act hp α.2 1
    rwa [A.one_act p hp, A.transport_one σ hp] at h)

/-- A symmetry of `U` at the point `p`. -/
structure PointSymmetry (A : SmoothAction G U) (p : E) where
  /-- The symmetry. -/
  s : E → E
  contDiffOn : ContDiffOn ℝ ∞ s U
  mapsTo : MapsTo s U U
  /-- The permutation of the group elements. -/
  τ : G → G
  s_act (g : G) (x : E) : x ∈ U → s (A.act g x) = A.act (τ g) (s x)
  s_p : s p = p
  fderiv_s : fderiv ℝ s p = -ContinuousLinearMap.id ℝ E

theorem mem_invariants_one_iff (η : smoothForms F U n) :
    η ∈ (A.formsρ (1 : G →* (F →L[ℝ] F)) n).invariants ↔
      ∀ g, pull (A.act g) (A.contDiffOn g) (A.mapsTo g) η = η := by
  have h (g : G) : A.formsρ (1 : G →* (F →L[ℝ] F)) n g η =
      pull (A.act g⁻¹) (A.contDiffOn g⁻¹) (A.mapsTo g⁻¹) η := by
    refine ext fun x hx => ?_
    rw [A.formsρ_apply _ _ _ hx, pull_apply _ _ _ hx]
    rfl
  constructor
  · intro hη g
    have h₁ := (h g⁻¹).symm.trans (hη g⁻¹)
    simpa only [inv_inv] using h₁
  · intro hη g
    exact (h g).trans (hη g⁻¹)

end SmoothAction

end MathlibExt.SmoothForms
