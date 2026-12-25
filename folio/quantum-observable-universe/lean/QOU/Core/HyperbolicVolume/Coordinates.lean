import QOU.Core.HyperbolicVolume.LorentzForm
import Mathlib.Data.Complex.BigOperators
import Mathlib.Algebra.BigOperators.Fin
import Mathlib.Tactic.FinCases
import Mathlib.Tactic.LinearCombination

set_option autoImplicit false

/-!
# Coordinates on Hermitian `2 × 2` matrices and four-vector determinants

`V = ℝ × ℂ × ℝ` carries the coordinates `(a, Re w, Im w, c)` of `(a, w, c)`. The orientation of
four vectors is the explicit polynomial `d4` in these coordinates (the Laplace expansion along
the first two vectors). Everything here is a ring identity in the coordinates:

* `d4` is alternating (`d4_swap₀₁`, …, `det4_eq_zero_of_eq`) and multilinear
  (`det4_update_add`, `det4_update_smul`, `det4_smul`, `det4_update_sum`);
* `plucker`: five vectors satisfy `Σⱼ (−1)ʲ det4 (X ∘ δⱼ) • Xⱼ = 0`;
* Cramer's rule (`det4_smul_eq_sum`): a family with `det4 ≠ 0` is independent and spans;
* `cof A B C`, the functional `Z ↦ d4 A B C Z`, gives a nonzero functional killing any family
  whose four-vector determinants all vanish (`exists_lin_kill_of`), in particular four vectors
  with `det4 = 0` (`exists_lin_kill`).
-/

namespace QOU.HyperbolicVolume

/-- The linear functional `(a, w, c) ↦ x₀ a + x₁ Re w + x₂ Im w + x₃ c`. -/
def lin (x : Fin 4 → ℝ) (X : ℝ × ℂ × ℝ) : ℝ :=
  x 0 * X.1 + x 1 * X.2.1.re + x 2 * X.2.1.im + x 3 * X.2.2

theorem lin_add (x : Fin 4 → ℝ) (X Y : ℝ × ℂ × ℝ) : lin x (X + Y) = lin x X + lin x Y := by
  simp only [lin, Prod.fst_add, Prod.snd_add, Complex.add_re, Complex.add_im]; ring

theorem lin_smul (x : Fin 4 → ℝ) (s : ℝ) (X : ℝ × ℂ × ℝ) : lin x (s • X) = s * lin x X := by
  simp only [lin, Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im]
  ring

theorem lin_zero (x : Fin 4 → ℝ) : lin x 0 = 0 := by simp [lin]

theorem lin_fsum {ι : Type*} (x : Fin 4 → ℝ) (s : Finset ι) (c : ι → ℝ) (X : ι → ℝ × ℂ × ℝ) :
    lin x (∑ i ∈ s, c i • X i) = ∑ i ∈ s, c i * lin x (X i) := by
  induction s using Finset.cons_induction with
  | empty => simp [lin_zero]
  | cons a s ha ih => rw [Finset.sum_cons, Finset.sum_cons, lin_add, lin_smul, ih]

theorem lin_sum (x : Fin 4 → ℝ) (μ : Fin 4 → ℝ) (Y : Fin 4 → ℝ × ℂ × ℝ) :
    lin x (∑ i, μ i • Y i) = ∑ i, μ i * lin x (Y i) := lin_fsum x _ μ Y

/-- The `2 × 2` minor of two vectors in the coordinates `i`, `j`. -/
def mnr (A B : ℝ × ℂ × ℝ) (i j : Fin 4) : ℝ :=
  lin (fun k => if k = i then 1 else 0) A * lin (fun k => if k = j then 1 else 0) B -
    lin (fun k => if k = j then 1 else 0) A * lin (fun k => if k = i then 1 else 0) B

