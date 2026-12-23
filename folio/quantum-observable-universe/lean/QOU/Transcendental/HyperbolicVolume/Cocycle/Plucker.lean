import QOU.Transcendental.HyperbolicVolume.Degenerate

set_option autoImplicit false

/-!
# Five vectors in `ℝ⁴`: the Plücker relation and its consequences

For five Hermitian matrices `X₀,…,X₄` (vectors of `ℝ × ℂ × ℝ ≅ ℝ⁴`), with `Dⱼ` the determinant
of the four that remain when `Xⱼ` is left out, `Σⱼ (−1)ʲ Dⱼ Xⱼ = 0` (Laplace expansion of a
`5 × 5` determinant with a repeated column). A facet with `Dⱼ ≠ 0` is a basis, so every vector
has coordinates in it and the relations among the five are the multiples of `((−1)ʲ Dⱼ)ⱼ`.
-/

open Matrix

namespace QOU.HyperbolicVolume

/-- The determinant of four Hermitian matrices, in the coordinates `(a, Re w, Im w, c)`. -/
noncomputable def det4 (X : Fin 4 → ℝ × ℂ × ℝ) : ℝ := (rowsM X).det

theorem rowV_fsum {ι : Type*} (s : Finset ι) (c : ι → ℝ) (X : ι → ℝ × ℂ × ℝ) (r : Fin 4) :
    rowV (∑ i ∈ s, c i • X i) r = ∑ i ∈ s, c i * rowV (X i) r := by
  fin_cases r <;>
    simp [rowV, Prod.fst_sum, Prod.snd_sum, Complex.re_sum, Complex.im_sum]

theorem rowV_inj {X Y : ℝ × ℂ × ℝ} (h : ∀ r, rowV X r = rowV Y r) : X = Y := by
  obtain ⟨a, w, c⟩ := X; obtain ⟨a', w', c'⟩ := Y
  have h0 := h 0; have h1 := h 1; have h2 := h 2; have h3 := h 3
  simp [rowV, Matrix.vecHead, Matrix.vecTail] at h0 h1 h2 h3
  exact Prod.ext h0 (Prod.ext (Complex.ext h1 h2) h3)

theorem lin_fsum {ι : Type*} (x : Fin 4 → ℝ) (s : Finset ι) (c : ι → ℝ) (X : ι → ℝ × ℂ × ℝ) :
    lin x (∑ i ∈ s, c i • X i) = ∑ i ∈ s, c i * lin x (X i) := by
  classical
  induction s using Finset.induction_on with
  | empty => simp [lin]
  | insert a s ha ih => rw [Finset.sum_insert ha, Finset.sum_insert ha, lin_add, lin_smul, ih]

set_option maxRecDepth 20000 in
/-- **The Plücker relation**: `Σⱼ (−1)ʲ Dⱼ Xⱼ = 0`. -/
theorem plucker (X : Fin 5 → ℝ × ℂ × ℝ) :
    ∑ j : Fin 5, ((-1 : ℝ) ^ (j : ℕ) * det4 (X ∘ j.succAbove)) • X j = 0 := by
  refine rowV_inj fun r => ?_
  rw [rowV_fsum]
  have hz : rowV (0 : ℝ × ℂ × ℝ) r = 0 := by fin_cases r <;> simp [rowV]
  rw [hz]
  -- the `5 × 5` matrix whose last column repeats column `r`
  obtain ⟨N, hN⟩ : ∃ N : Matrix (Fin 5) (Fin 5) ℝ,
      N = Matrix.of fun j c => Fin.lastCases (rowV (X j) r) (fun c' => rowV (X j) c') c :=
    ⟨_, rfl⟩
  have h0 : N.det = 0 := by
    refine Matrix.det_zero_of_column_eq (i := Fin.last 4) (j := Fin.castSucc r)
      (Fin.castSucc_lt_last r).ne' fun j => ?_
    simp only [hN, Matrix.of_apply, Fin.lastCases_last, Fin.lastCases_castSucc]
  have h1 := Matrix.det_succ_column N (Fin.last 4)
  refine Eq.trans ?_ (h1.symm.trans h0)
  refine Finset.sum_congr rfl fun j _ => ?_
  have hsub : N.submatrix j.succAbove (Fin.last 4).succAbove = rowsM (X ∘ j.succAbove) := by
    ext a b
    simp only [hN, rowsM, Matrix.submatrix_apply, Matrix.of_apply, Fin.succAbove_last,
      Fin.lastCases_castSucc, Function.comp_apply]
  rw [hsub, det4]
  have hl : N j (Fin.last 4) = rowV (X j) r := by
    simp only [hN, Matrix.of_apply, Fin.lastCases_last]
  rw [hl]
  have : ((-1 : ℝ) ^ ((j : ℕ) + ((Fin.last 4 : Fin 5) : ℕ))) = (-1) ^ (j : ℕ) := by
    simp only [Fin.val_last, pow_add]; norm_num
  rw [this]; ring

