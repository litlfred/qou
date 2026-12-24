import QOU.Core.KerovTransitionFormula
import Mathlib.LinearAlgebra.Lagrange

/-!
# The corners of a Young diagram and the second difference over its cells

Let `x₁ < … < x_n` be the contents of the addable cells of a Young diagram `μ`, the local minima of its
rotated boundary, and `y₁ < … < y_{n-1}` the contents of the removable cells, the local maxima. For every
function `f` from the integers to an abelian group

`Σ f(x_k) - Σ f(y_k) = f(0) + Σ_{cells} (f(c + 1) - 2 f(c) + f(c - 1))`,

where `c` is the content of the cell (`sum_minima_sub_sum_maxima`). In a row the sum over the cells
telescopes to its two ends, and the ends of the rows are the corners; ends that belong to rows of equal
length cancel.

Two consequences, for `f = 1` and by interpolation at the `x_k`:

* there is one minimum more than there are maxima (`card_minima`);
* `Σ_k w_k ∏_{j ≠ k} (X - x_j) = ∏ (X - y_j)` for Kerov's weights `w_k` (`sum_transitionWeight_mul_prod`),
  which is the partial fraction expansion of `∏ (z - y_j) / ∏ (z - x_j)`. Its leading coefficient says
  that the weights have sum `1` (`sum_transitionWeight`).

-- Ref: [biane2001] §1.1 (arXiv math/0006111v2)
-/

set_option autoImplicit false

namespace QOU.Observations.BianeConcentration

open Finset Polynomial QOU.Mathlib QOU.BraidKnot QOU.BraidKnot.HookProductRatio

variable (μ : YoungDiagram)

section Difference

variable {G : Type*} [AddCommGroup G] (f : ℤ → G)

/-- The second difference over a row of `L` cells whose first cell has content `-i`. -/
theorem sum_row_second_difference (i L : ℕ) :
    ∑ j ∈ range L, (f ((j : ℤ) - i + 1) - (2 : ℤ) • f ((j : ℤ) - i) + f ((j : ℤ) - i - 1)) =
      f ((L : ℤ) - i) - f ((L : ℤ) - i - 1) - (f (-(i : ℤ)) - f (-(i : ℤ) - 1)) := by
  induction L with
  | zero => simp
  | succ L ih =>
    rw [sum_range_succ, ih, show ((L + 1 : ℕ) : ℤ) - i = (L : ℤ) - i + 1 by push_cast; ring,
      show (L : ℤ) - i + 1 - 1 = (L : ℤ) - i by ring]
    abel

/-- A sum over the cells, row by row. -/
theorem sum_cells_eq {K : ℕ} (hK : μ.colLen 0 < K) (g : ℕ × ℕ → G) :
    ∑ c ∈ μ.cells, g c = ∑ i ∈ range K, ∑ j ∈ range (μ.rowLen i), g (i, j) := by
  refine sum_finset_product _ _ _ fun p => ?_
  obtain ⟨i, j⟩ := p
  rw [YoungDiagram.mem_cells, YoungDiagram.mem_iff_lt_rowLen, mem_range, mem_range]
  refine ⟨fun h => ⟨?_, h⟩, fun h => h.2⟩
  have := (rowLen_pos_iff μ i).1 (by omega)
  omega

/-- **Corners and cells.** The sum of `f` over the local minima minus its sum over the local maxima is
`f 0` plus the second difference of `f` over the contents of the cells. -/
theorem sum_minima_sub_sum_maxima :
    ∑ x ∈ minima μ, f x - ∑ y ∈ maxima μ, f y =
      f 0 + ∑ c ∈ μ.cells, (f (content c + 1) - (2 : ℤ) • f (content c) + f (content c - 1)) := by
  set K := μ.colLen 0 + 1 with hKdef
  have hK : μ.colLen 0 < K := by omega
  have h1 : ∑ x ∈ minima μ, f x - (f (-(K : ℤ)) + ∑ y ∈ maxima μ, f y) =
      ∑ i ∈ range K, (f (shifted μ i) - f (shifted μ i - 1)) := by
    rw [← sum_insert (neg_notMem_maxima μ hK), minima_eq μ hK, insert_maxima_eq μ hK, sum_sub_distrib,
      ← sum_image (f := f) (g := shifted μ) fun i _ j _ h => shifted_injective μ h,
      ← sum_image (f := f) (g := fun j => shifted μ j - 1)
        fun i _ j _ h => shifted_injective μ (by simpa using h)]
    exact sum_sdiff_sub_sum_sdiff ..
  have h2 : ∑ c ∈ μ.cells, (f (content c + 1) - (2 : ℤ) • f (content c) + f (content c - 1)) =
      ∑ i ∈ range K, (f (shifted μ i) - f (shifted μ i - 1)) -
        ∑ i ∈ range K, (f (-(i : ℤ)) - f (-(i : ℤ) - 1)) := by
    rw [sum_cells_eq μ hK, ← sum_sub_distrib]
    exact sum_congr rfl fun i _ => sum_row_second_difference f i (μ.rowLen i)
  have h3 : ∑ i ∈ range K, (f (-(i : ℤ)) - f (-(i : ℤ) - 1)) = f 0 - f (-(K : ℤ)) := by
    have := sum_range_sub' (fun i : ℕ => f (-(i : ℤ))) K
    simp only [Nat.cast_zero, neg_zero] at this
    rw [← this]
    refine sum_congr rfl fun i _ => ?_
    rw [show (-((i + 1 : ℕ) : ℤ)) = -(i : ℤ) - 1 by push_cast; ring]
  rw [h2, h3, ← h1]
  abel