/-- **The orientation of four vectors**, the determinant of their coordinates, by the Laplace
expansion along the first two. -/
def d4 (A B C D : ℝ × ℂ × ℝ) : ℝ :=
  (A.1 * B.2.1.re - A.2.1.re * B.1) * (C.2.1.im * D.2.2 - C.2.2 * D.2.1.im)
  - (A.1 * B.2.1.im - A.2.1.im * B.1) * (C.2.1.re * D.2.2 - C.2.2 * D.2.1.re)
  + (A.1 * B.2.2 - A.2.2 * B.1) * (C.2.1.re * D.2.1.im - C.2.1.im * D.2.1.re)
  + (A.2.1.re * B.2.1.im - A.2.1.im * B.2.1.re) * (C.1 * D.2.2 - C.2.2 * D.1)
  - (A.2.1.re * B.2.2 - A.2.2 * B.2.1.re) * (C.1 * D.2.1.im - C.2.1.im * D.1)
  + (A.2.1.im * B.2.2 - A.2.2 * B.2.1.im) * (C.1 * D.2.1.re - C.2.1.re * D.1)

/-- The orientation of a family of four vectors. -/
def det4 (X : Fin 4 → ℝ × ℂ × ℝ) : ℝ := d4 (X 0) (X 1) (X 2) (X 3)

theorem d4_swap₀₁ (A B C D : ℝ × ℂ × ℝ) : d4 B A C D = -d4 A B C D := by unfold d4; ring
theorem d4_swap₁₂ (A B C D : ℝ × ℂ × ℝ) : d4 A C B D = -d4 A B C D := by unfold d4; ring
theorem d4_swap₂₃ (A B C D : ℝ × ℂ × ℝ) : d4 A B D C = -d4 A B C D := by unfold d4; ring

/-- A family with two equal vectors has orientation zero. -/
theorem det4_eq_zero_of_eq (X : Fin 4 → ℝ × ℂ × ℝ) {i j : Fin 4} (hij : i ≠ j) (h : X i = X j) :
    det4 X = 0 := by
  unfold det4
  fin_cases i <;> fin_cases j <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, ne_eq,
    not_true_eq_false] at hij h ⊢ <;> first | exact absurd trivial hij | (rw [h]; unfold d4; ring)

/-- A family containing the zero vector has orientation zero. -/
theorem det4_eq_zero_of_zero (X : Fin 4 → ℝ × ℂ × ℝ) (j : Fin 4) (h : X j = 0) : det4 X = 0 := by
  unfold det4
  fin_cases j <;> simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk] at h ⊢ <;>
    (rw [h]; simp [d4])

theorem det4_smul (r : Fin 4 → ℝ) (X : Fin 4 → ℝ × ℂ × ℝ) :
    det4 (fun i => r i • X i) = (∏ i, r i) * det4 X := by
  simp only [det4, d4, Fin.prod_univ_four, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
    Complex.smul_re, Complex.smul_im]
  ring

theorem prod_ext {X Y : ℝ × ℂ × ℝ} (h1 : X.1 = Y.1) (h2 : X.2.1.re = Y.2.1.re)
    (h3 : X.2.1.im = Y.2.1.im) (h4 : X.2.2 = Y.2.2) : X = Y :=
  Prod.ext h1 (Prod.ext (Complex.ext h2 h3) h4)

/-- **The Plücker relation** for five named vectors. -/
theorem plucker5 (A B C D E : ℝ × ℂ × ℝ) :
    d4 B C D E • A - d4 A C D E • B + d4 A B D E • C - d4 A B C E • D + d4 A B C D • E = 0 := by
  refine prod_ext ?_ ?_ ?_ ?_ <;>
    simp only [Prod.fst_add, Prod.snd_add, Prod.fst_sub, Prod.snd_sub, Prod.smul_fst,
      Prod.smul_snd, smul_eq_mul, Complex.add_re, Complex.add_im, Complex.sub_re, Complex.sub_im,
      Complex.smul_re, Complex.smul_im, Prod.fst_zero, Prod.snd_zero, Complex.zero_re,
      Complex.zero_im] <;> unfold d4 <;> ring

