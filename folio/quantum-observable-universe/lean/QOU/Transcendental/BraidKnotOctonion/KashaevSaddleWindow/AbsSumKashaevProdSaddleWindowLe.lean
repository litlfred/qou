import QOU.Transcendental.BraidKnotOctonion.KashaevSaddleWindow.AngleMemWindow
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowAssembly

/-!
# `KashaevSaddleWindow`, step 3 of 3: `abs_sum_kashaevProd_saddle_window_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevSaddleWindow` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_sum_kashaevProd_saddle_window_le
-/


namespace QOU.Knot.FigureEightVolume

open Real _root_.MathlibExt


/-- **The Kashaev window against the Gaussian closed form.**

The hypotheses are exactly what a caller can check: the window's angular range
sits inside `(0, π)`, `1/sin²` and `|cot|` are bounded there, and `B` dominates
step 10's per-pair bound. -/
theorem abs_sum_kashaevProd_saddle_window_le {N k W : ℕ} (hkN : k < N)
    (hN4 : 4 ≤ N) (hW : W ≤ k) (hk1 : 1 ≤ k - W) (hkWN : k + W < N)
    (hlo : π / 2 < (k : ℝ) * π / N) (hhi : (k : ℝ) * π / N < π)
    {M K B : ℝ}
    (hmem : ∀ x ∈ Set.Icc (((k - W : ℕ) : ℝ) * π / N) (((k + W : ℕ) : ℝ) * π / N),
        0 < x ∧ x < π)
    (hM : ∀ x ∈ Set.Icc (((k - W : ℕ) : ℝ) * π / N) (((k + W : ℕ) : ℝ) * π / N),
        1 / Real.sin x ^ 2 ≤ M)
    (hK : ∀ x ∈ Set.Icc (((k - W : ℕ) : ℝ) * π / N) (((k + W : ℕ) : ℝ) * π / N),
        |Real.cos x / Real.sin x| ≤ K)
    (hB : ∀ k' ∈ Finset.Icc (k - W) (k + W),
        logKashaevErr N k + logKashaevErr N k'
          + M * π ^ 2 * |(k' : ℝ) - (k : ℝ)| ^ 3 / (3 * (N : ℝ) ^ 2)
          + K * π * |(k' : ℝ) - (k : ℝ)| / (N : ℝ)
          + M * π ^ 2 * |(k' : ℝ) - (k : ℝ)| / (6 * (N : ℝ) ^ 2) ≤ B) :
    |(∑ k' ∈ Finset.Icc (k - W) (k + W), kashaevProd N k')
        - kashaevProd N k
          * (Real.exp (kashaevTilt N k ^ 2 / kashaevGaussCoeff N k)
             * Real.sqrt (π / kashaevGaussCoeff N k))|
      ≤ kashaevProd N k
        * ((Real.exp B - 1)
             * (Real.exp (kashaevTilt N k ^ 2 / kashaevGaussCoeff N k)
                  * Real.sqrt (π / kashaevGaussCoeff N k)
                + gaussWindowErr (kashaevGaussCoeff N k) (kashaevTilt N k) W)
           + gaussWindowErr (kashaevGaussCoeff N k) (kashaevTilt N k) W) := by
  have hpi := Real.pi_pos
  have hNz : 0 < N := by omega
  have hNpos : (0 : ℝ) < N := by exact_mod_cast hNz
  have ha := kashaevGaussCoeff_pos hNz hlo hhi
  have hkmem : k ∈ Finset.Icc (k - W) (k + W) := by
    rw [Finset.mem_Icc]; omega
  have hs : ∀ k' ∈ Finset.Icc (k - W) (k + W), k' < N := by
    intro k' hk'
    rw [Finset.mem_Icc] at hk'
    omega
  -- the per-index hypothesis the assembly wants, from step 10
  have hh : ∀ k' ∈ Finset.Icc (k - W) (k + W),
      |(Real.log (kashaevProd N k') - Real.log (kashaevProd N k))
        - (-(kashaevGaussCoeff N k) * ((k' : ℝ) - (k : ℝ)) ^ 2
           + 2 * kashaevTilt N k * ((k' : ℝ) - (k : ℝ)))| ≤ B := by
    intro k' hk'
    have hk'mem := Finset.mem_Icc.mp hk'
    have hsub := Set.uIcc_subset_Icc (angle_mem_window (W := W) hNz hkmem)
      (angle_mem_window (W := W) hNz hk')
    have hmem' : ∀ x ∈ Set.uIcc ((k : ℝ) * π / N) ((k' : ℝ) * π / N),
        0 < x ∧ x < π := fun x hx => hmem x (hsub hx)
    have hM' : ∀ x ∈ Set.uIcc ((k : ℝ) * π / N) ((k' : ℝ) * π / N),
        1 / Real.sin x ^ 2 ≤ M := fun x hx => hM x (hsub hx)
    have hK' : ∀ x ∈ Set.uIcc ((k : ℝ) * π / N) ((k' : ℝ) * π / N),
        |Real.cos x / Real.sin x| ≤ K := fun x hx => hK x (hsub hx)
    have h10 := abs_log_kashaevProd_ratio_gaussian (by omega : 1 ≤ k) hkN
      (by omega : 1 ≤ k') (hs k' hk') hN4 hmem' hM' hK'
    -- the two ways of writing the target agree
    have htarget : -(kashaevGaussCoeff N k) * ((k' : ℝ) - (k : ℝ)) ^ 2
          + 2 * kashaevTilt N k * ((k' : ℝ) - (k : ℝ))
        = 2 * ((k' : ℝ) - (k : ℝ)) * Real.log (2 * Real.sin ((k : ℝ) * π / N))
          + (π * ((k' : ℝ) - (k : ℝ)) ^ 2 / (N : ℝ))
            * (Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N)) := by
      unfold kashaevGaussCoeff kashaevTilt
      field_simp
      ring
    rw [htarget]
    exact le_trans h10 (hB k' hk')
  exact abs_sum_kashaevProd_window_sub_model_le hkN hW ha hs hh


end QOU.Knot.FigureEightVolume
