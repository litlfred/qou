import QOU.Transcendental.BraidKnotOctonion.KashaevWindowAssembly
import BraidKnotOctonion.KashaevWindowIndex
import QOU.Transcendental.MathlibExt.GaussianWindowSumReal
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowSum
import QOU.Transcendental.BraidKnotOctonion.KashaevWindowSum.SumKashaevProdWindowSandwich

/-!
# `KashaevWindowAssembly`, step 2 of 2: `abs_sum_kashaevProd_window_sub_model_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevWindowAssembly` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_sum_kashaevProd_window_sub_model_le
-/


namespace QOU.Knot.FigureEightVolume

open Real MathlibExt


/-- **The assembly.**  The Kashaev window sum against the Gaussian closed form,
with every error explicit. -/
theorem abs_sum_kashaevProd_window_sub_model_le {N k W : ℕ} (hkN : k < N)
    (hW : W ≤ k) {a L B : ℝ} (ha : 0 < a)
    (hs : ∀ k' ∈ Finset.Icc (k - W) (k + W), k' < N)
    (h : ∀ k' ∈ Finset.Icc (k - W) (k + W),
      |(Real.log (kashaevProd N k') - Real.log (kashaevProd N k))
        - (-a * ((k' : ℝ) - (k : ℝ)) ^ 2 + 2 * L * ((k' : ℝ) - (k : ℝ)))| ≤ B) :
    |(∑ k' ∈ Finset.Icc (k - W) (k + W), kashaevProd N k')
        - kashaevProd N k * (Real.exp (L ^ 2 / a) * Real.sqrt (π / a))|
      ≤ kashaevProd N k
        * ((Real.exp B - 1)
             * (Real.exp (L ^ 2 / a) * Real.sqrt (π / a) + gaussWindowErr a L W)
           + gaussWindowErr a L W) := by
  have hpos := kashaevProd_pos hkN
  -- the window is nonempty, so `B` really does bound something
  have hkmem : k ∈ Finset.Icc (k - W) (k + W) := by
    rw [Finset.mem_Icc]; omega
  have hBnn : 0 ≤ B := le_trans (abs_nonneg _) (h k hkmem)
  have hexpB : (1 : ℝ) ≤ Real.exp B := Real.one_le_exp hBnn
  -- step 11: the window sum against the model sum
  have h11 := sum_kashaevProd_window_sandwich hkN (Finset.Icc (k - W) (k + W)) hs h
  -- step 14: the model sum, reindexed and evaluated
  have hre := sum_window_model_eq hW a L
  have hE : |(∑ k' ∈ Finset.Icc (k - W) (k + W),
        Real.exp (-a * ((k' : ℝ) - (k : ℝ)) ^ 2 + 2 * L * ((k' : ℝ) - (k : ℝ))))
      - Real.exp (L ^ 2 / a) * Real.sqrt (π / a)| ≤ gaussWindowErr a L W := by
    rw [hre]
    exact _root_.MathlibExt.abs_sum_Icc_tilted_sub_le ha W
  have hSnn : (0 : ℝ) ≤ ∑ k' ∈ Finset.Icc (k - W) (k + W),
      Real.exp (-a * ((k' : ℝ) - (k : ℝ)) ^ 2 + 2 * L * ((k' : ℝ) - (k : ℝ))) :=
    Finset.sum_nonneg fun _ _ => (Real.exp_pos _).le
  have hEd := abs_le.mp hE
  -- `S ≤ M + E`
  have hSle : (∑ k' ∈ Finset.Icc (k - W) (k + W),
        Real.exp (-a * ((k' : ℝ) - (k : ℝ)) ^ 2 + 2 * L * ((k' : ℝ) - (k : ℝ))))
      ≤ Real.exp (L ^ 2 / a) * Real.sqrt (π / a) + gaussWindowErr a L W := by
    linarith [hEd.2]
  -- split off the model discrepancy
  have hsplit : (∑ k' ∈ Finset.Icc (k - W) (k + W), kashaevProd N k')
        - kashaevProd N k * (Real.exp (L ^ 2 / a) * Real.sqrt (π / a))
      = ((∑ k' ∈ Finset.Icc (k - W) (k + W), kashaevProd N k')
          - kashaevProd N k * ∑ k' ∈ Finset.Icc (k - W) (k + W),
              Real.exp (-a * ((k' : ℝ) - (k : ℝ)) ^ 2
                        + 2 * L * ((k' : ℝ) - (k : ℝ))))
        + kashaevProd N k
          * ((∑ k' ∈ Finset.Icc (k - W) (k + W),
                Real.exp (-a * ((k' : ℝ) - (k : ℝ)) ^ 2
                          + 2 * L * ((k' : ℝ) - (k : ℝ))))
             - Real.exp (L ^ 2 / a) * Real.sqrt (π / a)) := by ring
  rw [hsplit]
  refine le_trans (abs_add_le _ _) ?_
  have hsecond : |kashaevProd N k
        * ((∑ k' ∈ Finset.Icc (k - W) (k + W),
              Real.exp (-a * ((k' : ℝ) - (k : ℝ)) ^ 2
                        + 2 * L * ((k' : ℝ) - (k : ℝ))))
           - Real.exp (L ^ 2 / a) * Real.sqrt (π / a))|
      ≤ kashaevProd N k * gaussWindowErr a L W := by
    rw [abs_mul, abs_of_pos hpos]
    exact mul_le_mul_of_nonneg_left hE hpos.le
  -- and the first term, enlarged from `S` to `M + E`
  have hfirst : kashaevProd N k * (Real.exp B - 1)
        * (∑ k' ∈ Finset.Icc (k - W) (k + W),
            Real.exp (-a * ((k' : ℝ) - (k : ℝ)) ^ 2
                      + 2 * L * ((k' : ℝ) - (k : ℝ))))
      ≤ kashaevProd N k * (Real.exp B - 1)
        * (Real.exp (L ^ 2 / a) * Real.sqrt (π / a) + gaussWindowErr a L W) := by
    refine mul_le_mul_of_nonneg_left hSle ?_
    have : (0 : ℝ) ≤ Real.exp B - 1 := by linarith
    positivity
  linarith [h11, hsecond, hfirst]


end QOU.Knot.FigureEightVolume
