import QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume.LogWhiteheadTerm

/-!
# `WhiteheadChainVolume`, step 8 of 14: `abs_log_whiteheadTerm_deviation`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadChainVolume` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadChainVolume.lean`.

Archimedean step: T3 abs_log_whiteheadTerm_deviation
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Whitehead brick W4b — the k-uniform deviation (sorry-free).**  For
    `1 ≤ k` and `k + M ≤ N − 1`, the scaled log-term deviates from the
    Clausen-primitive combination

        Ψ_N(k) = 2·(F((k+M)π/N) − F(kπ/N)) − F(Mπ/N),
        F(x) = −clausen(2x)/2

    by at most `5·masterErr N` — coefficient sum `2+2+1` of the E5c-4
    k-uniform bound applied at the indices `k+M`, `k`, `M`. -/
theorem abs_log_whiteheadTerm_deviation {N M k : ℕ} (hN : 4 ≤ N)
    (hM1 : 1 ≤ M) (hk1 : 1 ≤ k) (hkM : k + M ≤ N - 1) :
    |(π / N) * Real.log (whiteheadTerm N M k)
        - (2 * ((-clausen (2 * (((k : ℝ) + (M : ℝ)) * (π / N))) / 2)
                - (-clausen (2 * ((k : ℝ) * (π / N))) / 2))
           - (-clausen (2 * ((M : ℝ) * (π / N))) / 2))|
      ≤ 5 * masterErr N := by
  -- the three deviation instances
  have hA : |(π / N) * (∑ j ∈ Finset.Icc 1 (k + M),
        Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
      - (-clausen (2 * (((k : ℝ) + (M : ℝ)) * (π / N))) / 2)| ≤ masterErr N := by
    have h := abs_deviation_le_masterErr (N := N) (k := k + M) hN (by omega) hkM
    have hcast : (((k + M : ℕ) : ℝ)) = (k : ℝ) + (M : ℝ) := by push_cast; ring
    rwa [hcast] at h
  have hB : |(π / N) * (∑ j ∈ Finset.Icc 1 k,
        Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
      - (-clausen (2 * ((k : ℝ) * (π / N))) / 2)| ≤ masterErr N :=
    abs_deviation_le_masterErr (N := N) (k := k) hN hk1 (by omega)
  have hC : |(π / N) * (∑ j ∈ Finset.Icc 1 M,
        Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
      - (-clausen (2 * ((M : ℝ) * (π / N))) / 2)| ≤ masterErr N :=
    abs_deviation_le_masterErr (N := N) (k := M) hN hM1 (by omega)
  -- rewrite the scaled log via the W4a identity
  rw [log_whiteheadTerm hkM]
  rw [abs_le] at hA hB hC ⊢
  constructor <;> [skip; skip] <;>
    · obtain ⟨hA1, hA2⟩ := hA
      obtain ⟨hB1, hB2⟩ := hB
      obtain ⟨hC1, hC2⟩ := hC
      nlinarith [hA1, hA2, hB1, hB2, hC1, hC2]

end QOU.Knot.FigureEightVolume
