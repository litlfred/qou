import QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint
import QOU.Transcendental.BraidKnotOctonion.FigureEightVolume
import QOU.Transcendental.MathlibExt.RootsOfUnityProduct

/-!
# `KashaevProdEndpoint`, step 2 of 5: `kashaevProd_endpoint`

Split from `QOU.Transcendental.BraidKnotOctonion.KashaevProdEndpoint` so that each module carries one archimedean step (owner card
2026-12-11, "Core moves, then split per precedent"). The overview is in the root file, which
holds step 1. Names and namespaces are unchanged.

Archimedean step: T3 kashaevProd_endpoint
-/


namespace QOU.Knot.FigureEightVolume

open Real


/-- **`kashaevProd N (N-1) = N²`** — exact, for every `N ≠ 0`.

The far endpoint of the Kashaev product in closed form, from
`∏_{j=1}^{N-1} 2 sin(jπ/N) = N`.  Equivalently `s_{N-1} = −log N`. -/
theorem kashaevProd_endpoint {N : ℕ} (hN : N ≠ 0) :
    kashaevProd N (N - 1) = (N : ℝ) ^ 2 := by
  have hIcc : Finset.Icc 1 (N - 1) = Finset.Ico 1 N := by
    ext j
    simp only [Finset.mem_Icc, Finset.mem_Ico]
    omega
  unfold kashaevProd
  rw [hIcc]
  calc ∏ j ∈ Finset.Ico 1 N, (2 - 2 * Real.cos (2 * π * j / N))
      = ∏ j ∈ Finset.Ico 1 N, (2 * Real.sin ((j : ℝ) * π / N)) ^ 2 :=
        Finset.prod_congr rfl (fun j _ => kashaev_factor_eq_sin_sq N j)
    _ = (∏ j ∈ Finset.Ico 1 N, (2 * Real.sin ((j : ℝ) * π / N))) ^ 2 :=
        Finset.prod_pow _ _ _
    _ = (N : ℝ) ^ 2 := by
        rw [MathlibExt.prod_two_sin_pi_div N hN]


end QOU.Knot.FigureEightVolume
