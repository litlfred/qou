import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle.NegTwoCl2AtFiveSixths

/-!
# The figure-eight Kashaev saddle, all parts together

LaTeX: `\label{prop:figure-eight-kashaev-saddle}`

The four items of the proposition, collected from the modules of
`FigureEightVolumeSaddle/`.

Archimedean step: T3 `kashaev_saddle`
-/

namespace QOU.Knot.FigureEightVolume

open Real

/-- **The figure-eight Kashaev saddle**: the terms as sines and their logarithms; the
two-sided bound of `log ⟨4₁⟩_N` by the largest term; the critical points `π/3`, `5π/3`; and
the minimum of `Cl₂` on `[0, 2π]`, attained at `5π/3`. -/
theorem kashaev_saddle :
    ((∀ N k : ℕ, kashaevProd N k
        = 4 ^ k * (∏ j ∈ Finset.Icc 1 k, Real.sin (π * j / N)) ^ 2) ∧
      ∀ N k : ℕ, k < N → Real.log (kashaevProd N k)
        = 2 * ∑ j ∈ Finset.Icc 1 k, Real.log (2 * Real.sin ((j : ℝ) * (π / N)))) ∧
    (∀ (N : ℕ) (hN : 1 ≤ N),
      let M := (Finset.range N).sup' (Finset.nonempty_range_iff.mpr (by omega)) (kashaevProd N)
      Real.log M ≤ Real.log (kashaev N) ∧ Real.log (kashaev N) ≤ Real.log N + Real.log M ∧
        1 ≤ M) ∧
    (∀ θ : ℝ, 0 < θ → θ < 2 * π → (2 * Real.sin (θ / 2) = 1 ↔ θ = π / 3 ∨ θ = 5 * π / 3)) ∧
    ((∀ θ ∈ Set.Icc (0 : ℝ) (2 * π),
        -ClausenFunctionMathlibFiller.Cl_2 (π / 3) ≤ ClausenFunctionMathlibFiller.Cl_2 θ) ∧
      ClausenFunctionMathlibFiller.Cl_2 (5 * π / 3)
        = -ClausenFunctionMathlibFiller.Cl_2 (π / 3) ∧
      (∀ x ∈ Set.Icc (0 : ℝ) 1, -2 * ClausenFunctionMathlibFiller.Cl_2 (2 * π * x)
        ≤ 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)) ∧
      -2 * ClausenFunctionMathlibFiller.Cl_2 (2 * π * (5 / 6))
        = 2 * ClausenFunctionMathlibFiller.Cl_2 (π / 3)) := by
  refine ⟨⟨kashaevProd_eq_sin, fun _ _ h => log_kashaevProd h⟩,
    fun N hN => ⟨log_sup_le_log_kashaev N hN, log_kashaev_le_log_add N hN,
      one_le_sup_kashaevProd N hN⟩,
    fun _ h0 h2 => saddle_critical_point_two_pi h0 h2,
    fun _ h => neg_Cl_2_pi_div_three_le h, ?_, fun _ h => neg_two_Cl_2_le h,
    neg_two_Cl_2_at_five_sixths⟩
  have h := neg_two_Cl_2_at_five_sixths
  rw [show 2 * π * (5 / 6) = 5 * π / 3 by ring] at h
  linarith

end QOU.Knot.FigureEightVolume
