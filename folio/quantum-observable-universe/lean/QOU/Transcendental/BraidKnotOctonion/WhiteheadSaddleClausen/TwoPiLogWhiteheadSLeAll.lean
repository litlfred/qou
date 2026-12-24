import QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen.DevErrNonneg

/-!
# `WhiteheadSaddleClausen`, step 26 of 28: `two_pi_log_whiteheadS_le_all`

Split from `QOU.Transcendental.BraidKnotOctonion.WhiteheadSaddleClausen` so that each module carries one archimedean step
(issue #12834). The file's overview is in `WhiteheadSaddleClausen.lean`.

Archimedean step: T3 two_pi_log_whiteheadS_le_all
-/

namespace QOU.Knot.WhiteheadSaddle
open Real
open scoped Real

/-- The `k`-independent upper envelope from BRICK 5a, packaged as a named
    sequence.  Its limit is `4·catalanG = 4G` (grid points `⌊N/2⌋π/N → π/2`,
    `2⌊N/2⌋π/N → π`; `devErr → 0`). -/
noncomputable def whiteheadUmax (N : ℕ) : ℝ :=
  4 * QOU.Knot.clausen (π - ((N / 2 : ℕ) : ℝ) * (π / N))
    + QOU.Knot.clausen (2 * (((N / 2 : ℕ) : ℝ) * (π / N))) + 10 * devErr N

/-- **Uniform per-term upper bound over the WHOLE range** `0 ≤ k ≤ N-1-⌊N/2⌋`
    (BRICK 5a extended to the `k = 0` maximizer edge via `clausen_nonneg`):
    every term satisfies `(2π/N)·log S_{⌊N/2⌋,k} ≤ whiteheadUmax N`. -/
theorem two_pi_log_whiteheadS_le_all {N k : ℕ} (hN : 4 ≤ N)
    (hkn : k + N / 2 ≤ N - 1) :
    (2 * π / N) * Real.log (QOU.Knot.WhiteheadVC.whiteheadS N (N / 2) k)
      ≤ whiteheadUmax N := by
  rcases Nat.eq_zero_or_pos k with hk0 | hk1
  · -- k = 0 : gridPrim N 0 = 0 collapses the identity to 2·gridPrim N (N/2)
    subst hk0
    have hNpos : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    have hpi := Real.pi_pos
    have hpiN : (0 : ℝ) < π / N := by positivity
    rw [two_pi_log_whiteheadS_eq (by omega) hkn]
    have hIcc : Finset.Icc (1 : ℕ) 0 = ∅ := Finset.Icc_eq_empty (by omega)
    have hz : gridPrim N 0 = 0 := by rw [gridPrim, hIcc, Finset.sum_empty, mul_zero]
    simp only [Nat.zero_add]
    rw [hz]
    have hg := gridPrim_le hN (by omega : 1 ≤ N / 2) (by omega : N / 2 ≤ N - 1)
    have hn2pos : (0 : ℝ) < ((N / 2 : ℕ) : ℝ) := by exact_mod_cast (by omega : 0 < N / 2)
    have haN_le : 2 * (((N / 2 : ℕ) : ℝ) * (π / N)) ≤ π := by
      have hb : 2 * ((N / 2 : ℕ) : ℝ) ≤ (N : ℝ) := by
        have h := (by omega : 2 * (N / 2) ≤ N)
        calc 2 * ((N / 2 : ℕ) : ℝ) = ((2 * (N / 2) : ℕ) : ℝ) := by push_cast; ring
          _ ≤ (N : ℝ) := by exact_mod_cast h
      have hpiN' : (N : ℝ) * (π / N) = π := by field_simp
      nlinarith [mul_le_mul_of_nonneg_right hb (le_of_lt hpiN), hpiN']
    have haN_nn : (0 : ℝ) ≤ 2 * (((N / 2 : ℕ) : ℝ) * (π / N)) := by positivity
    have hcl_aN : 0 ≤ QOU.Knot.clausen (2 * (((N / 2 : ℕ) : ℝ) * (π / N))) :=
      clausen_nonneg haN_nn haN_le
    have hP_nn : (0 : ℝ) ≤ π - ((N / 2 : ℕ) : ℝ) * (π / N) := by linarith [haN_le]
    have hP_le : π - ((N / 2 : ℕ) : ℝ) * (π / N) ≤ π := by
      linarith [mul_pos hn2pos hpiN]
    have hcl_P : 0 ≤ QOU.Knot.clausen (π - ((N / 2 : ℕ) : ℝ) * (π / N)) :=
      clausen_nonneg hP_nn hP_le
    have hdev := devErr_nonneg N
    simp only [whiteheadUmax]
    linarith [hg, hcl_P, hcl_aN, hdev]
  · -- k ≥ 1 : BRICK 5a directly
    simp only [whiteheadUmax]
    exact two_pi_log_whiteheadS_le hN hk1 hkn

end QOU.Knot.WhiteheadSaddle
