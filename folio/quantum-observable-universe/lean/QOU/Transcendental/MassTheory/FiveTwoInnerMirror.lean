import QOU.Transcendental.MassTheory.FiveTwoInnerMirror.UseqOne

/-
  5₂ INNER SUM, MIRROR HALF — the horn law near y = 1 from the single value F(ζ).

  With G_j = F(ζ^j) the cyclic recurrence reads G_{j+2} = 2G_{j+1} − (1 − ζ^j)G_j − 1/N², and
  its y = 1 instance gives G_2 = 2G_1 − 1/N² (in `Useq_one`). With s = e^{iπ/N} (s² = ζ) and
  Π_j = ∏_{1≤m<j}(1 + s^m), the quotient U_k = G_{k+1}/Π_{k+1} obeys (`mirror_quot_rec`, Core)

      (1 + s^{m+2})(U_{m+2} − U_{m+1}) = (1 − s^{m+1})(U_{m+1} − U_m) + (s^{m+1} − s^{m+2})U_{m+1} − N⁻²/Π_{m+2},

  the mirror of `Rseq_rec`. `horn_law_mirror_const_loss`: for 3(n+1) ≤ N,
  |F(ζ^{n+2})| ≤ |Π_{n+2}|·e^{5π/6}(|U₁| + (3/2)|U₁ − U₀| + (5/2)n/N²), U₀ = F(ζ),
  U₁ = (2F(ζ) − N⁻²)/(1 + s). Since ∏_{k≤N−j} 2 sin(πk/2N) = √N/|Π_j|, this is the horn law at
  i = N − j ≥ 2N/3. Together with `horn_law_const_loss` (i ≤ N/3) both ends are covered with
  constant loss, and only the boundary values F(1), F(ζ) remain.

The earlier steps of this file are a chain of modules under `FiveTwoInnerMirror/`, one
archimedean step each (issue #12834).

Archimedean step: T3 horn_law_mirror_const_loss
-/

namespace QOU.Knot.FiveTwoHorn
open Real QOU.Archimedean QOU.Knot.FigureEightVolume

/-- **Mirror half, constant loss.** For `3(n+1) ≤ N`,
`|F(ζ^{n+2})| ≤ |Π_{n+2}|·e^{5π/6}(|U₁| + (3/2)|U₁ − U₀| + (5/2)n/N²)`, with
`U₀ = F(ζ)`, `U₁ = (2F(ζ) − 1/N²)/(1 + s)` and `|Π_j| = ∏_{1≤m<j} 2 cos(πm/2N)`.
Since `∏_{k≤N−j} 2 sin(πk/2N) = √N / |Π_j|`, this is the horn law at `i = N − j`
with the single boundary datum `F(ζ)`. -/
theorem horn_law_mirror_const_loss {N n : ℕ} (hN : N ≠ 0) (hn : 3 * (n + 1) ≤ N) :
    ‖innerF N (zetaN N ^ (n + 2))‖
      ≤ ‖sProd N (n + 2)‖ * (Real.exp (5 * π / 6)
        * (‖Useq N 1‖ + 3 / 2 * ‖Useq N 1 - Useq N 0‖ + n * (5 / 2 * (1 / (N : ℝ) ^ 2)))) := by
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN
  have ha : 0 ≤ π / N := by positivity
  have hB : 0 ≤ 1 / (N : ℝ) ^ 2 := by positivity
  have hg := gronwall_contract (R := Useq N) ha hB n (fun k hk =>
    Useq_step_contract hN (by omega))
  have hexp : (1 + 5 / 2 * (π / N)) ^ n ≤ Real.exp (5 * π / 6) := by
    calc (1 + 5 / 2 * (π / N)) ^ n ≤ Real.exp (5 / 2 * (π / N)) ^ n := by
          gcongr; linarith [Real.add_one_le_exp (5 / 2 * (π / N))]
      _ = Real.exp (n * (5 / 2 * (π / N))) := by rw [← Real.exp_nat_mul]
      _ ≤ Real.exp (5 * π / 6) := by
          apply Real.exp_le_exp.mpr
          have : 3 * (n : ℝ) ≤ N := by exact_mod_cast (by omega : 3 * n ≤ N)
          rw [show (n : ℝ) * (5 / 2 * (π / N)) = 5 * π * n / (2 * N) by field_simp]
          rw [div_le_div_iff₀ (by positivity) (by norm_num)]; nlinarith
  have hP := sProd_ne_zero hN (j := n + 2) (by omega)
  have hU : ‖innerF N (zetaN N ^ (n + 2))‖ = ‖sProd N (n + 2)‖ * ‖Useq N (n + 1)‖ := by
    unfold Useq; rw [norm_div]; field_simp [norm_ne_zero_iff.mpr hP]
  rw [hU]
  apply mul_le_mul_of_nonneg_left _ (norm_nonneg _)
  have h0 : 0 ≤ ‖Useq N 1‖ + 3 / 2 * ‖Useq N 1 - Useq N 0‖
      + n * (5 / 2 * (1 / (N : ℝ) ^ 2)) := by positivity
  have : ‖Useq N (n + 1)‖ ≤ (1 + 5 / 2 * (π / N)) ^ n
      * (‖Useq N 1‖ + 3 / 2 * ‖Useq N 1 - Useq N 0‖ + n * (5 / 2 * (1 / (N : ℝ) ^ 2))) := by
    have : 0 ≤ 3 / 2 * ‖Useq N (n + 1) - Useq N n‖ := by positivity
    linarith
  exact le_trans this (mul_le_mul_of_nonneg_right hexp h0)

end QOU.Knot.FiveTwoHorn
