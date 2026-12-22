import QOU.Transcendental.BraidKnotOctonion.KashaevAsymptoticBounds.KashaevProdArgmaxBounds
import QOU.Transcendental.BraidKnotOctonion.KashaevFullSum
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic
import QOU.Transcendental.BraidKnotOctonion.KashaevLogAsymptotic.LeLogKashaev

/-!
# `KashaevAsymptoticBounds`, step 3 of 3: `kashaev_bounds_of_model`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevAsymptoticBounds` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaev_bounds_of_model
-/


namespace QOU.Knot.FigureEightVolume

open Real QOU.Archimedean _root_.ClausenFunctionMathlibFiller _root_.BlochWignerLobachevsky


/-- **`⟨4₁⟩_N`, above and below, with no `g_{k*}`.**

`err ≤ model` is what keeps the lower bound from being vacuous — without it the
left-hand side is negative and says nothing.  It is exactly the condition step
18's error has to satisfy before the constant is readable, and it holds for `N`
past a threshold. -/
theorem kashaev_bounds_of_model {N : ℕ} (hN : 6 ≤ N) {model err : ℝ}
    (herr : err ≤ model) (herr0 : 0 ≤ err)
    (h18 : |kashaev N - kashaevProd N (5 * N / 6) * model|
        ≤ kashaevProd N (5 * N / 6) * err) :
    Real.exp (peakLogMain N - peakLogErr N) * (model - err) ≤ kashaev N
      ∧ kashaev N ≤ Real.exp (peakLogMain N + peakLogErr N) * (model + err) := by
  have hpos := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
  have hpeak := kashaevProd_argmax_bounds hN
  have hd := abs_le.mp h18
  have hme : (0 : ℝ) ≤ model - err := by linarith
  have hpe : (0 : ℝ) ≤ model + err := by linarith
  constructor
  · -- `⟨4₁⟩_N ≥ g_{k*}(model − err) ≥ e^{P−E}(model − err)`
    have h1 : kashaevProd N (5 * N / 6) * (model - err) ≤ kashaev N := by
      have := hd.1; nlinarith
    have h2 : Real.exp (peakLogMain N - peakLogErr N) * (model - err)
        ≤ kashaevProd N (5 * N / 6) * (model - err) :=
      mul_le_mul_of_nonneg_right hpeak.1 hme
    linarith
  · -- `⟨4₁⟩_N ≤ g_{k*}(model + err) ≤ e^{P+E}(model + err)`
    have h1 : kashaev N ≤ kashaevProd N (5 * N / 6) * (model + err) := by
      have := hd.2; nlinarith
    have h2 : kashaevProd N (5 * N / 6) * (model + err)
        ≤ Real.exp (peakLogMain N + peakLogErr N) * (model + err) :=
      mul_le_mul_of_nonneg_right hpeak.2 hpe
    linarith


end QOU.Knot.FigureEightVolume
