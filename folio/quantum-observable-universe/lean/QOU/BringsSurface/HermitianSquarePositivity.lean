import Mathlib.Tactic
import QOU.BringsSurface.GluedSphereKnotsTransfer

/-!
# Hermitian squares have positive trace: item E, the positive direction

Bean `qou-g2ph`, gap 1. Pure linear algebra; no physical reading enters.

**The star.** The adjoint used here reverses the word and keeps every generator:
`(σ_{i₁} ⋯ σ_{iₖ})† = σ_{iₖ} ⋯ σ_{i₁}`, with `σᵢ† = σᵢ` (real `q`). It is **not** the topological
mirror `σᵢ ↦ σᵢ⁻¹`.

* `reverse_prod_symm`: a product of symmetric matrices, reversed, is the transpose.
* `trace_mul_transpose_nonneg` / `_pos`: `tr(A Aᵀ) = Σ A_ij² ≥ 0`, and `> 0` when `A ≠ 0`.
* `weight_one_positive`: on the weight-one space of four strands (`s1`, `s2`, `s3`, which are
  symmetric) every word `w` has `tr(ρ(w) ρ(w†)) > 0` for real `q ≠ 0`; `elt_nonneg` extends
  `≥ 0` to every real linear combination `x` and its star.
* `dmetric_trace_nonneg`: for a positive diagonal metric `D` and adjoint `W† = D Wᵀ D⁻¹`,
  `tr(W W†) ≥ 0`. `F` (`F_selfadjoint`) and diagonal twists are `D`-self-adjoint, so this covers
  every word in the 3-channel photon block; `Dg_pos` gives `D > 0` for `d ≥ 2`, which holds at
  `d = q + q⁻¹`, `q > 0`.
* `mirror_counterexample`: with the mirror instead, `x = 1 + σ₁` on the singlet channel
  (`σ₁ = −q⁻¹`, `σ₁⁻¹ = −q`) gives `(1 − q⁻¹)(1 − q) = −(q − 1)²/q < 0` for real `q > 0`, `q ≠ 1`;
  at `q = 2` it is `−1/2`, while the star gives `(1 − 1/2)² = 1/4`.

The weight-one trace is `χ_[4] + χ_[3,1]` (Schur–Weyl, cited). Positivity of each irreducible
character separately needs an orthogonal (symmetric) seminormal form, not used here. This is the
positivity statement only; the converse of item E also needs the map from ILP words to face weights.
-/

namespace QOU.Brings.HermitianSquare

open Matrix QOU.Brings.GluedSphere QOU.QTetrahedron.PhotonSixJ

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- **Reversal is transposition for symmetric factors.** -/
theorem reverse_prod_symm {R : Type*} [CommRing R] (l : List (Matrix n n R))
    (h : ∀ A ∈ l, Aᵀ = A) : l.reverse.prod = (l.prod)ᵀ := by
  induction l with
  | nil => simp
  | cons a l ih =>
    rw [List.reverse_cons, List.prod_append, ih (fun A hA => h A (List.mem_cons_of_mem a hA)),
      List.prod_singleton, List.prod_cons, transpose_mul, h a List.mem_cons_self]

theorem trace_mul_transpose (A : Matrix n n ℝ) :
    (A * Aᵀ).trace = ∑ i, ∑ j, A i j ^ 2 := by
  simp only [trace, diag, mul_apply, transpose_apply]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by ring

theorem trace_mul_transpose_nonneg (A : Matrix n n ℝ) : 0 ≤ (A * Aᵀ).trace := by
  rw [trace_mul_transpose]; positivity

