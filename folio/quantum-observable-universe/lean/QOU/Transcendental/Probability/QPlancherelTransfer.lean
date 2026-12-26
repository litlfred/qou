import QOU.Transcendental.Probability.QPlancherelDefect

/-!
# From words to diagrams

Let `f` be a function of a diagram and `g` a function of a word with
`‖f(λ(w)) - g(w)‖ ≤ C · defect(w)`. If the word means of `g` tend to `L` as the alphabet grows, then
the mean of `f` under `M_{n,q}` differs from `L` by at most `C · defectMean q n`.

Archimedean step: T3 norm_sum_qPlancherel_sub_le

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset Filter Topology QOU.Mathlib Schensted
open QOU.QBeta.WenzlWeight (nPart)

namespace QOU.QPlancherelProcess

/-- The defect of a word: the sum of its letters minus `b(λ)`. -/
noncomputable def defect {n m : ℕ} (w : Fin n → Fin m) : ℝ :=
  ((letters w).sum : ℝ) - nPart (wordShape w).1

theorem sum_words_defect_le {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (n m : ℕ) :
    ∑ w : Fin n → Fin m, wordWeight q w * defect w ≤
      n * (q / (1 - q)) - ∑ w : Fin n → Fin m, wordWeight q w • (nPart (wordShape w).1 : ℝ) := by
  simp only [defect, mul_sub, sum_sub_distrib, smul_eq_mul]
  exact sub_le_sub_right (sum_words_sum_le h0 h1 n m) _

theorem tendsto_defect_bound {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (n : ℕ) :
    Tendsto (fun m => n * (q / (1 - q)) -
      ∑ w : Fin n → Fin m, wordWeight q w • (nPart (wordShape w).1 : ℝ)) atTop
        (𝓝 (defectMean q n)) :=
  (tendsto_sum_words h0 h1 fun μ : Level n => (nPart μ.1 : ℝ)).const_sub _

/-- **From words to diagrams.** -/
-- Ref: [feray-meliot2012] Theorem 1
theorem norm_sum_qPlancherel_sub_le {q : ℝ} (h0 : 0 < q) (h1 : q < 1) {E : Type*}
    [NormedAddCommGroup E] [NormedSpace ℝ E] {n : ℕ} (f : Level n → E)
    (g : (m : ℕ) → (Fin n → Fin m) → E) {C : ℝ} (hC : 0 ≤ C)
    (hfg : ∀ m w, ‖f (wordShape w) - g m w‖ ≤ C * defect w) {L : E}
    (hL : Tendsto (fun m => ∑ w, wordWeight q w • g m w) atTop (𝓝 L)) :
    ‖∑ μ : Level n, qPlancherel q μ.1 • f μ - L‖ ≤ C * defectMean q n := by
  refine le_of_tendsto_of_tendsto' ((tendsto_sum_words h0 h1 f).sub hL).norm
    ((tendsto_defect_bound h0 h1 n).const_mul C) fun m => ?_
  refine le_trans ?_ (mul_le_mul_of_nonneg_left (sum_words_defect_le h0 h1 n m) hC)
  rw [← sum_sub_distrib, mul_sum]
  refine (norm_sum_le _ _).trans (sum_le_sum fun w _ => ?_)
  have hw := wordWeight_nonneg h0 h1 w
  rw [← smul_sub, norm_smul, Real.norm_of_nonneg hw]
  exact (mul_le_mul_of_nonneg_left (hfg m w) hw).trans (le_of_eq (by ring))

end QOU.QPlancherelProcess
