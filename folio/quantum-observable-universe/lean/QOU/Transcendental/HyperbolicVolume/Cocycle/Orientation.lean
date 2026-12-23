import QOU.Transcendental.HyperbolicVolume.Generators
import QOU.Transcendental.HyperbolicVolume.Cocycle.Plucker

set_option autoImplicit false

/-!
# Isometries preserve orientation

The action `X ↦ g X g*` of `g ∈ SL₂(ℂ)` on Hermitian matrices is a linear map of `ℝ⁴`, with
matrix `lorM g`. It multiplies every `4 × 4` determinant by `det (lorM g)`, which is positive:
every generator of `SL₂(ℂ)` is the square of an element of `SL₂(ℂ)`, and `lorM` is multiplicative.
No determinant is computed.
-/

open Matrix Complex

namespace QOU.HyperbolicVolume

local notation "SL2" => Matrix.SpecialLinearGroup (Fin 2) ℂ

/-- The standard basis of `ℝ × ℂ × ℝ` in the coordinates `rowV`. -/
def eV : Fin 4 → ℝ × ℂ × ℝ := ![(1, 0, 0), (0, 1, 0), (0, I, 0), (0, 0, 1)]

theorem rowV_eV (s r : Fin 4) : rowV (eV s) r = if r = s then 1 else 0 := by
  fin_cases s <;> fin_cases r <;> simp [eV, rowV, Matrix.vecHead, Matrix.vecTail]

theorem eq_sum_eV (X : ℝ × ℂ × ℝ) : X = ∑ s, rowV X s • eV s := by
  refine rowV_inj fun r => ?_
  rw [rowV_fsum]
  simp [rowV_eV]

/-- The matrix of `X ↦ g X g*` in the coordinates `rowV`. -/
noncomputable def lorM (g : Matrix (Fin 2) (Fin 2) ℂ) : Matrix (Fin 4) (Fin 4) ℝ :=
  Matrix.of fun r s => rowV (hermAct g (eV s)) r

theorem hermAct_fsum' (g : Matrix (Fin 2) (Fin 2) ℂ) {ι : Type*} (s : Finset ι) (c : ι → ℝ)
    (X : ι → ℝ × ℂ × ℝ) : hermAct g (∑ i ∈ s, c i • X i) = ∑ i ∈ s, c i • hermAct g (X i) := by
  classical
  induction s using Finset.induction_on with
  | empty =>
    simp only [Finset.sum_empty]
    have h := hermAct_smul g 0 (0 : ℝ × ℂ × ℝ)
    simp only [zero_smul] at h
    exact h
  | insert a s ha ih =>
    rw [Finset.sum_insert ha, Finset.sum_insert ha, hermAct_add, hermAct_smul, ih]