theorem trace_mul_transpose_pos (A : Matrix n n ℝ) (hA : A ≠ 0) : 0 < (A * Aᵀ).trace := by
  rw [trace_mul_transpose]
  obtain ⟨i, j, hij⟩ : ∃ i j, A i j ≠ 0 := by
    by_contra hc; push_neg at hc; exact hA (Matrix.ext hc)
  have hle : A i j ^ 2 ≤ ∑ j', A i j' ^ 2 :=
    Finset.single_le_sum (f := fun j' => A i j' ^ 2) (fun _ _ => sq_nonneg _) (Finset.mem_univ j)
  have hle2 : ∑ j', A i j' ^ 2 ≤ ∑ i', ∑ j', A i' j' ^ 2 :=
    Finset.single_le_sum (f := fun i' => ∑ j', A i' j' ^ 2)
      (fun _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _) (Finset.mem_univ i)
  have : 0 < A i j ^ 2 := by positivity
  linarith

/-! ## Weight one, four strands -/

/-- The generator for letter `i`. -/
noncomputable def gen (q : ℝ) : Fin 3 → Matrix (Fin 4) (Fin 4) ℝ
  | 0 => s1 q
  | 1 => s2 q
  | 2 => s3 q

theorem gen_symm (q : ℝ) (i : Fin 3) : (gen q i)ᵀ = gen q i := by
  fin_cases i <;> ext a b <;> fin_cases a <;> fin_cases b <;> simp [gen, s1, s2, s3]

theorem gen_det (q : ℝ) (i : Fin 3) : (gen q i).det = -q ^ 2 := by
  fin_cases i <;>
  · simp only [gen, s1, s2, s3]
    rw [Matrix.det_succ_row_zero]
    simp [Fin.sum_univ_succ, Matrix.det_fin_three, Matrix.submatrix_apply, Fin.succAbove,
      Fin.castSucc, Fin.succ, Fin.castAdd, Fin.castLE]
    ring

/-- `ρ(w)` for a word `w` in the letters `0, 1, 2`. -/
noncomputable def word (q : ℝ) (w : List (Fin 3)) : Matrix (Fin 4) (Fin 4) ℝ :=
  (w.map (gen q)).prod

theorem word_star (q : ℝ) (w : List (Fin 3)) : word q w.reverse = (word q w)ᵀ := by
  rw [word, word, List.map_reverse]
  exact reverse_prod_symm _ (fun A hA => by
    obtain ⟨i, -, rfl⟩ := List.mem_map.1 hA; exact gen_symm q i)

theorem word_det_ne (q : ℝ) (hq : q ≠ 0) (w : List (Fin 3)) : (word q w).det ≠ 0 := by
  induction w with
  | nil => simp [word]
  | cons a w ih =>
    rw [word, List.map_cons, List.prod_cons, det_mul, gen_det]
    exact mul_ne_zero (by simpa using hq) ih

/-- **Every word times its star has positive weight-one trace.** -/
theorem weight_one_positive (q : ℝ) (hq : q ≠ 0) (w : List (Fin 3)) :
    0 < (word q w * word q w.reverse).trace := by
  rw [word_star]
  refine trace_mul_transpose_pos _ fun h => word_det_ne q hq w ?_
  rw [h, det_zero]

/-- A real linear combination of words, and its star (each word reversed). -/
noncomputable def elt (q : ℝ) (c : List (ℝ × List (Fin 3))) : Matrix (Fin 4) (Fin 4) ℝ :=
  (c.map fun p => p.1 • word q p.2).sum

noncomputable def eltStar (q : ℝ) (c : List (ℝ × List (Fin 3))) : Matrix (Fin 4) (Fin 4) ℝ :=
  (c.map fun p => p.1 • word q p.2.reverse).sum

theorem eltStar_eq (q : ℝ) (c : List (ℝ × List (Fin 3))) : eltStar q c = (elt q c)ᵀ := by
  induction c with
  | nil => simp [eltStar, elt]
  | cons p c ih =>
    simp only [eltStar, elt, List.map_cons, List.sum_cons, transpose_add, transpose_smul,
      word_star] at ih ⊢
    rw [ih]

