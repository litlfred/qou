import QOU.Transcendental.BraidKnotOctonion.KashaevWindowSum.LeSumKashaevProdOfLogBound
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion
import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion.AbsLogKashaevProdRatioGaussian
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSqueeze.TendstoLogKashaevVol

/-!
# `KashaevWindowSum`, step 5 of 5: `sum_kashaevProd_window_sandwich`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevWindowSum` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 sum_kashaevProd_window_sandwich
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- **The sandwich, as a ratio.**  The window sum is within `e^{±B}` of the
model — the form the Laplace step consumes, since `e^{B} → 1` exactly when the
expansion's error does.

No sign hypothesis on `B`.  A first draft carried `0 ≤ B`, on the reasoning
that `e^{B} − 1` had better be nonnegative; it is not needed, because the step
the lower half actually rests on is `e^{B} + e^{−B} ≥ 2`, which holds for EVERY
real `B`.  (And a negative `B` forces `s` empty, since `h` would bound an
absolute value below zero — so both sides are `0` and the statement is true
there too.) -/
theorem sum_kashaevProd_window_sandwich {N k : ℕ} (hkN : k < N) (s : Finset ℕ)
    {T : ℕ → ℝ} {B : ℝ} (hs : ∀ k' ∈ s, k' < N)
    (h : ∀ k' ∈ s,
      |(Real.log (kashaevProd N k') - Real.log (kashaevProd N k)) - T k'| ≤ B) :
    |∑ k' ∈ s, kashaevProd N k'
        - kashaevProd N k * ∑ k' ∈ s, Real.exp (T k')|
      ≤ kashaevProd N k * (Real.exp B - 1) * ∑ k' ∈ s, Real.exp (T k') := by
  have hpos := kashaevProd_pos hkN
  have hup := sum_kashaevProd_le_of_log_bound hkN s hs h
  have hlo := le_sum_kashaevProd_of_log_bound hkN s hs h
  have hS : (0 : ℝ) ≤ ∑ k' ∈ s, Real.exp (T k') :=
    Finset.sum_nonneg fun _ _ => (Real.exp_pos _).le
  have hmul : Real.exp (-B) * Real.exp B = 1 := by
    rw [← Real.exp_add]; simp
  -- `e^B + e^{−B} ≥ 2`, which is what makes the LOWER half of the sandwich
  -- weaker than `e^{−B}` and hence implied by it
  have hsum2 : 2 ≤ Real.exp B + Real.exp (-B) := by
    nlinarith [hmul, sq_nonneg (Real.exp B - 1), Real.exp_pos (-B), Real.exp_pos B]
  have hprod : (0 : ℝ)
      ≤ kashaevProd N k * (∑ k' ∈ s, Real.exp (T k'))
        * (Real.exp B + Real.exp (-B) - 2) :=
    mul_nonneg (mul_nonneg hpos.le hS) (by linarith)
  rw [abs_le]
  exact ⟨by nlinarith [hlo, hprod], by nlinarith [hup]⟩


end QOU.Knot.FigureEightVolume
