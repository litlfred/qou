import Mathlib.Tactic
import HeckeTemperleyLieb.SeminormalRep

/-!
# Hermitian squares in every seminormal block, given a positive symmetrizer

Bean `qou-g2ph`, item E per irreducible. Pure linear algebra over `ℝ`; no physical reading.

The star reverses the word and keeps each generator. In a block `ρ_λ` with a positive diagonal
symmetrizer `G` (`G ρ(σ_k) = ρ(σ_k)ᵀ G` for every `k`) put `X† = G⁻¹ Xᵀ G`. Then:

* `dag_mul`, `dag_of_symm`, `word_dag`: `†` reverses products, fixes each generator, so the
  matrix of the reversed word is `ρ(w)†`.
* `trace_mul_dag`: `tr(X X†) = Σ_{i,j} (g_i / g_j) X_ij²`; hence `trace_mul_dag_nonneg` and
  `trace_mul_dag_pos` (`> 0` when `X ≠ 0`), with no square roots.
* `seminormal_word_pos`: in the square-root-free seminormal form on `main` (`genMat`), any
  symmetrizer `g > 0` gives `χ_λ(w w†) > 0` for every word `w` whose matrix is non-zero.
* `pair_factor_pos`: the only non-trivial ratio a symmetrizer must carry, the pair factor
  `1 + a(d) a(−d)` of `offDiag`, is positive for real `q > 1` and `|d| ≥ 2`.

**Open input.** Existence of one `g > 0` symmetrizing all `σ_k` at once on `SYT λ` (the
Hoefsmit–Ram norm, cited). Probe `seminormal_symmetrizer.py` builds it from the same entry rules
for every shape with `n ≤ 7` at `q = 3/2, 2, 5` and finds it consistent and positive.
-/

namespace QOU.Brings.SeminormalHermitian

open Matrix

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- The star in the `G`-metric. -/
noncomputable def dag (g : n → ℝ) (X : Matrix n n ℝ) : Matrix n n ℝ :=
  diagonal g⁻¹ * Xᵀ * diagonal g

theorem diag_inv_mul (g : n → ℝ) (hg : ∀ i, g i ≠ 0) : diagonal g * diagonal g⁻¹ = 1 := by
  rw [diagonal_mul_diagonal, ← diagonal_one]
  congr 1; funext i; simp [hg i]

theorem dag_one (g : n → ℝ) (hg : ∀ i, g i ≠ 0) : dag g 1 = 1 := by
  rw [dag, transpose_one, Matrix.mul_one, diagonal_mul_diagonal, ← diagonal_one]
  congr 1; funext i; simp [hg i]

theorem dag_mul (g : n → ℝ) (hg : ∀ i, g i ≠ 0) (X Y : Matrix n n ℝ) :
    dag g (X * Y) = dag g Y * dag g X := by
  simp only [dag, transpose_mul, Matrix.mul_assoc]
  rw [← Matrix.mul_assoc (diagonal g) (diagonal g⁻¹), diag_inv_mul g hg, Matrix.one_mul]

theorem dag_of_symm (g : n → ℝ) (hg : ∀ i, g i ≠ 0) (M : Matrix n n ℝ)
    (h : diagonal g * M = Mᵀ * diagonal g) : dag g M = M := by
  rw [dag, Matrix.mul_assoc, ← h, ← Matrix.mul_assoc, diagonal_mul_diagonal]
  have : (fun i => g⁻¹ i * g i) = fun _ => (1 : ℝ) := by funext i; simp [hg i]
  rw [this, diagonal_one, Matrix.one_mul]

/-- **The reversed word is the star of the word.** -/
theorem word_dag (g : n → ℝ) (hg : ∀ i, g i ≠ 0) (l : List (Matrix n n ℝ))
    (h : ∀ M ∈ l, diagonal g * M = Mᵀ * diagonal g) : l.reverse.prod = dag g l.prod := by
  induction l with
  | nil => simp [dag_one g hg]
  | cons a l ih =>
    rw [List.reverse_cons, List.prod_append, ih (fun M hM => h M (List.mem_cons_of_mem a hM)),
      List.prod_singleton, List.prod_cons, dag_mul g hg,
      dag_of_symm g hg a (h a List.mem_cons_self)]

theorem trace_mul_dag (g : n → ℝ) (hg : ∀ i, g i ≠ 0) (X : Matrix n n ℝ) :
    (X * dag g X).trace = ∑ i, ∑ j, X i j ^ 2 * g i / g j := by
  have hM : ∀ k i, dag g X k i = (g k)⁻¹ * X i k * g i := by
    intro k i; simp [dag, mul_diagonal, diagonal_mul]
  simp only [trace, diag, mul_apply, hM]
  refine Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => ?_
  ring