/-- A facet with nonzero determinant: the vectors are independent. -/
theorem eq_zero_of_det4_ne_zero {X : Fin 4 → ℝ × ℂ × ℝ} (hD : det4 X ≠ 0) {c : Fin 4 → ℝ}
    (hc : ∑ i, c i • X i = 0) : c = 0 := by
  by_contra hne
  apply hD
  refine Matrix.exists_vecMul_eq_zero_iff.1 ⟨c, hne, ?_⟩
  funext b
  have := congrArg (fun Y => rowV Y b) hc
  simp only [rowV_fsum] at this
  have hz : rowV (0 : ℝ × ℂ × ℝ) b = 0 := by fin_cases b <;> simp [rowV]
  rw [hz] at this
  simpa [Matrix.vecMul, dotProduct, rowsM] using this

/-- A facet with nonzero determinant: every vector has coordinates in it. -/
theorem exists_coords_of_det4_ne_zero {X : Fin 4 → ℝ × ℂ × ℝ} (hD : det4 X ≠ 0)
    (Y : ℝ × ℂ × ℝ) : ∃ c : Fin 4 → ℝ, ∑ i, c i • X i = Y := by
  have hu : IsUnit (rowsM X).det := isUnit_iff_ne_zero.2 hD
  refine ⟨Matrix.vecMul (rowV Y) (rowsM X)⁻¹, rowV_inj fun r => ?_⟩
  rw [rowV_fsum]
  have : Matrix.vecMul (Matrix.vecMul (rowV Y) (rowsM X)⁻¹) (rowsM X) = rowV Y := by
    rw [Matrix.vecMul_vecMul, Matrix.nonsing_inv_mul _ hu, Matrix.vecMul_one]
  have h := congr_fun this r
  simpa [Matrix.vecMul, dotProduct, rowsM] using h

/-- A relation among five vectors that vanishes at an index whose facet is independent is `0`. -/
theorem relation_eq_zero {X : Fin 5 → ℝ × ℂ × ℝ} {j : Fin 5}
    (hD : det4 (X ∘ j.succAbove) ≠ 0) {ρ : Fin 5 → ℝ} (hρ : ∑ k, ρ k • X k = 0) (hj : ρ j = 0) :
    ρ = 0 := by
  have h := eq_zero_of_det4_ne_zero hD (c := ρ ∘ j.succAbove) (by
    rw [Fin.sum_univ_succAbove _ j, hj, zero_smul, zero_add] at hρ; simpa using hρ)
  funext k
  by_cases hk : k = j
  · rw [hk, hj]; rfl
  · obtain ⟨a, rfl⟩ := Fin.exists_succAbove_eq hk
    exact congr_fun h a

/-- Any three of five vectors are killed by one nonzero functional. -/
theorem exists_lin_kill_three (X : Fin 5 → ℝ × ℂ × ℝ) {i j : Fin 5} (hij : i ≠ j) :
    ∃ x : Fin 4 → ℝ, x ≠ 0 ∧ ∀ k, k ≠ i → k ≠ j → lin x (X k) = 0 := by
  obtain ⟨k0, hk0i, hk0j⟩ : ∃ k, k ≠ i ∧ k ≠ j := by revert i j; decide
  obtain ⟨a, ha⟩ := Fin.exists_succAbove_eq (Ne.symm hij)
  obtain ⟨b, hb⟩ := Fin.exists_succAbove_eq hk0i
  have hab : a ≠ b := by rintro rfl; exact hk0j (hb.symm.trans ha)
  set Y : Fin 4 → ℝ × ℂ × ℝ := fun c => if c = a then X k0 else X (i.succAbove c)
  have hY : (rowsM Y).det = 0 := by
    refine Matrix.det_zero_of_row_eq hab ?_
    funext c
    simp [rowsM, Y, hab.symm, hb]
  obtain ⟨x, hx, hk⟩ := exists_lin_kill hY
  refine ⟨x, hx, fun k hki hkj => ?_⟩
  obtain ⟨c, rfl⟩ := Fin.exists_succAbove_eq hki
  have hca : c ≠ a := by rintro rfl; exact hkj ha
  have := hk c
  simpa [Y, hca] using this

end QOU.HyperbolicVolume
