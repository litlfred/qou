import QOU.Transcendental.MassTheory.FiveTwoInnerGronwall.RseqStepContract

/-
  5₂ INNER SUM — the horn law from two boundary values, with explicit loss.

  `FiveTwoInnerRecurrence` gives (1 − y)F(y) − 2F(ζy) + F(ζ²y) = −1/N² on y^N = 1.
  Put F_i = F(ζ^{−i}), p = e^{−iπ/N} (so p² = ζ⁻¹) and R_i = F_i·(p;p)_i, where
  |(p;p)_i| = ∏_{k≤i} 2 sin(πk/2N) = sinProd (2N) i (`norm_pPoch`). Then (`Rseq_rec`)

      (1 + p^i)(R_i − R_{i−1}) = (1 − p^{i−1})(R_{i−1} − R_{i−2}) + (p^{i−1} − p^i)R_{i−1} − (p;p)_{i−1}/N²,

  a NEUTRAL recurrence: |1 − p^{i−1}| ≤ |1 + p^i| for 2i ≤ N+1, and the R-coupling is O(1/N).

  RESULTS (sorry-free).
  * `horn_law_const_loss` (i ≤ N/3): |F_i|·σ_i ≤ e^{5π/6}(|R₁| + (3/2)|R₁ − R₀| + (5/2)·i·B_N),
    B_N = Σ_{k<N} σ_k/N². Here the second mode contracts by 3/5 per step
    (sin(π/6)/cos(π/6) = 1/√3 < 3/5), so the loss is the constant e^{5π/6} < 14.
    This range contains the rate maximum a = 0.2389 of `norm_ohtsukiSum_le_of_innerF`.
  * `horn_law_first_half` (i ≤ N/2): the same with loss (1 + √(π/N))^{2i} ≤ e^{√(πN)}
    (no contraction at the turning point i = N/2, where |λ₊| = |λ₋|).
  * `gronwall_neutral`, `gronwall_contract`: the discrete two-scale Gronwall lemmas.

  WHAT IS LEFT. R₀ = F(1) and R₁ = F(ζ⁻¹)(1 − p), i.e. the boundary values F(1) and F(ζ)
  (F(ζ⁻¹) is fixed by them through the i = 1 equation). Numerically |F(1)| → 1 and
  |F(ζ)| ≈ N^{−1/2}. F(1) = Σ_j 1/(ζ;ζ)_j² carries a cancellation of size e^{0.323N}
  among its terms; no elementary bound is known here. The range N/2 ≤ i < N needs the
  mirror argument from the top (data F(ζ), F(ζ²) = 2F(ζ) − 1/N²); it contributes at rate
  ≤ 0.2916 < 0.4588, so any sub-exponential loss there does not move the rate.

The earlier steps of this file are a chain of modules under `FiveTwoInnerGronwall/`, one
archimedean step each (issue #12834).

Archimedean step: T3 horn_law_const_loss
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- **Horn law with constant loss on `i ≤ N/3`.**
`|F(ζ^{−(n+1)})|·∏_{k≤n+1} 2 sin(πk/2N) ≤ e^{5π/6}·(|R₁| + (3/2)|R₁ − R₀| + (5/2)·n·B_N)`
for `3(n+1) ≤ N`; `e^{5π/6} < 14`. -/
theorem horn_law_const_loss {N n : ℕ} (hN : N ≠ 0) (hn : 3 * (n + 1) ≤ N) :
    ‖innerF N ((zetaN N)⁻¹ ^ (n + 1))‖ * sinProd (2 * N) (n + 1)
      ≤ Real.exp (5 * π / 6)
        * (‖Rseq N 1‖ + 3 / 2 * ‖Rseq N 1 - Rseq N 0‖
          + n * (5 / 2 * ((∑ k ∈ Finset.range N, sinProd (2 * N) k) / (N : ℝ) ^ 2))) := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have hσ : ∀ k, k < N → 0 ≤ sinProd (2 * N) k := fun k hk => (sinProd_pos (by omega)).le
  have hB : 0 ≤ (∑ k ∈ Finset.range N, sinProd (2 * N) k) / (N : ℝ) ^ 2 :=
    div_nonneg (Finset.sum_nonneg (fun k hk => hσ k (Finset.mem_range.mp hk))) (by positivity)
  have ha : 0 ≤ π / N := by positivity
  have hg := gronwall_contract (R := Rseq N) ha hB n (fun k hk => by
    refine le_trans (Rseq_step_contract hN (by omega)) ?_
    gcongr
    exact Finset.single_le_sum (f := fun k => sinProd (2 * N) k)
      (fun k hk => hσ k (Finset.mem_range.mp hk)) (Finset.mem_range.mpr (by omega)))
  have hR : ‖Rseq N (n + 1)‖ = ‖innerF N ((zetaN N)⁻¹ ^ (n + 1))‖ * sinProd (2 * N) (n + 1) := by
    unfold Rseq; rw [norm_mul, norm_pPoch (by omega)]
  -- (1 + 5a/2)^n ≤ exp(5an/2) ≤ exp(5π/6)
  have hexp : (1 + 5 / 2 * (π / N)) ^ n ≤ Real.exp (5 * π / 6) := by
    calc (1 + 5 / 2 * (π / N)) ^ n ≤ Real.exp (5 / 2 * (π / N)) ^ n := by
          gcongr; linarith [Real.add_one_le_exp (5 / 2 * (π / N))]
      _ = Real.exp (n * (5 / 2 * (π / N))) := by rw [← Real.exp_nat_mul]
      _ ≤ Real.exp (5 * π / 6) := by
          apply Real.exp_le_exp.mpr
          have : 3 * (n : ℝ) ≤ N := by exact_mod_cast (by omega : 3 * n ≤ N)
          rw [show (n : ℝ) * (5 / 2 * (π / N)) = 5 * π * n / (2 * N) by field_simp]
          rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  rw [← hR]
  have h0 : 0 ≤ ‖Rseq N 1‖ + 3 / 2 * ‖Rseq N 1 - Rseq N 0‖
      + n * (5 / 2 * ((∑ k ∈ Finset.range N, sinProd (2 * N) k) / (N : ℝ) ^ 2)) := by positivity
  have : ‖Rseq N (n + 1)‖ ≤ (1 + 5 / 2 * (π / N)) ^ n
      * (‖Rseq N 1‖ + 3 / 2 * ‖Rseq N 1 - Rseq N 0‖
        + n * (5 / 2 * ((∑ k ∈ Finset.range N, sinProd (2 * N) k) / (N : ℝ) ^ 2))) := by
    have : 0 ≤ 3 / 2 * ‖Rseq N (n + 1) - Rseq N n‖ := by positivity
    linarith
  exact le_trans this (mul_le_mul_of_nonneg_right hexp h0)

end QOU.Knot.FiveTwoHorn
