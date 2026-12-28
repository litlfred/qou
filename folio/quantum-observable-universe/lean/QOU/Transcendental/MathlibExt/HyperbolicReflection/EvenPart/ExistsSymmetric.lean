import QOU.Transcendental.MathlibExt.HyperbolicReflection.CosetArea.HypAreaLe
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Laplacian.IsEigenContinuous
import QOU.Transcendental.MathlibExt.HyperbolicReflection.EvenPart.ExistsChar

/-!
# Eigenfunctions with a character, and the reflection group of a triangle

Archimedean step: T3 `IsEvenPart.exists_symmetric`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane CoxeterChamber
open scoped MatrixGroups

variable {B : Type*} {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)

variable {h} {Γ : Subgroup SL(2, ℝ)} {b : B} (hΓ : IsEvenPart h Γ b)
include hΓ

/-- An eigenfunction with a character on `Γ` can be replaced by one that every reflection
multiplies by `1` or `-1`. -/
theorem IsEvenPart.exists_symmetric {f : ℍ → ℝ} {l : ℝ} (hf : f ≠ 0) (hl : IsEigen l f)
    (hc : ∀ g ∈ Γ, ∃ c : ℝ, ∀ z, f (g • z) = c * f z) {Λ : Subgroup SL(2, ℝ)} (hΛ : Λ ≤ Γ)
    (hinv : ∀ g ∈ Λ, ∀ z, f (g • z) = f z) :
    ∃ F : ℍ → ℝ, F ≠ 0 ∧ IsEigen l F ∧ (∀ g ∈ Λ, ∀ z, F (g • z) = F z) ∧
      ∀ w : M.Group, letI := h.action; ∀ z : ℍ, F (w • z) ≠ 0 ↔ F z ≠ 0 := by
  letI := h.action
  obtain ⟨⟨c, hc1⟩, hc2⟩ := hΓ.exists_char hf hc
  have hf' : IsEigen l fun z => f (h.r b z) := hl.comp_smul _ (refl_abs _ _)
  have h1 : ∃ e : ℝ, e ^ 2 = 1 ∧ (fun z => f z + e * f (h.r b z)) ≠ 0 := by
    by_contra! h2
    apply hf
    ext1 z
    have h3 := congrFun (h2 1 (by norm_num)) z
    have h4 := congrFun (h2 (-1) (by norm_num)) z
    simp only [Pi.zero_apply] at h3 h4 ⊢
    linarith
  obtain ⟨e, he, hne⟩ := h1
  refine ⟨_, hne, hl.add_smul hf' e, ?_, ?_⟩
  · intro g hg z
    obtain ⟨c', k1, k2, k3, -⟩ := hc2 g (hΛ hg)
    obtain ⟨z₀, hz₀⟩ := Function.ne_iff.1 hf
    have k4 : c' = 1 := by
      have := k2 z₀
      rw [hinv g hg] at this
      have : (c' - 1) * f z₀ = 0 := by linear_combination -this
      exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right hz₀)
    have k5 := k3 (h.r b z)
    rw [h.r_r, k4, one_mul] at k5
    rw [hinv g hg, k5]
  · have h2 : ∀ i, ∃ d : ℝ, d ^ 2 = 1 ∧ ∀ z, f (h.r i z) + e * f (h.r b (h.r i z)) =
        d * (f z + e * f (h.r b z)) := by
      intro i
      refine ⟨e * c i, by rw [mul_pow, he, (hc1 i).1, one_mul], fun z => ?_⟩
      have k1 := (hc1 i).2 (h.r b z)
      rw [h.r_r] at k1
      have k2 := (hc1 i).2 (h.r b (h.r i z))
      rw [h.r_r, h.r_r] at k2
      have k3 : f (h.r b (h.r i z)) = c i * f z := by
        linear_combination (-(c i)) * k2 - f (h.r b (h.r i z)) * (hc1 i).1
      rw [k1, k3]
      linear_combination (-(c i * f (h.r b z))) * he
    intro w
    refine M.toCoxeterSystem.simple_induction (p := fun w => ∀ z : ℍ,
      f (w • z) + e * f (h.r b (w • z)) ≠ 0 ↔ f z + e * f (h.r b z) ≠ 0) w ?_ ?_ ?_
    · intro i z
      obtain ⟨d, k1, k2⟩ := h2 i
      rw [h.simple_smul]
      have k3 : d ≠ 0 := by rintro rfl; norm_num at k1
      rw [show f (refl (n i) (h.self i) • z) + e * f (h.r b (refl (n i) (h.self i) • z)) =
        d * (f z + e * f (h.r b z)) from k2 z]
      rw [mul_ne_zero_iff]
      exact and_iff_right k3
    · intro z; rw [one_smul]
    · intro u v hu hv z
      rw [MulAction.mul_smul, hu, hv]

end MathlibExt.UpperHalfPlaneWall
