import QOU.Transcendental.MathlibExt.MultipleZetaEuler.HasSumTelescope
import QOU.Transcendental.MathlibExt.MultipleZetaReal
import QOU.Transcendental.MathlibExt.MultipleZetaReal.MzvTwoTwo

/-!
# `MultipleZetaEuler`, step 5 of 5: `mzv_two_one`

Split from `QOU.Transcendental.MathlibExt.MultipleZetaEuler` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 mzv_two_one
-/

namespace MZV
open Finset Filter Topology
open scoped ENNReal

/-- **Euler's identity** `ζ(2, 1) = ζ(3)`. -/
theorem mzv_two_one : mzv [2, 1] = mzv [3] := by
  set H : ℕ → ℝ := zetaTrunc [1] with hH
  set g : ℕ × ℕ → ℝ := fun p => 1 / (((p.1 : ℝ) + 1) * ((p.1 : ℝ) + p.2 + 2) ^ 2) with hg
  set f : ℕ × ℕ → ℝ :=
    fun p => 1 / (((p.1 : ℝ) + 1) * ((p.2 : ℝ) + 1) * ((p.1 : ℝ) + p.2 + 2)) with hf
  have h21 := hasSum_mzv_cons admissible_two_one
  have h3 := hasSum_mzv_cons (admissible_singleton (s := 3) (by norm_num))
  have Hnn : ∀ n, 0 ≤ H n := zetaTrunc_nonneg [1]
  have Z21 : ∑' n : ℕ, ENNReal.ofReal (1 / ((n : ℝ) + 1) ^ 2 * H n) =
      ENNReal.ofReal (mzv [2, 1]) := by
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun n => mul_nonneg (by positivity) (Hnn n))
      h21.summable, h21.tsum_eq]
  have Z3 : ∑' n : ℕ, ENNReal.ofReal (1 / ((n : ℝ) + 1) ^ 3 * zetaTrunc [] n) =
      ENNReal.ofReal (mzv [3]) := by
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun n => by simp; positivity) h3.summable, h3.tsum_eq]
  have S1 : ∑' p, ENNReal.ofReal (g p) = ENNReal.ofReal (mzv [2, 1]) := by
    rw [tsum_prod_eq_tsum_antidiagonal, ← Z21]
    have H0 : H 0 = 0 := by simp [hH]
    conv_rhs => rw [tsum_eq_zero_add' ENNReal.summable]
    rw [H0, mul_zero, ENNReal.ofReal_zero, zero_add]
    congr 1
    funext j
    rw [← ENNReal.ofReal_sum_of_nonneg (fun _ _ => by positivity)]
    congr 1
    rw [Nat.sum_antidiagonal_eq_sum_range_succ_mk, hH, zetaTrunc_one, mul_sum]
    apply sum_congr rfl
    intro k hk
    have hk' : k ≤ j := Nat.lt_succ_iff.mp (mem_range.mp hk)
    simp only [hg]
    push_cast [Nat.cast_sub hk']
    rw [show (k : ℝ) + ((j : ℝ) - k) + 2 = (j : ℝ) + 1 + 1 by ring]
    field_simp
  have S2 : ∑' p, ENNReal.ofReal (f p) =
      ENNReal.ofReal (mzv [2, 1]) + ENNReal.ofReal (mzv [2, 1]) := by
    have hfg : ∀ p, f p = g p + g p.swap := by
      intro p
      simp only [hf, hg, Prod.fst_swap, Prod.snd_swap]
      field_simp
      ring
    have hsw : ∑' p : ℕ × ℕ, ENNReal.ofReal (g p.swap) = ∑' p, ENNReal.ofReal (g p) :=
      (Equiv.prodComm ℕ ℕ).tsum_eq (fun p => ENNReal.ofReal (g p))
    simp_rw [hfg]
    rw [← S1]
    nth_rewrite 2 [← hsw]
    rw [← ENNReal.tsum_add]
    congr 1
    funext p
    exact ENNReal.ofReal_add (by simp only [hg]; positivity) (by simp only [hg]; positivity)
  have S3 : ∑' p, ENNReal.ofReal (f p) =
      ENNReal.ofReal (mzv [2, 1]) + ENNReal.ofReal (mzv [3]) := by
    rw [ENNReal.tsum_prod', ← Z21, ← Z3, ← ENNReal.tsum_add]
    congr 1
    funext n
    have ht : HasSum (fun k => f (n, k)) (H (n + 1) / ((n : ℝ) + 1) ^ 2) := hasSum_telescope n
    rw [← ENNReal.ofReal_tsum_of_nonneg (fun k => by simp only [hf]; positivity) ht.summable]
    rw [ht.tsum_eq, ← ENNReal.ofReal_add (mul_nonneg (by positivity) (Hnn n)) (by simp; positivity)]
    congr 1
    rw [hH, zetaTrunc_cons_succ]
    simp
    field_simp
  have key := S2.symm.trans S3
  rw [ENNReal.add_right_inj ENNReal.ofReal_ne_top,
    ENNReal.ofReal_eq_ofReal_iff (mzv_nonneg _) (mzv_nonneg _)] at key
  exact key

end MZV
