import QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay.Functional2Decay

/-!
# `WhiteheadTailDecay`, step 12 of 17: `two_pi_log_whiteheadTerm_le_functional`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadTailDecay` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadTailDecay.lean`.

Archimedean step: T3 two_pi_log_whiteheadTerm_le_functional
-/

namespace QOU.Knot.WhiteheadInner
open Real QOU.Knot.FigureEightVolume

/-- **Grid ceiling at the functional, all grid points.**  For `n + k ≤ N − 1`,
`(2π/N) log S_{n,k} ≤ g(2nπ/N, 2kπ/N) + 10·masterErr N` (boundary rows included). -/
theorem two_pi_log_whiteheadTerm_le_functional {N n k : ℕ} (hN : 4 ≤ N) (hnk : n + k ≤ N - 1) :
    (2 * π / N) * Real.log (whiteheadTerm N n k)
      ≤ whiteheadFunctional2 (2 * ((n : ℝ) * (π / N))) (2 * ((k : ℝ) * (π / N)))
        + 10 * masterErr N := by
  have hme := masterErr_nonneg N
  rcases Nat.eq_zero_or_pos n with hn0 | hn1
  · subst hn0
    rw [whiteheadTerm_zero_left, Real.log_one, mul_zero]
    unfold whiteheadFunctional2
    simp
    linarith
  rcases Nat.eq_zero_or_pos k with hk0 | hk1
  · subst hk0
    have hdev := abs_deviation_le_masterErr (N := N) (k := n) hN (by omega) (by omega)
    rw [abs_le] at hdev
    have hlogT := log_whiteheadTerm (N := N) (M := n) (k := 0) (by omega)
    have hS0 : ∑ j ∈ Finset.Icc (1:ℕ) 0,
        Real.log (2 * Real.sin ((j : ℝ) * (π / N))) = 0 := by
      rw [Finset.Icc_eq_empty (by omega : ¬(1:ℕ) ≤ 0)]
      exact Finset.sum_empty
    have hlogT' : Real.log (whiteheadTerm N n 0)
        = ∑ j ∈ Finset.Icc 1 n, Real.log (2 * Real.sin ((j : ℝ) * (π / N))) := by
      rw [hlogT, hS0]
      simp only [Nat.zero_add]
      ring
    unfold whiteheadFunctional2
    simp only [Nat.cast_zero, zero_mul, mul_zero, clausen_zero, add_zero]
    rw [hlogT']
    have : (2 * π / N) * ∑ j ∈ Finset.Icc 1 n, Real.log (2 * Real.sin ((j : ℝ) * (π / N)))
        = 2 * ((π / N) * ∑ j ∈ Finset.Icc 1 n, Real.log (2 * Real.sin ((j : ℝ) * (π / N)))) := by
      ring
    rw [this]
    linarith [hdev.2]
  · have hdev := abs_log_whiteheadTerm_deviation (N := N) (M := n) (k := k)
      hN hn1 hk1 (by omega)
    rw [abs_le] at hdev
    have hpsi : 2 * (2 * ((-clausen (2 * (((k:ℝ) + (n:ℝ)) * (π / N))) / 2)
            - (-clausen (2 * ((k:ℝ) * (π / N))) / 2))
         - (-clausen (2 * ((n:ℝ) * (π / N))) / 2))
        = whiteheadFunctional2 (2 * ((n:ℝ) * (π / N))) (2 * ((k:ℝ) * (π / N))) := by
      unfold whiteheadFunctional2
      rw [show 2 * ((n:ℝ) * (π / N)) + 2 * ((k:ℝ) * (π / N))
          = 2 * (((k:ℝ) + (n:ℝ)) * (π / N)) by ring]
      ring
    rw [← hpsi]
    have : (2 * π / N) * Real.log (whiteheadTerm N n k)
        = 2 * ((π / N) * Real.log (whiteheadTerm N n k)) := by ring
    rw [this]
    linarith [hdev.2]

end QOU.Knot.WhiteheadInner
