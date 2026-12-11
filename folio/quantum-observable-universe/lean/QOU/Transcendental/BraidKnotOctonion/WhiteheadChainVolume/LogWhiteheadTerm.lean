import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.WhiteheadTermLeWhiteheadKashaev

/-!
# `WhiteheadChainVolume`, step 7 of 14: `log_whiteheadTerm`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadChainVolume.lean`.

Archimedean step: T3 log_whiteheadTerm
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Whitehead brick W4a — the log identity (sorry-free, exact).**  With the
    E4/E5 Riemann sums `s_m = Σ_{j∈Icc 1 m} log(2 sin(jπ/N))`,

        log S_{M,k} = 2·(s_{k+M} − s_k) − s_M

    — the numerator window `(k, k+M]` splits off the prefix `[1, k]`, and the
    squared factors contribute the `2`. -/
theorem log_whiteheadTerm {N M k : ℕ} (hkM : k + M ≤ N - 1) :
    Real.log (whiteheadTerm N M k)
      = 2 * ((∑ j ∈ Finset.Icc 1 (k + M),
                Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
             - ∑ j ∈ Finset.Icc 1 k,
                Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
        - ∑ j ∈ Finset.Icc 1 M,
            Real.log (2 * Real.sin ((j : ℝ) * (π / N))) := by
  have hnum := whiteheadNum_pos (N := N) (M := M) (k := k) hkM
  have hden := whiteheadDen_pos (N := N) (M := M) (by omega)
  -- log of the quotient
  unfold whiteheadTerm
  rw [Real.log_div hnum.ne' hden.ne']
  -- numerator: log of a product of squares
  have hlognum : Real.log (whiteheadNum N M k)
      = 2 * ∑ j ∈ Finset.Icc (k + 1) (k + M),
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))) := by
    unfold whiteheadNum
    rw [Real.log_prod]
    · rw [Finset.mul_sum]
      apply Finset.sum_congr rfl
      intro j hj
      obtain ⟨hj1, hj2⟩ := Finset.mem_Icc.mp hj
      have hsin := sin_grid_pos (N := N) (j := j) (by omega) (by omega)
      rw [Real.log_pow]
      push_cast
      ring
    · intro j hj
      obtain ⟨hj1, hj2⟩ := Finset.mem_Icc.mp hj
      have hsin := sin_grid_pos (N := N) (j := j) (by omega) (by omega)
      positivity
  -- denominator: log of a product
  have hlogden : Real.log (whiteheadDen N M)
      = ∑ j ∈ Finset.Icc 1 M,
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))) := by
    unfold whiteheadDen
    rw [Real.log_prod]
    intro j hj
    obtain ⟨hj1, hj2⟩ := Finset.mem_Icc.mp hj
    have hsin := sin_grid_pos (N := N) (j := j) hj1 (by omega)
    positivity
  -- window split: Σ_{Icc (k+1) (k+M)} = Σ_{Icc 1 (k+M)} − Σ_{Icc 1 k}
  have hsplit : ∑ j ∈ Finset.Icc (k + 1) (k + M),
        Real.log (2 * Real.sin ((j : ℝ) * (π / N)))
      = (∑ j ∈ Finset.Icc 1 (k + M),
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
        - ∑ j ∈ Finset.Icc 1 k,
          Real.log (2 * Real.sin ((j : ℝ) * (π / N))) := by
    have hconsec := Finset.sum_Ioc_consecutive
      (f := fun j : ℕ => Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
      (Nat.zero_le k) (Nat.le_add_right k M)
    have h1 : Finset.Icc 1 (k + M) = Finset.Ioc 0 (k + M) := by
      exact Finset.Icc_succ_left_eq_Ioc 0 _
    have h2 : Finset.Icc 1 k = Finset.Ioc 0 k := by
      exact Finset.Icc_succ_left_eq_Ioc 0 _
    have h3 : Finset.Icc (k + 1) (k + M) = Finset.Ioc k (k + M) := by
      exact Finset.Icc_succ_left_eq_Ioc k _
    rw [h1, h2, h3]
    linarith [hconsec]
  rw [hlognum, hlogden, hsplit]

end QOU.Knot.FigureEightVolume