theorem elt_nonneg (q : ℝ) (c : List (ℝ × List (Fin 3))) :
    0 ≤ (elt q c * eltStar q c).trace := by
  rw [eltStar_eq]; exact trace_mul_transpose_nonneg _

/-! ## The photon block in the `D`-metric -/

/-- **Adjoint in a diagonal metric.** `W† = D Wᵀ D⁻¹`; then `tr(W W†) ≥ 0` when `D > 0`. -/
theorem dmetric_trace_nonneg (W : Matrix n n ℝ) (δ : n → ℝ) (hδ : ∀ i, 0 < δ i) :
    0 ≤ (W * (diagonal δ * Wᵀ * diagonal δ⁻¹)).trace := by
  have hM : ∀ k i, (diagonal δ * Wᵀ * diagonal δ⁻¹) k i = δ k * W i k * (δ i)⁻¹ := by
    intro k i; simp [mul_diagonal, diagonal_mul]
  have : (W * (diagonal δ * Wᵀ * diagonal δ⁻¹)).trace =
      ∑ i, ∑ j, W i j ^ 2 * δ j / δ i := by
    simp only [trace, diag, mul_apply (M := W), hM]
    refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
    ring
  rw [this]
  exact Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
    div_nonneg (mul_nonneg (sq_nonneg _) (hδ j).le) (hδ i).le

/-- The quantum-dimension metric is positive for `d ≥ 2`. -/
theorem Dg_pos (d : ℝ) (hd : 2 ≤ d) : 0 < d ^ 2 - 1 ∧ 0 < d ^ 4 - 3 * d ^ 2 + 1 := by
  have h4 : 4 ≤ d ^ 2 := by nlinarith
  constructor <;> nlinarith

/-- `F` is self-adjoint for `W† = D Wᵀ D⁻¹`. -/
theorem F_dagger (d : ℝ) (hd : 2 ≤ d) :
    Dg d * (F d)ᵀ * (Dg d)⁻¹ = F d := by
  have h4 : 4 ≤ d ^ 2 := by nlinarith
  have h1 : d ^ 2 - 1 ≠ 0 := by nlinarith
  have h2 : d ^ 2 - 2 ≠ 0 := by nlinarith
  obtain ⟨p1, p2⟩ := Dg_pos d hd
  have hdet : (Dg d).det = (d ^ 2 - 1) * (d ^ 4 - 3 * d ^ 2 + 1) := by
    simp [Dg, det_diagonal, Fin.prod_univ_three]
  have hinv : IsUnit (Dg d).det := by
    rw [hdet, isUnit_iff_ne_zero]; exact mul_ne_zero p1.ne' p2.ne'
  rw [← F_selfadjoint d (isUnit_iff_ne_zero.mpr h1) (isUnit_iff_ne_zero.mpr h2), Matrix.mul_assoc, Matrix.mul_nonsing_inv _ hinv, Matrix.mul_one]

/-! ## The mirror is the wrong star -/

/-- **Counterexample.** `x = 1 + σ₁` against its mirror `1 + σ₁⁻¹` on the singlet channel. -/
theorem mirror_counterexample (q : ℝ) (hq : 0 < q) (h1 : q ≠ 1) :
    (1 - q⁻¹) * (1 - q) < 0 := by
  have : (1 - q⁻¹) * (1 - q) = -((q - 1) ^ 2 / q) := by
    have e := mul_inv_cancel₀ hq.ne'
    linear_combination (q - 1) * e
  rw [this, neg_neg_iff_pos]
  have : q - 1 ≠ 0 := sub_ne_zero.2 h1
  exact div_pos (by positivity) hq

theorem mirror_at_two : (1 - (2 : ℝ)⁻¹) * (1 - 2) = -1 / 2 ∧ (1 - (2 : ℝ)⁻¹) ^ 2 = 1 / 4 := by
  norm_num

end QOU.Brings.HermitianSquare
