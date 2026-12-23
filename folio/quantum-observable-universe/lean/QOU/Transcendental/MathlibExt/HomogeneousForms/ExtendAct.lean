import QOU.Transcendental.MathlibExt.HomogeneousForms.ApplyMemIsotropyInvariants

/-!
# Invariant forms on a homogeneous open set, step 8 of 14: `extend_act`

The overview is in `QOU.Transcendental.MathlibExt.HomogeneousForms`.

Archimedean step: T3 `SmoothForms.SmoothAction.extend_act`
-/

namespace MathlibExt.SmoothForms

open ManifoldForms Set TopologicalSpace
open scoped Topology ContDiff

namespace SmoothAction

variable {Γ G E : Type} [Group Γ] [Group G] [NormedAddCommGroup E] [NormedSpace ℝ E]
  {U : Opens E} (A : SmoothAction G U) {F : Type} [NormedAddCommGroup F] [NormedSpace ℝ F]
  (σ : G →* (F →L[ℝ] F)) {n : ℕ} {p : E}

/-- A smooth local section of `g ↦ g p` near `p`. -/
structure LocalSection (p : E) where
  /-- The section. -/
  s : E → G
  /-- The neighbourhood of `p` on which it is defined. -/
  V : Set E
  isOpen : IsOpen V
  mem : p ∈ V
  subset : V ⊆ U
  act_s (x : E) : x ∈ V → A.act (s x) p = x
  contDiffOn_fderiv : ContDiffOn ℝ ∞ (fun x => fderiv ℝ (A.act (s x)⁻¹) x) V
  contDiffOn_coeff : ContDiffOn ℝ ∞ (fun x => σ (s x)) V

open Classical in
/-- The invariant form with a given value at `p`, as a function.  Only its values on the orbit of
`p` matter. -/
noncomputable def extend (p : E) (α : E [⋀^Fin n]→L[ℝ] F) (x : E) : E [⋀^Fin n]→L[ℝ] F :=
  A.transport σ (Function.invFun (fun g => A.act g p) x) x α

variable {A σ}

theorem extend_act (hp : p ∈ U) {α : E [⋀^Fin n]→L[ℝ] F} (hα : α ∈ A.isotropyInvariants σ n p)
    (g : G) : A.extend σ p α (A.act g p) = A.transport σ g (A.act g p) α := by
  obtain ⟨h, hh, hg⟩ : ∃ h, Function.invFun (fun g => A.act g p) (A.act g p) = h ∧
      A.act h p = A.act g p := ⟨_, rfl, Function.invFun_eq (f := fun g => A.act g p) ⟨g, rfl⟩⟩
  have hk : A.act (g⁻¹ * h) p = p := by
    rw [A.mul_act _ _ p hp, hg, A.act_inv_act g hp]
  have h₁ := A.transport_mul σ g (g⁻¹ * h) (A.mapsTo g hp) α
  rw [mul_inv_cancel_left, A.act_inv_act g hp, hα _ hk] at h₁
  unfold extend
  rw [hh, h₁]

end SmoothAction

end MathlibExt.SmoothForms
