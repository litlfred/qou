import QOU.Transcendental.MathlibExt.HyperbolicReflection.CosetArea.HypAreaLe
import QOU.Transcendental.MathlibExt.HyperbolicReflection.Laplacian.IsEigenContinuous
import QOU.Transcendental.MathlibExt.HyperbolicReflection.EvenPart.RR

/-!
# Eigenfunctions with a character, and the reflection group of a triangle

Archimedean step: T3 `IsEvenPart.exists_char`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane CoxeterChamber
open scoped MatrixGroups

variable {B : Type*} {M : CoxeterMatrix B} {n : B → Form} (h : IsWallSystem M n)

/-- `Γ` consists of products of an even number of the reflections, and contains all products of a
reflection with the reflection `b`. -/
structure IsEvenPart (Γ : Subgroup SL(2, ℝ)) (b : B) : Prop where
  exists_mem : ∀ i, ∃ g ∈ Γ, ∀ z, h.r i (h.r b z) = g • z
  exists_gen : ∃ S : Set SL(2, ℝ), Γ = Subgroup.closure S ∧
    ∀ x ∈ S, ∃ i j, ∀ z, x • z = h.r i (h.r j z)

variable {h} {Γ : Subgroup SL(2, ℝ)} {b : B} (hΓ : IsEvenPart h Γ b)
include hΓ

/-- A function that every element of `Γ` multiplies by a number has the same character on `Γ` and
on the conjugate of `Γ` by a reflection, and its values are `1` and `-1`. -/
theorem IsEvenPart.exists_char {f : ℍ → ℝ} (hf : f ≠ 0)
    (hc : ∀ g ∈ Γ, ∃ c : ℝ, ∀ z, f (g • z) = c * f z) :
    (∃ c : B → ℝ, ∀ i, c i ^ 2 = 1 ∧ ∀ z, f (h.r i (h.r b z)) = c i * f z) ∧
    ∀ g ∈ Γ, ∃ c : ℝ, c ^ 2 = 1 ∧ (∀ z, f (g • z) = c * f z) ∧
      (∀ z, f (h.r b (g • h.r b z)) = c * f z) ∧
      ∃ w : M.Group, letI := h.action; ∀ z : ℍ, w • z = g • z := by
  letI := h.action
  obtain ⟨z₀, hz₀⟩ := Function.ne_iff.1 hf
  have h1 : ∀ i, ∃ c : ℝ, c ^ 2 = 1 ∧ ∀ z, f (h.r i (h.r b z)) = c * f z := by
    intro i
    obtain ⟨g, hg, h2⟩ := hΓ.exists_mem i
    obtain ⟨c, h3⟩ := hc g hg
    have h4 : ∀ z, f (h.r i (h.r b z)) = c * f z := fun z => by rw [h2, h3]
    refine ⟨c, ?_, h4⟩
    have h5 : ∀ (k : ℕ) (z : ℍ),
        f ((refl (n i) (h.self i) * refl (n b) (h.self b)) ^ k • z) = c ^ k * f z := by
      intro k
      induction k with
      | zero => intro z; simp
      | succ k ih =>
        intro z
        rw [pow_succ, MulAction.mul_smul, ih, MulAction.mul_smul]
        change c ^ k * f (h.r i (h.r b z)) = _
        rw [h4]; ring
    have h6 := h5 (M i b) z₀
    rw [h.mul_pow_smul] at h6
    have h7 : c ^ M i b = 1 := by
      have : (c ^ M i b - 1) * f z₀ = 0 := by linear_combination -h6
      exact sub_eq_zero.1 ((mul_eq_zero.1 this).resolve_right hz₀)
    have h8 : M i b ≠ 0 := by
      by_cases hib : i = b
      · subst hib; simp
      · have := h.two_le i b hib; omega
    have h9 : |c| = 1 := by
      have : |c| ^ M i b = 1 := by rw [← abs_pow, h7, abs_one]
      exact (pow_eq_one_iff_of_nonneg (abs_nonneg c) h8).1 this
    rw [← sq_abs, h9, one_pow]
  choose c hc1 hc2 using h1
  have hc3 : ∀ i z, f (h.r b (h.r i z)) = c i * f z := by
    intro i z
    have := hc2 i (h.r b (h.r i z))
    rw [h.r_r, h.r_r] at this
    linear_combination (-(c i)) * this + f (h.r b (h.r i z)) * (-(hc1 i))
  refine ⟨⟨c, fun i => ⟨hc1 i, hc2 i⟩⟩, ?_⟩
  obtain ⟨S, rfl, hS⟩ := hΓ.exists_gen
  intro g hg
  induction hg using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨i, j, hij⟩ := hS x hx
    refine ⟨c i * c j, by rw [mul_pow, hc1, hc1, one_mul], ?_, ?_,
      M.toCoxeterSystem.simple i * M.toCoxeterSystem.simple j, ?_⟩
    · intro z
      have := hc2 i (h.r b (h.r j z))
      rw [h.r_r] at this
      rw [hij, this, hc3]; ring
    · intro z
      rw [hij, hc3, hc2]; ring
    · intro z
      rw [MulAction.mul_smul, h.simple_smul, h.simple_smul, hij]
  | one => exact ⟨1, one_pow _, by simp, by simp [h.r_r], 1, by simp⟩
  | mul x y _ _ hx hy =>
    obtain ⟨c₁, k1, k2, k3, w₁, k4⟩ := hx
    obtain ⟨c₂, l1, l2, l3, w₂, l4⟩ := hy
    refine ⟨c₁ * c₂, by rw [mul_pow, k1, l1, one_mul], ?_, ?_, w₁ * w₂, ?_⟩
    · intro z; rw [MulAction.mul_smul, k2, l2]; ring
    · intro z
      have := k3 (h.r b (y • h.r b z))
      rw [h.r_r, l3] at this
      rw [MulAction.mul_smul, this]; ring
    · intro z; rw [MulAction.mul_smul, MulAction.mul_smul, l4, k4]
  | inv x _ hx =>
    obtain ⟨c₁, k1, k2, k3, w₁, k4⟩ := hx
    refine ⟨c₁, k1, ?_, ?_, w₁⁻¹, ?_⟩
    · intro z
      have := k2 (x⁻¹ • z)
      rw [smul_inv_smul] at this
      linear_combination (-c₁) * this - f (x⁻¹ • z) * k1
    · intro z
      have := k3 (h.r b (x⁻¹ • h.r b z))
      rw [h.r_r, smul_inv_smul, h.r_r] at this
      linear_combination (-c₁) * this - f (h.r b (x⁻¹ • h.r b z)) * k1
    · intro z; rw [inv_smul_eq_iff, k4, smul_inv_smul]

end MathlibExt.UpperHalfPlaneWall
