import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeLiterature
import QOU.Transcendental.BraidKnotOctonion.BorromeanVolume.TendstoLogBorromeanKashaevVol
import QOU.Transcendental.BraidKnotOctonion.KashaevThreeHalvesBand
import QOU.Transcendental.BraidKnotOctonion.BorromeanThreeHalvesBand

/-!
# The volume conjecture for the figure-eight knot and the Borromean rings

LaTeX: `\label{thm:volume-conjecture-figure-eight-borromean}`

Both limits of the theorem, with the bounds at every level, in one statement, for the invariants given by their explicit
finite sums at `ζ_N = e^{2πi/N}`. `kashaev N` is the value at `ζ_N` of the figure-eight
element of the Habiro ring (`kashaev_eq_evalRoot`), and `borromeanKashaev N` is the
positive sum that Habiro's cyclotomic formula gives for the Borromean rings.

Archimedean step: T3 `volume_conjecture_figureEight_borromean`
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- **The volume conjecture for `4₁` and for the Borromean rings.** The figure-eight
invariant is the sum `Σ_{k<N} ∏_{1≤j≤k} |1 - ζ_N^j|²`, and
`(2π/N) log ⟨4₁⟩_N → 2 Cl₂(π/3)`, `(2π/N) log ⟨B₃⟩_N → 8 Cl₂(π/2)`. At every level the
logarithm is `N·Vol/2π + (3/2) log N` up to `[-3, 4]` for `N ≥ 36`, and up to `5` for
`N ≥ 400`. -/
theorem volume_conjecture_figureEight_borromean :
    (∀ N, kashaev N = ∑ k ∈ Finset.range N, ∏ j ∈ Finset.Icc 1 k, ‖1 - kashaevRoot N ^ j‖ ^ 2) ∧
    Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (kashaev N))
      Filter.atTop (nhds (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3))) ∧
    Filter.Tendsto (fun N : ℕ => (2 * π / (N : ℝ)) * Real.log (borromeanKashaev N))
      Filter.atTop (nhds (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2))) ∧
    (∀ N : ℕ, 36 ≤ N →
      -3 ≤ Real.log (kashaev N) - N * (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)) / (2 * π)
          - 3 / 2 * Real.log N ∧
      Real.log (kashaev N) - N * (2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)) / (2 * π)
          - 3 / 2 * Real.log N ≤ 4) ∧
    (∀ N : ℕ, 400 ≤ N →
      |Real.log (borromeanKashaev N) - N * (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)) / (2 * π)
          - 3 / 2 * Real.log N| ≤ 5) := by
  refine ⟨fun N => ?_, kashaev_saddle_volume, tendsto_log_borromeanKashaev_vol,
    fun N hN => log_kashaev_three_halves_band hN, fun N hN => ?_⟩
  swap
  · have h := abs_log_borromean_three_halves_le hN
    rwa [show 4 * (N : ℝ) * ClausenFunctionMathlibFiller.Cl_2 (π / 2) / π
      = N * (8 * ClausenFunctionMathlibFiller.Cl_2 (π / 2)) / (2 * π) by field_simp; ring] at h
  rw [kashaev_eq_sum]
  refine Finset.sum_congr rfl fun k _ => Finset.prod_congr rfl fun j _ => ?_
  have hj : kashaevRoot N ^ j = Complex.exp ((2 * π * j / N : ℝ) * Complex.I) := by
    rw [kashaevRoot, ← Complex.exp_nat_mul]; congr 1; push_cast; ring
  rw [hj, ← Complex.normSq_eq_norm_sq, Complex.normSq_apply, Complex.sub_re, Complex.sub_im,
    Complex.exp_ofReal_mul_I_re, Complex.exp_ofReal_mul_I_im, Complex.one_re, Complex.one_im]
  nlinarith [Real.sin_sq_add_cos_sq (2 * π * j / N)]

end QOU.Knot.FigureEightVolume