end Difference

/-- There is one local minimum more than there are local maxima. -/
theorem card_minima : (minima μ).card = (maxima μ).card + 1 := by
  have h := sum_minima_sub_sum_maxima μ (fun _ => (1 : ℤ))
  simp only [sum_const, smul_eq_mul, mul_one] at h
  norm_num at h
  omega

/-- The numerator and the denominator of Kerov's rational function have no common zero. -/
theorem minima_disjoint_maxima : Disjoint (minima μ) (maxima μ) := by
  have hK : μ.colLen 0 < μ.colLen 0 + 1 := by omega
  rw [minima_eq μ hK]
  refine disjoint_left.2 fun x hx hy => ?_
  have h := mem_insert_of_mem (b := -((μ.colLen 0 + 1 : ℕ) : ℤ)) hy
  rw [insert_maxima_eq μ hK] at h
  exact (mem_sdiff.1 h).2 (mem_sdiff.1 hx).1

/-- **Partial fractions, with the denominators cleared.** -/
theorem sum_transitionWeight_mul_prod :
    ∑ x ∈ minima μ, C (transitionWeight μ x) * ∏ x' ∈ (minima μ).erase x, (X - C (x' : ℝ)) =
      ∏ y ∈ maxima μ, (X - C (y : ℝ)) := by
  have hinj : Set.InjOn (fun x : ℤ => (x : ℝ)) (minima μ) := Int.cast_injective.injOn
  have hcard := card_minima μ
  refine Polynomial.eq_of_degrees_lt_of_eval_index_eq _ hinj ?_ ?_ fun x hx => ?_
  · refine lt_of_le_of_lt (degree_sum_le _ _) ((Finset.sup_lt_iff (WithBot.bot_lt_coe _)).2 fun x hx => ?_)
    refine lt_of_le_of_lt ((degree_mul_le _ _).trans (add_le_of_nonpos_left degree_C_le)) ?_
    rw [degree_prod_of_monic _ _ fun i _ => monic_X_sub_C _]
    simp only [degree_X_sub_C, sum_const, card_erase_of_mem hx, nsmul_eq_mul, mul_one]
    exact_mod_cast (by omega : (minima μ).card - 1 < (minima μ).card)
  · rw [degree_prod_of_monic _ _ fun i _ => monic_X_sub_C _]
    simp only [degree_X_sub_C, sum_const, nsmul_eq_mul, mul_one]
    exact_mod_cast (by omega : (maxima μ).card < (minima μ).card)
  · rw [eval_finset_sum, Finset.sum_eq_single x]
    · have hne : ∏ x' ∈ (minima μ).erase x, ((x : ℝ) - x') ≠ 0 := prod_ne_zero_iff.2 fun x' hx' => by
        rw [sub_ne_zero]; exact_mod_cast (ne_of_mem_erase hx').symm
      simp only [eval_mul, eval_C, eval_prod, eval_sub, eval_X]
      rw [transitionWeight, div_mul_cancel₀ _ hne]
    · intro x' _ hne
      rw [eval_mul, eval_prod, Finset.prod_eq_zero (mem_erase.2 ⟨hne.symm, hx⟩) (by simp), mul_zero]
    · exact fun h => absurd hx h

/-- Kerov's weights have sum `1`. -/
theorem sum_transitionWeight : ∑ x ∈ minima μ, transitionWeight μ x = 1 := by
  have h := congrArg (fun p : ℝ[X] => p.coeff (maxima μ).card) (sum_transitionWeight_mul_prod μ)
  simp only [finset_sum_coeff, coeff_C_mul] at h
  have hm : ∀ s : Finset ℤ, (∏ x ∈ s, (X - C (x : ℝ))).coeff s.card = 1 := fun s => by
    have h1 : (∏ x ∈ s, (X - C (x : ℝ))).Monic := monic_prod_of_monic _ _ fun i _ => monic_X_sub_C _
    have h2 : (∏ x ∈ s, (X - C (x : ℝ))).natDegree = s.card := by
      rw [natDegree_prod_of_monic _ _ fun i _ => monic_X_sub_C _]
      simp only [natDegree_X_sub_C, sum_const, smul_eq_mul, mul_one]
    rw [← h2]; exact h1
  rw [hm, sum_congr rfl fun x hx => ?_] at h
  · exact h
  · rw [show (maxima μ).card = ((minima μ).erase x).card by
      rw [card_erase_of_mem hx, card_minima]; omega, hm, mul_one]

/-- Kerov's weights are positive. -/
theorem transitionWeight_pos {x : ℤ} (hx : x ∈ minima μ) : 0 < transitionWeight μ x := by
  obtain ⟨s, hs, rfl⟩ := (mem_minima_iff μ x).1 hx
  have hf : ∀ ν : YoungDiagram, 0 < numSYT ν := fun ν => by
    have h := HookProductHLF.numSYT_mul_hookProduct ν
    exact Nat.pos_of_ne_zero (left_ne_zero_of_mul (h ▸ Nat.factorial_ne_zero ν.card))
  rw [transitionWeight_content μ hs]
  have h1 := hf μ
  have h2 := hf (addCell μ s hs)
  positivity

end QOU.Observations.BianeConcentration
