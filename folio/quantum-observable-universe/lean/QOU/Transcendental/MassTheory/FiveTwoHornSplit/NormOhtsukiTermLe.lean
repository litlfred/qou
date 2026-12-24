import QOU.Transcendental.MassTheory.FiveTwoHornSplit.KashaevProdGeMin

/-!
# `FiveTwoHornSplit`, step 15 of 20: `norm_ohtsukiTerm_le`

Split from `QOU.Transcendental.MassTheory.FiveTwoHornSplit` so that each module carries one archimedean step
(issue #12834). The file's overview is in `FiveTwoHornSplit.lean`.

Archimedean step: T3 norm_ohtsukiTerm_le
-/

namespace QOU.Knot.FiveTwoHorn

open Real QOU.Archimedean QOU.Knot.FigureEightVolume
open _root_.BlochWignerLobachevsky

theorem norm_ohtsukiTerm_le {N i j : ℕ} (hi : i < N) (hj : j < N) :
    ‖ohtsukiTerm N i j‖ ≤ (N : ℝ) ^ 2 / sinProd N (N / 6) ^ 3 := by
  have hN : N ≠ 0 := by omega
  have hs : 0 < sinProd N (N / 6) := sinProd_pos (by omega)
  -- `S_k ≥ s_N` from `S_k² = kashaevProd N k ≥ kashaevProd N (N/6) = s_N²` (algebra in Core)
  have hge : ∀ {k : ℕ}, k < N → sinProd N (N / 6) ≤ sinProd N k := fun {k} hk =>
    QOU.Core.FiveTwoHornAlgebra.le_of_sq_le hs (sinProd_pos hk) (by
      rw [sinProd_sq, sinProd_sq]; exact kashaevProd_ge_min hN hk)
  have hsi := hge hi
  have hsj := hge hj
  have hamp : 0 < ohtsukiAmp N i j := by
    unfold ohtsukiAmp
    have := sinProd_pos hi
    have := sinProd_pos hj
    have : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
    positivity
  rw [ohtsukiTerm_eq hi hj, norm_mul, norm_ohtsukiPhase, one_mul, Complex.norm_real,
    Real.norm_eq_abs, abs_of_pos hamp]
  unfold ohtsukiAmp
  apply div_le_div_of_nonneg_left (by positivity) (by positivity)
  calc sinProd N (N / 6) ^ 3 = sinProd N (N / 6) * sinProd N (N / 6) ^ 2 := by ring
    _ ≤ sinProd N i * sinProd N j ^ 2 := by
        apply mul_le_mul hsi (pow_le_pow_left₀ hs.le hsj 2) (by positivity) (by linarith)

end QOU.Knot.FiveTwoHorn
