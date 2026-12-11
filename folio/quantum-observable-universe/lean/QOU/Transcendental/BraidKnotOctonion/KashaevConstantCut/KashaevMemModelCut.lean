import QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut.AbsKashaevDivSubOneLe

/-!
# `kashaev_mem_model_cut`

One link of `QOU.Transcendental.BraidKnotOctonion.KashaevConstantCut`:
The 4₁ constant as an explicit per-level cut.
Each module of `QOU/Transcendental/` carries one archimedean
statement (`qou-lean-rules` §7e, owner 2026-12-04), so the file is a chain of modules;
statement and proof are unchanged from the single-file version.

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
