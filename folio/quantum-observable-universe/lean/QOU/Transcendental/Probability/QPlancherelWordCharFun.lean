import BraidKnotOctonion.QPlancherelRowVariance
import Mathlib.Analysis.SpecialFunctions.Exponential
import Mathlib.Analysis.SpecificLimits.Basic

/-!
# Word means of a product over the letters

As the alphabet grows, the word mean of `∏_j e^{i u(w_j) / r}` tends to the `n`-th power of the
mean over one letter, in which the letters `≥ k`, on which `u` is constant, are merged.

Archimedean step: T3 tendsto_words_exp

Reference: V. Féray, P.-L. Méliot, *Asymptotics of q-Plancherel measures*, arXiv 1001.2180v2.
-/

set_option autoImplicit false

open Finset Filter Topology QOU.Mathlib

namespace QOU.QPlancherelProcess

/-- The word means of a product over the letters, as the alphabet grows. -/
theorem tendsto_words_exp {q : ℝ} (h0 : 0 < q) (h1 : q < 1) (k : ℕ) (t : ℕ → ℝ) (n : ℕ) (r : ℝ) :
    Tendsto (fun m => ∑ w : Fin n → Fin m, wordWeight q w •
      Complex.exp (((∑ j, centred q k t (w j)) / r : ℝ) * Complex.I)) atTop
      (𝓝 ((∑ a ∈ range (k + 1), ((merged q k a : ℝ) : ℂ) *
        Complex.exp ((centred q k t a / r : ℝ) * Complex.I)) ^ n)) := by
  set F : ℕ → ℂ := fun a => Complex.exp ((centred q k t a / r : ℝ) * Complex.I) with hF
  have hw : ∀ m, ∑ w : Fin n → Fin m, wordWeight q w •
      Complex.exp (((∑ j, centred q k t (w j)) / r : ℝ) * Complex.I) =
        (∑ a ∈ range m, ((letterWeight q a : ℝ) : ℂ) * F a) ^ n := fun m => by
    rw [← Fin.sum_univ_eq_sum_range (fun a => ((letterWeight q a : ℝ) : ℂ) * F a) m,
      Fintype.sum_pow]
    refine sum_congr rfl fun w _ => ?_
    rw [prod_mul_distrib, wordWeight, Complex.real_smul, Complex.ofReal_prod, hF,
      ← Complex.exp_sum, sum_div, Complex.ofReal_sum, sum_mul]
  simp only [hw]
  refine Tendsto.pow ?_ n
  have hq : Tendsto (fun m : ℕ => ((q ^ m : ℝ) : ℂ)) atTop (𝓝 ((0 : ℝ) : ℂ)) :=
    (Complex.continuous_ofReal.tendsto 0).comp (tendsto_pow_atTop_nhds_zero_of_lt_one h0.le h1)
  have hs : ∑ a ∈ range (k + 1), ((merged q k a : ℝ) : ℂ) * F a =
      ∑ a ∈ range k, ((letterWeight q a : ℝ) : ℂ) * F a + (((q ^ k : ℝ) : ℂ) - (0 : ℝ)) * F k := by
    rw [sum_range_succ, merged, if_neg (lt_irrefl k), Complex.ofReal_zero, sub_zero]
    exact congrArg (· + _) (sum_congr rfl fun a ha => by rw [merged, if_pos (mem_range.mp ha)])
  rw [hs]
  refine (((hq.const_sub ((q ^ k : ℝ) : ℂ)).mul_const (F k)).const_add _).congr' ?_
  filter_upwards [eventually_ge_atTop k] with m hm
  have hc : ∑ a ∈ Ico k m, ((letterWeight q a : ℝ) : ℂ) * F a =
      ∑ a ∈ Ico k m, ((letterWeight q a : ℝ) : ℂ) * F k := sum_congr rfl fun a ha => by
    simp only [hF, centred, if_neg (not_lt.mpr (mem_Ico.mp ha).1), if_neg (lt_irrefl k)]
  have hi : ∑ a ∈ Ico k m, letterWeight q a = q ^ k - q ^ m := by
    rw [sum_Ico_eq_sub _ hm, sum_range_letterWeight, sum_range_letterWeight]
    ring
  rw [← sum_range_add_sum_Ico _ hm, hc, ← sum_mul, ← Complex.ofReal_sum, hi, Complex.ofReal_sub]

end QOU.QPlancherelProcess
