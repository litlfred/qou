import QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion
import QOU.Transcendental.BraidKnotOctonion.KashaevPeakValue

/-!
# `KashaevRatioExpansion`, step 2 of 6: `abs_log_kashaevProd_ratio_le`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevRatioExpansion` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 abs_log_kashaevProd_ratio_le
-/


namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


/-- **The ratio, to `O(1/N²)`.**  Nothing but the triangle inequality applied
to two instances of step 6 — but note what it buys: the bound on the RATIO is
two-sided and uniform, which no tail bound in `KashaevTailBound` is. -/
theorem abs_log_kashaevProd_ratio_le {N k k' : ℕ} (hk : 1 ≤ k) (hkN : k < N)
    (hk' : 1 ≤ k') (hk'N : k' < N) (hN : 4 ≤ N) :
    |(Real.log (kashaevProd N k') - Real.log (kashaevProd N k))
        - (logKashaevMain N k' - logKashaevMain N k)|
      ≤ logKashaevErr N k + logKashaevErr N k' := by
  have h1 := abs_log_kashaevProd_sub_main_le hk hkN hN
  have h2 := abs_log_kashaevProd_sub_main_le hk' hk'N hN
  have htri : ∀ x y : ℝ, |x - y| ≤ |x| + |y| := fun x y => by
    simpa [sub_eq_add_neg, abs_neg] using abs_add_le x (-y)
  have hrw : (Real.log (kashaevProd N k') - Real.log (kashaevProd N k))
        - (logKashaevMain N k' - logKashaevMain N k)
      = (Real.log (kashaevProd N k') - logKashaevMain N k')
        - (Real.log (kashaevProd N k) - logKashaevMain N k) := by ring
  rw [hrw]
  linarith [htri (Real.log (kashaevProd N k') - logKashaevMain N k')
    (Real.log (kashaevProd N k) - logKashaevMain N k)]


end QOU.Knot.FigureEightVolume