/-- **The Plücker relation**: `Σⱼ (−1)ʲ det4 (X ∘ δⱼ) • Xⱼ = 0` for five vectors. -/
theorem plucker (X : Fin 5 → ℝ × ℂ × ℝ) :
    ∑ j : Fin 5, ((-1 : ℝ) ^ (j : ℕ) * det4 (X ∘ j.succAbove)) • X j = 0 := by
  rw [Fin.sum_univ_five]
  have h := plucker5 (X 0) (X 1) (X 2) (X 3) (X 4)
  have e0 : det4 (X ∘ Fin.succAbove 0) = d4 (X 1) (X 2) (X 3) (X 4) := rfl
  have e1 : det4 (X ∘ Fin.succAbove 1) = d4 (X 0) (X 2) (X 3) (X 4) := rfl
  have e2 : det4 (X ∘ Fin.succAbove 2) = d4 (X 0) (X 1) (X 3) (X 4) := rfl
  have e3 : det4 (X ∘ Fin.succAbove 3) = d4 (X 0) (X 1) (X 2) (X 4) := rfl
  have e4 : det4 (X ∘ Fin.succAbove 4) = d4 (X 0) (X 1) (X 2) (X 3) := rfl
  rw [e0, e1, e2, e3, e4]
  simp only [Fin.val_zero, Fin.val_one, Fin.val_two, pow_zero, pow_one, one_mul, neg_mul,
    neg_smul]
  have h3 : ((3 : Fin 5) : ℕ) = 3 := rfl
  have h4 : ((4 : Fin 5) : ℕ) = 4 := rfl
  rw [h3, h4]
  rw [← h]
  simp only [show ((-1 : ℝ) ^ 2) = 1 by norm_num, show ((-1 : ℝ) ^ 3) = -1 by norm_num,
    show ((-1 : ℝ) ^ 4) = 1 by norm_num, one_mul, neg_mul, one_mul, neg_smul]
  abel

/-- **Cramer's rule**: `det4 X • Y = Σᵢ det4 (X with Y in place of Xᵢ) • Xᵢ`. -/
theorem det4_smul_eq_sum (X : Fin 4 → ℝ × ℂ × ℝ) (Y : ℝ × ℂ × ℝ) :
    det4 X • Y = ∑ i, det4 (Function.update X i Y) • X i := by
  rw [Fin.sum_univ_four]
  simp only [det4, Function.update_self, ne_eq, Fin.reduceEq, not_false_eq_true,
    Function.update_of_ne]
  refine prod_ext ?_ ?_ ?_ ?_ <;>
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
      Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im] <;> unfold d4 <;> ring

/-- Multilinearity and alternation in one slot: `det4 (X with Σ cᵢ Xᵢ in place of Xⱼ) = cⱼ det4 X`. -/
theorem det4_update_sum (X : Fin 4 → ℝ × ℂ × ℝ) (c : Fin 4 → ℝ) (j : Fin 4) :
    det4 (Function.update X j (∑ i, c i • X i)) = c j * det4 X := by
  rw [Fin.sum_univ_four]
  fin_cases j <;>
    simp only [det4, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Function.update_self, ne_eq,
      Fin.reduceEq, not_false_eq_true, Function.update_of_ne] <;>
    unfold d4 <;>
    simp only [Prod.fst_add, Prod.snd_add, Prod.smul_fst, Prod.smul_snd, smul_eq_mul,
      Complex.add_re, Complex.add_im, Complex.smul_re, Complex.smul_im] <;> ring

/-- Additivity in one slot. -/
theorem det4_update_add (X : Fin 4 → ℝ × ℂ × ℝ) (j : Fin 4) (Y Z : ℝ × ℂ × ℝ) :
    det4 (Function.update X j (Y + Z)) =
      det4 (Function.update X j Y) + det4 (Function.update X j Z) := by
  fin_cases j <;>
    simp only [det4, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Function.update_self, ne_eq,
      Fin.reduceEq, not_false_eq_true, Function.update_of_ne] <;>
    unfold d4 <;>
    simp only [Prod.fst_add, Prod.snd_add, Complex.add_re, Complex.add_im] <;> ring

/-- Homogeneity in one slot. -/
theorem det4_update_smul (X : Fin 4 → ℝ × ℂ × ℝ) (j : Fin 4) (r : ℝ) (Y : ℝ × ℂ × ℝ) :
    det4 (Function.update X j (r • Y)) = r * det4 (Function.update X j Y) := by
  fin_cases j <;>
    simp only [det4, Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk, Function.update_self, ne_eq,
      Fin.reduceEq, not_false_eq_true, Function.update_of_ne] <;>
    unfold d4 <;>
    simp only [Prod.smul_fst, Prod.smul_snd, smul_eq_mul, Complex.smul_re, Complex.smul_im] <;>
    ring

