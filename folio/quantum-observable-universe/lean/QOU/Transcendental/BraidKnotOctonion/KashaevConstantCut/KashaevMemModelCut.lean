import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut.AbsKashaevDivSubOneLe
import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut
import QOU.Core.KashaevSaddleFloor
import QOU.Transcendental.BraidKnotOctonion.KashaevConstant

/-!
# `KashaevConstantCut`, step 7 of 10: `kashaev_mem_model_cut`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut` so that each module carries one archimedean step
(owner card 2026-12-11, "Core moves, then split per precedent"; precedent PR c32c2d784).
The file's overview is in `KashaevConstantCut.lean`, which holds step 1.

Archimedean step: T2 kashaev_mem_model_cut
-/

namespace QOU.Knot.FigureEightVolume
open Real Filter Topology

/-- **The explicit model cut.** For every `N ≥ 100` and window `W` with `12(W+1) ≤ N`,
`g_{k*}·G_N·(1 − U) ≤ ⟨4₁⟩_N ≤ g_{k*}·G_N·(1 + U)`, `U = cutU N W`. -/
theorem kashaev_mem_model_cut {N W : ℕ} (hN : 100 ≤ N) (hW : 12 * (W + 1) ≤ N) :
    kashaevProd N (5 * N / 6) * winG N * (1 - cutU N W) ≤ kashaev N
      ∧ kashaev N ≤ kashaevProd N (5 * N / 6) * winG N * (1 + cutU N W) := by
  have h := abs_le.mp (abs_kashaev_div_sub_one_le hN hW)
  have hg := kashaevProd_pos (N := N) (k := 5 * N / 6) (by omega)
  have hGpos : 0 < winG N := by
    have := gaussCoeff_pos (N := N) (by omega)
    unfold winG; have := Real.pi_pos; positivity
  have hgG : 0 < kashaevProd N (5 * N / 6) * winG N := mul_pos hg hGpos
  obtain ⟨h1, h2⟩ := h
  constructor
  · have := (le_div_iff₀ hgG).mp (by linarith : 1 - cutU N W ≤ kashaev N / (kashaevProd N (5 * N / 6) * winG N))
    linarith
  · have := (div_le_iff₀ hgG).mp (by linarith : kashaev N / (kashaevProd N (5 * N / 6) * winG N) ≤ 1 + cutU N W)
    linarith

end QOU.Knot.FigureEightVolume
