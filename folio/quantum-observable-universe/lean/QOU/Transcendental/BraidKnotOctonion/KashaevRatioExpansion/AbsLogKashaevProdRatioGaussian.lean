import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion.AbsCotSubLe
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion
import QOU.Transcendental.BraidKnotOctonion.KashaevPeakValue

/-!
# `KashaevRatioExpansion`, step 6 of 6: `abs_log_kashaevProd_ratio_gaussian`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_log_kashaevProd_ratio_gaussian
-/


namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


/-- **The ratio IS a tilted Gaussian.**  Everything but `2u·log(2 sin θ_k)`
(the tilt) and `(πu²/N)·cot θ_k` (the Gaussian) is bounded by terms that vanish
on `|u| ≲ √N`.

This is the statement the Laplace step needs: `g_{k'}/g_k` is
`e^{tilt + quadratic}` times `1 + o(1)`, with the `o(1)` uniform over the
window.  Compare `KashaevTailBound`, where the corresponding statements are
one-sided and carry different constants on the two sides — those can prove
`Θ(√N)` and cannot produce `c_σ`. -/
theorem abs_log_kashaevProd_ratio_gaussian {N k k' : ℕ} (hk : 1 ≤ k)
    (hkN : k < N) (hk' : 1 ≤ k') (hk'N : k' < N) (hN : 4 ≤ N) {M K : ℝ}
    (hmem : ∀ x ∈ Set.uIcc ((k : ℝ) * π / N) ((k' : ℝ) * π / N), 0 < x ∧ x < π)
    (hM : ∀ x ∈ Set.uIcc ((k : ℝ) * π / N) ((k' : ℝ) * π / N),
        1 / Real.sin x ^ 2 ≤ M)
    (hK : ∀ x ∈ Set.uIcc ((k : ℝ) * π / N) ((k' : ℝ) * π / N),
        |Real.cos x / Real.sin x| ≤ K) :
    |(Real.log (kashaevProd N k') - Real.log (kashaevProd N k))
        - (2 * ((k' : ℝ) - (k : ℝ)) * Real.log (2 * Real.sin ((k : ℝ) * π / N))
           + (π * ((k' : ℝ) - (k : ℝ)) ^ 2 / (N : ℝ))
             * (Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N)))|
      ≤ logKashaevErr N k + logKashaevErr N k'
        + M * π ^ 2 * |(k' : ℝ) - (k : ℝ)| ^ 3 / (3 * (N : ℝ) ^ 2)
        + K * π * |(k' : ℝ) - (k : ℝ)| / (N : ℝ)
        + M * π ^ 2 * |(k' : ℝ) - (k : ℝ)| / (6 * (N : ℝ) ^ 2) := by
  have hpi := Real.pi_pos
  have hNpos : (0 : ℝ) < N := by
    have : 0 < N := by omega
    exact_mod_cast this
  have hbase := abs_log_kashaevProd_ratio_taylor hk hkN hk' hk'N hN hmem hM
  -- the angle offset
  have hoff : |(k' : ℝ) * π / N - (k : ℝ) * π / N|
      = |(k' : ℝ) - (k : ℝ)| * (π / N) := by
    rw [show (k' : ℝ) * π / N - (k : ℝ) * π / N = ((k' : ℝ) - (k : ℝ)) * (π / N) by
      ring, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < π / N)]
  -- the `N` in `log(2N sin θ)` cancels out of the difference
  have hsk : 0 < Real.sin ((k : ℝ) * π / N) :=
    Real.sin_pos_of_pos_of_lt_pi (hmem _ Set.left_mem_uIcc).1
      (hmem _ Set.left_mem_uIcc).2
  have hsk' : 0 < Real.sin ((k' : ℝ) * π / N) :=
    Real.sin_pos_of_pos_of_lt_pi (hmem _ Set.right_mem_uIcc).1
      (hmem _ Set.right_mem_uIcc).2
  have hNsplit : Real.log (2 * (N : ℝ) * Real.sin ((k' : ℝ) * π / N))
        - Real.log (2 * (N : ℝ) * Real.sin ((k : ℝ) * π / N))
      = Real.log (2 * Real.sin ((k' : ℝ) * π / N))
        - Real.log (2 * Real.sin ((k : ℝ) * π / N)) := by
    rw [show (2 : ℝ) * (N : ℝ) * Real.sin ((k' : ℝ) * π / N)
        = (N : ℝ) * (2 * Real.sin ((k' : ℝ) * π / N)) by ring,
      show (2 : ℝ) * (N : ℝ) * Real.sin ((k : ℝ) * π / N)
        = (N : ℝ) * (2 * Real.sin ((k : ℝ) * π / N)) by ring,
      Real.log_mul (ne_of_gt hNpos) (by positivity),
      Real.log_mul (ne_of_gt hNpos) (by positivity)]
    ring
  -- the two mean-value bounds
  have hlog := abs_log_two_sin_sub_le (a := (k : ℝ) * π / N)
    (b := (k' : ℝ) * π / N) (K := K) hmem hK
  have hcot := abs_cot_sub_le (a := (k : ℝ) * π / N)
    (b := (k' : ℝ) * π / N) (M := M) hmem hM
  rw [hoff] at hlog hcot
  -- assemble
  have hMnn : 0 ≤ M := by
    have hpos : (0 : ℝ) < 1 / Real.sin ((k : ℝ) * π / N) ^ 2 := by positivity
    linarith [hM _ Set.left_mem_uIcc]
  have htri : ∀ x y : ℝ, |x - y| ≤ |x| + |y| := fun x y => by
    simpa [sub_eq_add_neg, abs_neg] using abs_add_le x (-y)
  have hextra : |(Real.log (2 * (N : ℝ) * Real.sin ((k' : ℝ) * π / N))
        - Real.log (2 * (N : ℝ) * Real.sin ((k : ℝ) * π / N)))
        + (π / (6 * (N : ℝ)))
          * (Real.cos ((k' : ℝ) * π / N) / Real.sin ((k' : ℝ) * π / N)
             - Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N))|
      ≤ K * π * |(k' : ℝ) - (k : ℝ)| / (N : ℝ)
        + M * π ^ 2 * |(k' : ℝ) - (k : ℝ)| / (6 * (N : ℝ) ^ 2) := by
    refine le_trans (abs_add_le _ _) ?_
    rw [hNsplit, abs_mul, abs_of_pos (by positivity : (0 : ℝ) < π / (6 * (N : ℝ)))]
    have h2 : (π / (6 * (N : ℝ)))
        * |Real.cos ((k' : ℝ) * π / N) / Real.sin ((k' : ℝ) * π / N)
           - Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N)|
        ≤ M * π ^ 2 * |(k' : ℝ) - (k : ℝ)| / (6 * (N : ℝ) ^ 2) := by
      refine le_trans (mul_le_mul_of_nonneg_left hcot (by positivity)) (le_of_eq ?_)
      field_simp
    have h1 : |Real.log (2 * Real.sin ((k' : ℝ) * π / N))
        - Real.log (2 * Real.sin ((k : ℝ) * π / N))|
        ≤ K * π * |(k' : ℝ) - (k : ℝ)| / (N : ℝ) := by
      refine le_trans hlog (le_of_eq ?_)
      field_simp
    linarith
  have hsp : (Real.log (kashaevProd N k') - Real.log (kashaevProd N k))
        - (2 * ((k' : ℝ) - (k : ℝ)) * Real.log (2 * Real.sin ((k : ℝ) * π / N))
           + (π * ((k' : ℝ) - (k : ℝ)) ^ 2 / (N : ℝ))
             * (Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N)))
      = ((Real.log (kashaevProd N k') - Real.log (kashaevProd N k))
          - (2 * ((k' : ℝ) - (k : ℝ)) * Real.log (2 * Real.sin ((k : ℝ) * π / N))
             + (π * ((k' : ℝ) - (k : ℝ)) ^ 2 / (N : ℝ))
               * (Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N))
             + (Real.log (2 * (N : ℝ) * Real.sin ((k' : ℝ) * π / N))
                - Real.log (2 * (N : ℝ) * Real.sin ((k : ℝ) * π / N)))
             + (π / (6 * (N : ℝ)))
               * (Real.cos ((k' : ℝ) * π / N) / Real.sin ((k' : ℝ) * π / N)
                  - Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N))))
        + ((Real.log (2 * (N : ℝ) * Real.sin ((k' : ℝ) * π / N))
            - Real.log (2 * (N : ℝ) * Real.sin ((k : ℝ) * π / N)))
           + (π / (6 * (N : ℝ)))
             * (Real.cos ((k' : ℝ) * π / N) / Real.sin ((k' : ℝ) * π / N)
                - Real.cos ((k : ℝ) * π / N) / Real.sin ((k : ℝ) * π / N))) := by
    ring
  rw [hsp]
  refine le_trans (abs_add_le _ _) ?_
  linarith


end QOU.Knot.FigureEightVolume
