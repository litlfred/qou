import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.ExpNegLeOneDiv

/-!
# `KashaevTailBound`, step 20 of 22: `max_one_kashaevProd_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 max_one_kashaevProd_le
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- The endpoint value that dominates the below-window region, against the
peak: `max 1 g_w ≤ g_{k*}·(1/N² + √3N/(πD(D−1)))`, `D = k*−w`. -/
theorem max_one_kashaevProd_le {N w : ℕ} (hN : 6 ≤ N)
    (hw1 : 6 * w ≤ 5 * N) (hw2 : 2 * N ≤ 3 * w) (hwk : w ≤ 5 * N / 6)
    (hD : 2 ≤ 5 * N / 6 - w) :
    max 1 (kashaevProd N w)
      ≤ kashaevProd N (5 * N / 6) / (N : ℝ) ^ 2
        + kashaevProd N (5 * N / 6)
          * (Real.sqrt 3 * (N : ℝ)
             / (π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1))) := by
  have hN0 : N ≠ 0 := by omega
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN0
  have hs3 : (0 : ℝ) < Real.sqrt 3 := Real.sqrt_pos.mpr (by norm_num)
  have hbk : 6 * (5 * N / 6) ≤ 5 * N := by
    have hd := Nat.div_add_mod (5 * N) 6
    omega
  have hDR : (2 : ℝ) ≤ ((5 * N / 6 - w : ℕ) : ℝ) := by exact_mod_cast hD
  have hxpos : (0 : ℝ) < π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)
      / (Real.sqrt 3 * (N : ℝ)) := by
    have h1 : (0 : ℝ) < ((5 * N / 6 - w : ℕ) : ℝ) := by linarith
    have h2 : (0 : ℝ) < ((5 * N / 6 - w : ℕ) : ℝ) - 1 := by linarith
    positivity
  have hgw : kashaevProd N w
      ≤ kashaevProd N (5 * N / 6)
        * Real.exp (-(π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)
            / (Real.sqrt 3 * (N : ℝ)))) := by
    have h := kashaevProd_left_tail (N := N) (b := 5 * N / 6) hN0 hbk
      (5 * N / 6 - w) (by omega) (by omega)
    rwa [show 5 * N / 6 - (5 * N / 6 - w) = w from by omega] at h
  have hgw' : kashaevProd N w
      ≤ kashaevProd N (5 * N / 6)
        * (Real.sqrt 3 * (N : ℝ)
           / (π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1))) := by
    refine le_trans hgw (mul_le_mul_of_nonneg_left ?_ (kashaevProd_nonneg N _))
    refine le_trans (exp_neg_le_one_div hxpos) (le_of_eq ?_)
    field_simp
  have hone : (1 : ℝ) ≤ kashaevProd N (5 * N / 6) / (N : ℝ) ^ 2 := by
    rw [le_div_iff₀ (by positivity)]
    simpa using sq_le_kashaevProd_argmax hN
  have hsecond : (0 : ℝ) ≤ kashaevProd N (5 * N / 6)
      * (Real.sqrt 3 * (N : ℝ)
         / (π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1))) := by
    have h1 : (0 : ℝ) < ((5 * N / 6 - w : ℕ) : ℝ) := by linarith
    have h2 : (0 : ℝ) < ((5 * N / 6 - w : ℕ) : ℝ) - 1 := by linarith
    have h3 : (0 : ℝ) ≤ Real.sqrt 3 * (N : ℝ)
        / (π * ((5 * N / 6 - w : ℕ) : ℝ) * (((5 * N / 6 - w : ℕ) : ℝ) - 1)) := by
      positivity
    exact mul_nonneg (kashaevProd_nonneg N _) h3
  have hfirst : (0 : ℝ) ≤ kashaevProd N (5 * N / 6) / (N : ℝ) ^ 2 := by
    have := kashaevProd_nonneg N (5 * N / 6)
    positivity
  refine max_le ?_ ?_
  · linarith [hone, hsecond]
  · linarith [hgw', hfirst]

end QOU.Knot.FigureEightVolume
