import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.LogBorromeanDen

/-!
# `BorromeanVolume`, step 6 of 18: `log_borromeanTerm`

Split from `QOU.Transcendental.BraidKnotOctonion.BorromeanVolume` so that each module carries one archimedean step
(strangler ratchet `transcendental-per-theorem`). The overview is in the root file.
Names and namespaces are unchanged.

Archimedean step: T3 log_borromeanTerm
-/

namespace QOU.Knot.FigureEightVolume
open Real

/-- **Borromean brick B3b — the term log identity (sorry-free, exact).**
    `log borromeanTerm(N,l) = 8·S(l) − 2·S(N−1) − 2·S(2l+1−N)` — combining
    the E5a bridge (`log kashaevProd = 2·S`) cubed with the B3a window
    identity. -/
theorem log_borromeanTerm {N l : ℕ} (hN : 1 ≤ N) (hsurv : N ≤ 2 * l + 1)
    (hlN : l < N) (hl : l ≤ N - 1) :
    Real.log (borromeanTerm N l)
      = 8 * (∑ j ∈ Finset.Icc 1 l,
            Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
        - 2 * (∑ j ∈ Finset.Icc 1 (N - 1),
            Real.log (2 * Real.sin ((j : ℝ) * (π / N))))
        - 2 * ∑ j ∈ Finset.Icc 1 (2 * l + 1 - N),
            Real.log (2 * Real.sin ((j : ℝ) * (π / N))) := by
  unfold borromeanTerm
  rw [Real.log_div (pow_ne_zero 3 (kashaevProd_pos hlN).ne')
      (borromeanDen_pos hN hl).ne',
    Real.log_pow, log_kashaevProd hlN, log_borromeanDen hN hsurv hl]
  push_cast
  ring
end QOU.Knot.FigureEightVolume