/-- A family with nonzero determinant is independent. -/
theorem eq_zero_of_det4_ne_zero {X : Fin 4 → ℝ × ℂ × ℝ} (hD : det4 X ≠ 0) {c : Fin 4 → ℝ}
    (hc : ∑ i, c i • X i = 0) : c = 0 := by
  funext j
  have h := det4_update_sum X c j
  rw [hc, det4_eq_zero_of_zero _ j (Function.update_self j 0 X)] at h
  exact (mul_eq_zero.1 h.symm).resolve_right hD

/-- A family with nonzero determinant spans. -/
theorem exists_coords_of_det4_ne_zero {X : Fin 4 → ℝ × ℂ × ℝ} (hD : det4 X ≠ 0)
    (Y : ℝ × ℂ × ℝ) : ∃ c : Fin 4 → ℝ, ∑ i, c i • X i = Y := by
  refine ⟨fun i => det4 (Function.update X i Y) / det4 X, ?_⟩
  have h := det4_smul_eq_sum X Y
  have : ∑ i, (det4 (Function.update X i Y) / det4 X) • X i = (det4 X)⁻¹ • (det4 X • Y) := by
    rw [h, Finset.smul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [smul_smul, div_eq_inv_mul]
  rw [this, smul_smul, inv_mul_cancel₀ hD, one_smul]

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

/-- The standard basis of `V` in these coordinates. -/
def eV : Fin 4 → ℝ × ℂ × ℝ := ![(1, 0, 0), (0, 1, 0), (0, Complex.I, 0), (0, 0, 1)]

/-- The functional `Z ↦ d4 A B C Z`, a generalized cross product. -/
def cof (A B C : ℝ × ℂ × ℝ) (k : Fin 4) : ℝ := d4 A B C (eV k)

theorem lin_cof (A B C Z : ℝ × ℂ × ℝ) : lin (cof A B C) Z = d4 A B C Z := by
  simp only [lin, cof, eV]
  simp [d4]
  ring

theorem cof_eV_ne_zero : cof (eV 0) (eV 1) (eV 2) ≠ 0 := by
  intro h
  have := congr_fun h 3
  simp [cof, eV, d4] at this

/-- **A family whose four-vector determinants all vanish is killed by one nonzero functional.** -/
theorem exists_lin_kill_of {ι : Type*} (Y : ι → ℝ × ℂ × ℝ)
    (h : ∀ a b c i, d4 (Y a) (Y b) (Y c) (Y i) = 0) :
    ∃ x : Fin 4 → ℝ, x ≠ 0 ∧ ∀ i, lin x (Y i) = 0 := by
  by_cases h3 : ∃ a b c, cof (Y a) (Y b) (Y c) ≠ 0
  · obtain ⟨a, b, c, hne⟩ := h3
    exact ⟨_, hne, fun i => by rw [lin_cof]; exact h a b c i⟩
  push_neg at h3
  by_cases h2 : ∃ a b k, cof (Y a) (Y b) (eV k) ≠ 0
  · obtain ⟨a, b, k, hne⟩ := h2
    refine ⟨_, hne, fun i => ?_⟩
    rw [lin_cof, d4_swap₂₃, ← lin_cof, h3 a b i]; simp [lin]
  push_neg at h2
  by_cases h1 : ∃ a k l, cof (Y a) (eV k) (eV l) ≠ 0
  · obtain ⟨a, k, l, hne⟩ := h1
    refine ⟨_, hne, fun i => ?_⟩
    rw [lin_cof, d4_swap₂₃, d4_swap₁₂, neg_neg, ← lin_cof, h2 a i k]; simp [lin]
  push_neg at h1
  refine ⟨_, cof_eV_ne_zero, fun i => ?_⟩
  rw [lin_cof, d4_swap₂₃, d4_swap₁₂, d4_swap₀₁, neg_neg, ← lin_cof, h1 i 0 1]; simp [lin]

theorem d4_eq₀₁ (A C D : ℝ × ℂ × ℝ) : d4 A A C D = 0 := by unfold d4; ring
theorem d4_eq₀₂ (A B D : ℝ × ℂ × ℝ) : d4 A B A D = 0 := by unfold d4; ring
theorem d4_eq₀₃ (A B C : ℝ × ℂ × ℝ) : d4 A B C A = 0 := by unfold d4; ring
theorem d4_eq₁₂ (A B D : ℝ × ℂ × ℝ) : d4 A B B D = 0 := by unfold d4; ring
theorem d4_eq₁₃ (A B C : ℝ × ℂ × ℝ) : d4 A B C B = 0 := by unfold d4; ring
theorem d4_eq₂₃ (A B C : ℝ × ℂ × ℝ) : d4 A B C C = 0 := by unfold d4; ring

/-- Any four members of a family of four vectors with zero determinant have zero determinant. -/
theorem d4_comp_eq_zero {Y : Fin 4 → ℝ × ℂ × ℝ} (h : det4 Y = 0) (a b c i : Fin 4) :
    d4 (Y a) (Y b) (Y c) (Y i) = 0 := by
  by_cases hab : a = b
  · rw [hab, d4_eq₀₁]
  by_cases hac : a = c
  · rw [hac, d4_eq₀₂]
  by_cases hai : a = i
  · rw [hai, d4_eq₀₃]
  by_cases hbc : b = c
  · rw [hbc, d4_eq₁₂]
  by_cases hbi : b = i
  · rw [hbi, d4_eq₁₃]
  by_cases hci : c = i
  · rw [hci, d4_eq₂₃]
  unfold det4 at h
  fin_cases a <;> fin_cases b <;> fin_cases c <;> fin_cases i <;>
    first
    | (exfalso; revert hab hac hai hbc hbi hci; decide)
    | (simp only [Fin.zero_eta, Fin.mk_one, Fin.reduceFinMk]
       first
       | exact h
       | (rw [d4_swap₀₁]; simp only [h, neg_zero])
       | (unfold d4 at h ⊢; linear_combination h)
       | (unfold d4 at h ⊢; linear_combination -h))

/-- **Four vectors with zero determinant are all killed by one nonzero functional.** -/
theorem exists_lin_kill {Y : Fin 4 → ℝ × ℂ × ℝ} (h : det4 Y = 0) :
    ∃ x : Fin 4 → ℝ, x ≠ 0 ∧ ∀ i, lin x (Y i) = 0 :=
  exists_lin_kill_of Y (d4_comp_eq_zero h)

/-- Any three of five vectors are killed by one nonzero functional. -/
theorem exists_lin_kill_three (X : Fin 5 → ℝ × ℂ × ℝ) {i j : Fin 5} (hij : i ≠ j) :
    ∃ x : Fin 4 → ℝ, x ≠ 0 ∧ ∀ k, k ≠ i → k ≠ j → lin x (X k) = 0 := by
  obtain ⟨k0, hk0i, hk0j⟩ : ∃ k, k ≠ i ∧ k ≠ j := by revert i j; decide
  obtain ⟨a, ha⟩ := Fin.exists_succAbove_eq (Ne.symm hij)
  obtain ⟨b, hb⟩ := Fin.exists_succAbove_eq hk0i
  have hab : a ≠ b := by rintro rfl; exact hk0j (hb.symm.trans ha)
  set Y : Fin 4 → ℝ × ℂ × ℝ := fun c => if c = a then X k0 else X (i.succAbove c)
  have hY : det4 Y = 0 := det4_eq_zero_of_eq Y hab (by simp [Y, hab.symm, hb])
  obtain ⟨x, hx, hk⟩ := exists_lin_kill hY
  refine ⟨x, hx, fun k hki hkj => ?_⟩
  obtain ⟨c, rfl⟩ := Fin.exists_succAbove_eq hki
  have hca : c ≠ a := by rintro rfl; exact hkj ha
  have := hk c
  simpa [Y, hca] using this

end QOU.HyperbolicVolume