theorem trace_mul_dag_nonneg (g : n → ℝ) (hg : ∀ i, 0 < g i) (X : Matrix n n ℝ) :
    0 ≤ (X * dag g X).trace := by
  rw [trace_mul_dag g (fun i => (hg i).ne')]
  exact Finset.sum_nonneg fun i _ => Finset.sum_nonneg fun j _ =>
    div_nonneg (mul_nonneg (sq_nonneg _) (hg i).le) (hg j).le

theorem trace_mul_dag_pos (g : n → ℝ) (hg : ∀ i, 0 < g i) (X : Matrix n n ℝ) (hX : X ≠ 0) :
    0 < (X * dag g X).trace := by
  rw [trace_mul_dag g (fun i => (hg i).ne')]
  obtain ⟨i, j, hij⟩ : ∃ i j, X i j ≠ 0 := by
    by_contra hc; push_neg at hc; exact hX (Matrix.ext hc)
  have term : ∀ i' j', 0 ≤ X i' j' ^ 2 * g i' / g j' := fun i' j' =>
    div_nonneg (mul_nonneg (sq_nonneg _) (hg i').le) (hg j').le
  have h1 : X i j ^ 2 * g i / g j ≤ ∑ j', X i j' ^ 2 * g i / g j' :=
    Finset.single_le_sum (f := fun j' => X i j' ^ 2 * g i / g j') (fun _ _ => term _ _)
      (Finset.mem_univ j)
  have h2 : ∑ j', X i j' ^ 2 * g i / g j' ≤ ∑ i', ∑ j', X i' j' ^ 2 * g i' / g j' :=
    Finset.single_le_sum (f := fun i' => ∑ j', X i' j' ^ 2 * g i' / g j')
      (fun _ _ => Finset.sum_nonneg fun _ _ => term _ _) (Finset.mem_univ i)
  have h0 : 0 < X i j ^ 2 * g i / g j := by
    have := hg i; have := hg j; positivity
  linarith

/-! ## The seminormal blocks on `main` -/

open QOU.SchurWeyl QOU.SchurWeyl.Seminormal QOU.Mathlib in
/-- **Every word times its star has positive trace in a seminormal block**, given a positive
symmetrizer of the generators. -/
theorem seminormal_word_pos {μ : YoungDiagram} (q : ℝ)
    (g : StandardYoungTableau μ → ℝ) (hg : ∀ T, 0 < g T)
    (l : List (Matrix (StandardYoungTableau μ) (StandardYoungTableau μ) ℝ))
    (hgen : ∀ M ∈ l, ∃ k hk hkn, M = SeminormalRep.genMat q k hk hkn)
    (hsym : ∀ k hk hkn, diagonal g * SeminormalRep.genMat (μ := μ) q k hk hkn =
      (SeminormalRep.genMat q k hk hkn)ᵀ * diagonal g)
    (hne : l.prod ≠ 0) : 0 < (l.prod * l.reverse.prod).trace := by
  rw [word_dag g (fun T => (hg T).ne') l (fun M hM => by
    obtain ⟨k, hk, hkn, rfl⟩ := hgen M hM; exact hsym k hk hkn)]
  exact trace_mul_dag_pos g hg _ hne

open QOU.SchurWeyl.Seminormal in
/-- **The pair factor is positive.** `1 + a(−n) a(n) = (X − q²)(X q² − 1) / (q² (X − 1)²)` with
`X = q^{2n} > q²`. -/
theorem pair_factor_pos (q : ℝ) (hq : 1 < q) (m : ℕ) (hm : 2 ≤ m) :
    0 < 1 + seminormalParam q (-(m : ℤ)) * seminormalParam q (m : ℤ) := by
  have hq0 : 0 < q := by linarith
  set X : ℝ := q ^ (2 * m) with hXdef
  have e1 : q ^ (-2 * -(m : ℤ)) = X := by
    rw [show (-2 * -(m : ℤ)) = ((2 * m : ℕ) : ℤ) by push_cast; ring, zpow_natCast]
  have e2 : q ^ (-2 * (m : ℤ)) = X⁻¹ := by
    rw [show (-2 * (m : ℤ)) = -((2 * m : ℕ) : ℤ) by push_cast; ring, zpow_neg, zpow_natCast]
  have hq2 : 1 < q ^ 2 := by nlinarith
  have hX : q ^ 4 ≤ X := pow_le_pow_right₀ hq.le (by omega)
  have hq4 : q ^ 2 < q ^ 4 := by nlinarith
  have hX1 : 1 < X := by linarith
  have hXq : q ^ 2 < X := by linarith
  simp only [seminormalParam_eq_div, e1, e2]
  have hX0 : X ≠ 0 := by positivity
  have hXm : X - 1 ≠ 0 := by linarith
  have h1X : 1 - X ≠ 0 := by linarith
  have h1Xi : 1 - X⁻¹ ≠ 0 := by
    have : X⁻¹ < 1 := inv_lt_one_of_one_lt₀ hX1
    linarith
  have key : 1 + (q - q⁻¹) / (1 - X) * ((q - q⁻¹) / (1 - X⁻¹)) =
      (X - q ^ 2) * (X * q ^ 2 - 1) / (q ^ 2 * (X - 1) ^ 2) := by
    have ha := mul_inv_cancel₀ h1X
    have hb := mul_inv_cancel₀ h1Xi
    have hXi := mul_inv_cancel₀ hX0
    have hqi := mul_inv_cancel₀ hq0.ne'
    rw [eq_div_iff (mul_ne_zero (pow_ne_zero 2 hq0.ne') (pow_ne_zero 2 hXm)), div_eq_mul_inv,
      div_eq_mul_inv]
    generalize (1 - X)⁻¹ = a at ha ⊢
    generalize (1 - X⁻¹)⁻¹ = b at hb ⊢
    have h1 : q * (q - q⁻¹) = q ^ 2 - 1 := by linear_combination -hqi
    have h2 : (X - 1) * a = -1 := by linear_combination -ha
    have h3 : (X - 1) * b = X := by linear_combination X * hb + b * hXi
    linear_combination
      (q * (q - q⁻¹) + (q ^ 2 - 1)) * ((X - 1) * a) * ((X - 1) * b) * h1 +
        (q ^ 2 - 1) ^ 2 * ((X - 1) * b) * h2 - (q ^ 2 - 1) ^ 2 * h3
  rw [key]
  have : 0 < X * q ^ 2 - 1 := by nlinarith
  have : 0 < X - q ^ 2 := by linarith
  positivity

end QOU.Brings.SeminormalHermitian