theorem rowV_hermAct (g : Matrix (Fin 2) (Fin 2) ℂ) (X : ℝ × ℂ × ℝ) (r : Fin 4) :
    rowV (hermAct g X) r = ∑ s, lorM g r s * rowV X s := by
  conv_lhs => rw [eq_sum_eV X, hermAct_fsum', rowV_fsum]
  simp only [lorM, Matrix.of_apply, mul_comm]

theorem lorM_mul (g h : Matrix (Fin 2) (Fin 2) ℂ) : lorM (g * h) = lorM g * lorM h := by
  ext r s
  rw [Matrix.mul_apply]
  show rowV (hermAct (g * h) (eV s)) r = _
  rw [hermAct_mul, rowV_hermAct]
  rfl

theorem lorM_one : lorM 1 = 1 := by
  ext r s
  simp only [lorM, Matrix.of_apply, hermAct_one, rowV_eV, Matrix.one_apply]

/-- `X ↦ g X g*` multiplies every determinant by `det (lorM g)`. -/
theorem det4_hermAct (g : Matrix (Fin 2) (Fin 2) ℂ) (X : Fin 4 → ℝ × ℂ × ℝ) :
    det4 (fun i => hermAct g (X i)) = (lorM g).det * det4 X := by
  have : rowsM (fun i => hermAct g (X i)) = rowsM X * (lorM g)ᵀ := by
    ext i r
    simp only [rowsM, Matrix.of_apply, rowV_hermAct, Matrix.mul_apply, Matrix.transpose_apply,
      mul_comm]
  rw [det4, this, Matrix.det_mul, Matrix.det_transpose, det4, mul_comm]

theorem det_lorM_ne_zero (g : SL2) : (lorM g).det ≠ 0 := by
  intro h
  have := congrArg Matrix.det (lorM_mul ((g⁻¹ : SL2) : Matrix (Fin 2) (Fin 2) ℂ) g)
  rw [← Matrix.SpecialLinearGroup.coe_mul, inv_mul_cancel, Matrix.SpecialLinearGroup.coe_one,
    lorM_one, Matrix.det_one, Matrix.det_mul, h, mul_zero] at this
  exact one_ne_zero this

theorem det_lorM_sq_pos (h : SL2) : 0 < (lorM ((h * h : SL2) : Matrix (Fin 2) (Fin 2) ℂ)).det := by
  rw [Matrix.SpecialLinearGroup.coe_mul, lorM_mul, Matrix.det_mul]
  exact mul_self_pos.2 (det_lorM_ne_zero h)

theorem Tm_sq (b : ℂ) : Tm b = Tm (b / 2) * Tm (b / 2) := by
  apply Subtype.ext
  simp only [Matrix.SpecialLinearGroup.coe_mul, Tm]
  rw [Matrix.mul_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> ring

theorem Dm_sq (l : ℂ) (hl : l ≠ 0) : ∃ (s : ℂ) (hs : s ≠ 0), Dm l hl = Dm s hs * Dm s hs := by
  obtain ⟨s, hs⟩ := IsAlgClosed.exists_pow_nat_eq l two_pos
  have hs0 : s ≠ 0 := by rintro rfl; simp at hs; exact hl hs.symm
  refine ⟨s, hs0, Subtype.ext ?_⟩
  simp only [Matrix.SpecialLinearGroup.coe_mul, Dm]
  rw [Matrix.mul_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp [← hs, sq]

theorem Jm_sq : ∃ R : SL2, Jm = R * R := by
  obtain ⟨c, hc⟩ := IsAlgClosed.exists_pow_nat_eq (1 / 2 : ℂ) two_pos
  refine ⟨⟨!![c, -c; c, c], by rw [Matrix.det_fin_two_of]; linear_combination 2 * hc⟩, ?_⟩
  apply Subtype.ext
  simp only [Matrix.SpecialLinearGroup.coe_mul, Jm]
  rw [Matrix.mul_fin_two]
  ext i j; fin_cases i <;> fin_cases j <;> simp <;> ring_nf <;> simp only [hc] <;> norm_num

theorem det_lorM_Tm_pos (b : ℂ) : 0 < (lorM (Tm b : Matrix (Fin 2) (Fin 2) ℂ)).det := by
  rw [Tm_sq]; exact det_lorM_sq_pos _

theorem det_lorM_Dm_pos (l : ℂ) (hl : l ≠ 0) : 0 < (lorM (Dm l hl : Matrix (Fin 2) (Fin 2) ℂ)).det := by
  obtain ⟨s, hs, h⟩ := Dm_sq l hl; rw [h]; exact det_lorM_sq_pos _

theorem det_lorM_Jm_pos : 0 < (lorM (Jm : Matrix (Fin 2) (Fin 2) ℂ)).det := by
  obtain ⟨R, h⟩ := Jm_sq; rw [h]; exact det_lorM_sq_pos _

theorem det_lorM_mul (g h : SL2) :
    (lorM ((g * h : SL2) : Matrix (Fin 2) (Fin 2) ℂ)).det
      = (lorM (g : Matrix (Fin 2) (Fin 2) ℂ)).det * (lorM (h : Matrix (Fin 2) (Fin 2) ℂ)).det := by
  rw [Matrix.SpecialLinearGroup.coe_mul, lorM_mul, Matrix.det_mul]

/-- **Every element of `SL₂(ℂ)` preserves orientation.** -/
theorem det_lorM_pos (g : SL2) : 0 < (lorM (g : Matrix (Fin 2) (Fin 2) ℂ)).det := by
  by_cases hγ : (g : Matrix (Fin 2) (Fin 2) ℂ) 1 0 = 0
  · have hα : (g : Matrix (Fin 2) (Fin 2) ℂ) 0 0 ≠ 0 := by
      intro h; have := det_SL g; rw [h, hγ] at this; simp at this
    rw [factor_upper g hγ hα, det_lorM_mul]
    exact mul_pos (det_lorM_Dm_pos _ _) (det_lorM_Tm_pos _)
  · rw [factor_lower g hγ, det_lorM_mul, det_lorM_mul, det_lorM_mul]
    exact mul_pos (det_lorM_Tm_pos _)
      (mul_pos det_lorM_Jm_pos (mul_pos (det_lorM_Dm_pos _ _) (det_lorM_Tm_pos _)))

end QOU.HyperbolicVolume
