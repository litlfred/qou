import QOU.Transcendental.MathlibExt.HyperbolicReflection.WallSystem.IsReflectionAction
import Mathlib.Analysis.SpecialFunctions.Complex.Log

/-!
# A rotation is the product of two reflections

Archimedean step: T3 `factor_eq`
-/

set_option autoImplicit false

namespace MathlibExt.UpperHalfPlaneWall

open UpperHalfPlane Matrix
open scoped MatrixGroups

/-- The product of the reflections in two geodesics that meet at `A` at the angle `φ` has an
automorphy factor at `A` that is a root of `X² + 2 cos φ X + 1`. -/
theorem factor_eq {n₁ n₂ : Form} (h1 : n₁.pair n₁ = 1) (h2 : n₂.pair n₂ = 1) {φ : ℝ}
    (h12 : n₁.pair n₂ = -Real.cos φ) {A : ℍ} (hA1 : wall n₁ A = 0) (hA2 : wall n₂ A = 0) :
    ∃ a b c d : ℝ, (∀ z : ℍ, ((refl n₁ h1 • refl n₂ h2 • z : ℍ) : ℂ) = (a * z + b) / (c * z + d)) ∧
      (∀ z : ℍ, ((refl n₂ h2 • refl n₁ h1 • z : ℍ) : ℂ) = (d * z - b) / (-c * z + a)) ∧
      a * d - b * c = 1 ∧ (a * A + b : ℂ) = A * (c * A + d) ∧
      ((c * A + d : ℂ) = -Complex.exp (φ * Complex.I) ∨
        (c * A + d : ℂ) = -Complex.exp (-(φ * Complex.I))) := by
  obtain ⟨a1, a2, a3, a4⟩ := refl_entries n₁ h1
  obtain ⟨b1, b2, b3, b4⟩ := refl_entries n₂ h2
  have k1 := h1
  have k2 := h2
  have k12 := h12
  simp only [Form.pair] at k1 k2 k12
  have entries : ∀ (m m' : Form) (hm : m.pair m = 1) (hm' : m'.pair m' = 1),
      (refl m hm * refl m' hm') 0 0 = m.v * m'.v - m.w * m'.u ∧
      (refl m hm * refl m' hm') 0 1 = m.w * m'.v - m.v * m'.w ∧
      (refl m hm * refl m' hm') 1 0 = m.u * m'.v - m.v * m'.u ∧
      (refl m hm * refl m' hm') 1 1 = m.v * m'.v - m.u * m'.w := by
    intro m m' hm hm'
    obtain ⟨a1, a2, a3, a4⟩ := refl_entries m hm
    obtain ⟨b1, b2, b3, b4⟩ := refl_entries m' hm'
    simp only [Units.val_mul, Matrix.mul_apply, Fin.sum_univ_two, a1, a2, a3, a4, b1, b2, b3, b4]
    refine ⟨?_, ?_, ?_, ?_⟩ <;> ring
  have hpos : ∀ (m m' : Form) (hm : m.pair m = 1) (hm' : m'.pair m' = 1),
      0 < (refl m hm * refl m' hm').det.val := by
    intro m m' hm hm'
    have : ∀ (m : Form) (hm : m.pair m = 1), (refl m hm).det.val = -1 := by
      intro m hm
      rw [GeneralLinearGroup.val_det_apply, det_fin_two, refl_det]
    rw [map_mul, Units.val_mul, this, this]; norm_num
  have act : ∀ (m m' : Form) (hm : m.pair m = 1) (hm' : m'.pair m' = 1) (z : ℍ),
      ((refl m hm • refl m' hm' • z : ℍ) : ℂ) =
        (((m.v * m'.v - m.w * m'.u : ℝ) : ℂ) * z + ((m.w * m'.v - m.v * m'.w : ℝ) : ℂ)) /
        (((m.u * m'.v - m.v * m'.u : ℝ) : ℂ) * z + ((m.v * m'.v - m.u * m'.w : ℝ) : ℂ)) := by
    intro m m' hm hm' z
    obtain ⟨e1, e2, e3, e4⟩ := entries m m' hm hm'
    rw [← MulAction.mul_smul, coe_smul_of_det_pos (hpos m m' hm hm'), num, denom, e1, e2, e3, e4]
  refine ⟨_, _, _, _, act n₁ n₂ h1 h2, ?_, ?_, ?_, ?_⟩
  · intro z
    rw [act n₂ n₁ h2 h1]
    push_cast
    congr 1 <;> ring
  · linear_combination (n₂.v * n₂.v - n₂.u * n₂.w) * k1 + k2
  · -- `A` is fixed
    have hfix : refl n₁ h1 • refl n₂ h2 • A = A := by
      rw [refl_smul_eq n₂ h2 A hA2, refl_smul_eq n₁ h1 A hA1]
    have h3 := act n₁ n₂ h1 h2 A
    rw [hfix] at h3
    have h4 : (((n₁.u * n₂.v - n₁.v * n₂.u : ℝ) : ℂ) * A + ((n₁.v * n₂.v - n₁.u * n₂.w : ℝ) : ℂ)) ≠
        0 := by
      obtain ⟨e1, e2, e3, e4⟩ := entries n₁ n₂ h1 h2
      have := denom_ne_zero (refl n₁ h1 * refl n₂ h2) A
      rwa [denom, e3, e4] at this
    rw [eq_div_iff h4] at h3
    exact h3.symm
  · have hfix : refl n₁ h1 • refl n₂ h2 • A = A := by
      rw [refl_smul_eq n₂ h2 A hA2, refl_smul_eq n₁ h1 A hA1]
    have h3 := act n₁ n₂ h1 h2 A
    rw [hfix] at h3
    have h4 : (((n₁.u * n₂.v - n₁.v * n₂.u : ℝ) : ℂ) * A + ((n₁.v * n₂.v - n₁.u * n₂.w : ℝ) : ℂ)) ≠
        0 := by
      obtain ⟨e1, e2, e3, e4⟩ := entries n₁ n₂ h1 h2
      have := denom_ne_zero (refl n₁ h1 * refl n₂ h2) A
      rwa [denom, e3, e4] at this
    rw [eq_div_iff h4] at h3
    push_cast at h3 ⊢
    set j : ℂ := ((n₁.u : ℂ) * n₂.v - n₁.v * n₂.u) * A + (n₁.v * n₂.v - n₁.u * n₂.w) with hj
    have e1 : Complex.exp (φ * Complex.I) + Complex.exp (-(φ * Complex.I)) = 2 * Real.cos φ := by
      rw [Complex.ofReal_cos, Complex.two_cos, neg_mul]
    have e2 : Complex.exp (φ * Complex.I) * Complex.exp (-(φ * Complex.I)) = 1 := by
      rw [← Complex.exp_add]; simp
    have k1' : (n₁.v * n₁.v - (n₁.u * n₁.w + n₁.u * n₁.w) / 2 : ℂ) = 1 := by exact_mod_cast k1
    have k2' : (n₂.v * n₂.v - (n₂.u * n₂.w + n₂.u * n₂.w) / 2 : ℂ) = 1 := by exact_mod_cast k2
    have k12' : (n₁.v * n₂.v - (n₁.u * n₂.w + n₂.u * n₁.w) / 2 : ℂ) = -(Real.cos φ : ℂ) := by
      exact_mod_cast k12
    have h5 : j ^ 2 + 2 * Real.cos φ * j + 1 = 0 := by
      linear_combination ((n₁.u : ℂ) * n₂.v - n₁.v * n₂.u) * h3 + 2 * j * k12' -
        (n₂.v * n₂.v - n₂.u * n₂.w : ℂ) * k1' - k2'
    have h6 : (j + Complex.exp (φ * Complex.I)) * (j + Complex.exp (-(φ * Complex.I))) = 0 := by
      linear_combination h5 + j * e1 + e2
    rcases mul_eq_zero.1 h6 with h | h
    · exact Or.inl (eq_neg_of_add_eq_zero_left h)
    · exact Or.inr (eq_neg_of_add_eq_zero_left h)

end MathlibExt.UpperHalfPlaneWall
