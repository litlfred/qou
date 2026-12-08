import QOU.Transcendental.BraidKnotOctonion.KashaevTailBound.KashaevProdSuccLeExp

/-!
# `KashaevTailBound`, step 4 of 22: `kashaevProd_right_tail`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevTailBound` so that each module carries one archimedean step
(issue #12834). The file's overview is in `KashaevTailBound.lean`.

Archimedean step: T3 kashaevProd_right_tail
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **The right tail is Gaussian.**  `kashaevProd N (k*+d) ≤ kashaevProd N k* ·
exp(−√3 π d(d−1)/N)`.

The exponent is quadratic in `d` because the tangent bound at `θ*` makes the
per-step penalty grow LINEARLY: summing an arithmetic progression is where the
`d²` comes from.  Bounding every factor by the first would give only `e^{−cd/N}`
and would not confine the sum to a `√N`-window. -/
theorem kashaevProd_right_tail {N : ℕ} (hN : 6 ≤ N) (d : ℕ) (hd : 5 * N / 6 + d < N) :
    kashaevProd N (5 * N / 6 + d)
      ≤ kashaevProd N (5 * N / 6)
        * Real.exp (-(Real.sqrt 3 * π * (d : ℝ) * ((d : ℝ) - 1) / N)) := by
  have hN0 : N ≠ 0 := by omega
  have hpi := Real.pi_pos
  have hNR : (0 : ℝ) < N := by exact_mod_cast Nat.pos_of_ne_zero hN0
  have hs3nn : (0 : ℝ) ≤ Real.sqrt 3 := Real.sqrt_nonneg 3
  -- `5N/6 < k*+1`, so the `j`-th step past the saddle is at least `(j−1)h` beyond it
  have hdiv := Nat.div_add_mod (5 * N) 6
  have hmod : 5 * N % 6 < 6 := Nat.mod_lt _ (by norm_num)
  induction d with
  | zero => simp
  | succ n ih =>
      have hn : 5 * N / 6 + n < N := by omega
      have hstep := kashaevProd_succ_le_exp (N := N) (k := 5 * N / 6 + n) hN0 (by omega)
      have hprev := ih hn
      -- the step's angle is at least `n·h` past `θ*`
      have hgap : ((5 * N / 6 + n : ℕ) : ℝ) + 1 - 5 * (N : ℝ) / 6 ≥ (n : ℝ) := by
        have h1 : (6 : ℝ) * ((5 * N / 6 : ℕ) : ℝ) + 6 > 5 * (N : ℝ) := by
          have : 6 * (5 * N / 6) + 6 > 5 * N := by omega
          exact_mod_cast this
        push_cast
        linarith
      have hangle : -(2 * Real.sqrt 3)
            * (((5 * N / 6 + n : ℕ) : ℝ) + 1) * π / N - (-(2 * Real.sqrt 3)) * (5 * π / 6)
          ≤ -(2 * Real.sqrt 3) * (n : ℝ) * π / N := by
        -- keep the two `π/N` terms SEPARATE, matching the goal's monomials:
        -- `linarith` compares ring-normal forms, and `(X+1−n)·π/N` vs
        -- `(X+1)·π/N − n·π/N` only agree after that split is made explicit.
        have hfrac : 5 * π / 6
            ≤ ((((5 * N / 6 + n : ℕ)) : ℝ) + 1) * π / N - (n : ℝ) * π / N := by
          have hX : 5 * (N : ℝ) / 6 ≤ ((5 * N / 6 + n : ℕ) : ℝ) + 1 - (n : ℝ) := by
            linarith [hgap]
          rw [div_sub_div_same, le_div_iff₀ hNR]
          nlinarith [hX, hpi.le]
        have hpos : (0 : ℝ) ≤ 2 * Real.sqrt 3 := by positivity
        have h2 : 2 * Real.sqrt 3 * (5 * π / 6)
            ≤ 2 * Real.sqrt 3
              * (((((5 * N / 6 + n : ℕ)) : ℝ) + 1) * π / N - (n : ℝ) * π / N) :=
          mul_le_mul_of_nonneg_left hfrac hpos
        ring_nf at h2 ⊢
        linarith
      have hexp : Real.exp (-(2 * Real.sqrt 3)
            * ((((5 * N / 6 + n : ℕ)) : ℝ) + 1) * π / N - (-(2 * Real.sqrt 3)) * (5 * π / 6))
          ≤ Real.exp (-(2 * Real.sqrt 3) * (n : ℝ) * π / N) := Real.exp_le_exp.mpr hangle
      have hstep' : kashaevProd N (5 * N / 6 + n + 1)
          ≤ kashaevProd N (5 * N / 6 + n)
            * Real.exp (-(2 * Real.sqrt 3) * (n : ℝ) * π / N) := by
        refine le_trans hstep ?_
        refine mul_le_mul_of_nonneg_left ?_ (kashaevProd_nonneg N _)
        refine le_trans (le_of_eq ?_) hexp
        congr 1
        ring
      have hgoal : kashaevProd N (5 * N / 6 + n + 1)
          ≤ kashaevProd N (5 * N / 6)
            * (Real.exp (-(Real.sqrt 3 * π * (n : ℝ) * ((n : ℝ) - 1) / N))
               * Real.exp (-(2 * Real.sqrt 3) * (n : ℝ) * π / N)) := by
        rw [← mul_assoc]
        refine le_trans hstep' ?_
        exact mul_le_mul_of_nonneg_right hprev (le_of_lt (Real.exp_pos _))
      refine le_trans hgoal ?_
      rw [← Real.exp_add]
      refine mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr (le_of_eq ?_))
        (kashaevProd_nonneg N _)
      push_cast
      field_simp
      ring_nf

end QOU.Knot.FigureEightVolume
