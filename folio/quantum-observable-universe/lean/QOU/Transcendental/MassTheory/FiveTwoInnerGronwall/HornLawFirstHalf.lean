import QOU.Transcendental.MassTheory.FiveTwoInnerGronwall.RseqStep

/-!
# `FiveTwoInnerGronwall`, step 9 of 11: `horn_law_first_half`

Split from `QOU.Transcendental.MassTheory.FiveTwoInnerGronwall` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoInnerGronwall.lean`.

Archimedean step: T3 horn_law_first_half
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- **First half of the horn law.** For `1 ≤ n + 1 ≤ N/2`,
`|F(ζ^{−(n+1)})|·∏_{k≤n+1} 2 sin(πk/2N) ≤ (1+l)^{2n}(|R₁| + |R₁ − R₀|/l + n(1+1/l)B_N)`,
`l = √(π/N)`, `B_N = Σ_{k<N} σ_k / N²`. The growth `(1+l)^{2n} ≤ e^{2√(πN)}` is
sub-exponential: the rate is decided by `R₀ = F(1)` and `R₁ = F(ζ⁻¹)(1 − p)` alone. -/
theorem horn_law_first_half {N n : ℕ} (hN : N ≠ 0) (hn : 2 * (n + 1) ≤ N) :
    ‖innerF N ((zetaN N)⁻¹ ^ (n + 1))‖ * sinProd (2 * N) (n + 1)
      ≤ (1 + Real.sqrt (π / N)) ^ (2 * n)
        * (‖Rseq N 1‖ + ‖Rseq N 1 - Rseq N 0‖ / Real.sqrt (π / N)
          + n * (1 + 1 / Real.sqrt (π / N))
            * ((∑ k ∈ Finset.range N, sinProd (2 * N) k) / (N : ℝ) ^ 2)) := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hl : 0 < Real.sqrt (π / N) := Real.sqrt_pos.mpr (by positivity)
  have hσ : ∀ k, k < N → 0 ≤ sinProd (2 * N) k := fun k hk => (sinProd_pos (by omega)).le
  have hB : 0 ≤ (∑ k ∈ Finset.range N, sinProd (2 * N) k) / (N : ℝ) ^ 2 :=
    div_nonneg (Finset.sum_nonneg (fun k hk => hσ k (Finset.mem_range.mp hk))) (by positivity)
  have hg := gronwall_neutral (R := Rseq N) hl hB n (fun k hk => by
    refine le_trans (Rseq_step hN (by omega)) ?_
    gcongr
    exact Finset.single_le_sum (f := fun k => sinProd (2 * N) k)
      (fun k hk => hσ k (Finset.mem_range.mp hk)) (Finset.mem_range.mpr (by omega)))
  have hR : ‖Rseq N (n + 1)‖ = ‖innerF N ((zetaN N)⁻¹ ^ (n + 1))‖ * sinProd (2 * N) (n + 1) := by
    unfold Rseq; rw [norm_mul, norm_pPoch (by omega)]
  rw [← hR]
  have : 0 ≤ ‖Rseq N (n + 1) - Rseq N n‖ / Real.sqrt (π / N) := by positivity
  linarith

/-! ## Constant loss on the dominant range `i ≤ N/3`

On `i ≤ N/3` the second mode is contracted by at least `3/5` per step
(`sin(π/6)/cos(π/6) = 1/√3 < 3/5`), so the loss is a constant, `e^{5π/6} < 14`,
not `e^{O(√N)}`. The rate maximum `a = 0.2389` lies in this range. -/

end QOU.Knot.FiveTwoHorn
