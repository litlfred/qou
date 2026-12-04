import QOU.Transcendental.BraidKnotOctonion.KashaevSharpBand
import QOU.Transcendental.MassTheory.Fig8SmallStatements

/-!
# What a relation between `π` and `Vol(4₁)` would force on the folded-tetrahedra tower

Owner request (2026-12-04): restate the small open rungs "in terms of what fails, for example
in tetrahedra folding around a torus vs an embedded U(1)".

The 4₁ tower is the Kashaev sum `J_N = Σ_k ∏_{j ≤ k} |1 − ζ_N^j|²`: at each level a totally
positive cyclotomic integer, built only from points of the circle `U(1)` (the roots of unity
`ζ_N^j`). Each term is a square, one factor per regular ideal tetrahedron of the folded pair;
their cusp links tile the boundary torus. `Vol(4₁)` appears only as the growth rate:
`J_N ≈ e^{N·Vol/2π}` (`log_kashaev_sub_vol_band`, explicit for `N ≥ 36`).

The small rungs of `Fig8SmallStatements` then read as statements about that growth rate:

* `growth_of_linear_relation`: if `a + bπ + c·Vol = 0` with `a, b, c ∈ ℚ`, `c ≠ 0` (a failure
  of `Fig8LinIndep`), the folded tower grows at the rate `−(a + bπ)/(2πc) = −a/(2πc) − b/(2c)`
  per level, inside the same explicit band. That rate is built from the circle alone (`1` and
  `1/π`): the tetrahedra would contribute no growth beyond what the `U(1)` data already give.
* `growth_of_rational_vol`: if `Vol = r ∈ ℚ` (a failure of irrationality), the growth rate is
  `r/(2π)`, a rational multiple of `1/π`: one circle's worth.

Each statement is a substitution into the proved band; no relation is assumed to hold, and
nothing here proves one fails. The point is that each open rung is now a statement about the
exponential growth of a sequence of cyclotomic integers, with an explicit error at every
level.

Archimedean step: T2 growth_of_linear_relation
-/

namespace QOU.Archimedean.Fig8Motive

open Real QOU.Knot.FigureEightVolume

/-- **A linear relation becomes a circle-only growth rate.** If `a + bπ + c·Vol(4₁) = 0` with
`c ≠ 0`, then for every `N ≥ 36` the folded tower `log J_N` sits within the sharp band of
`N·(−(a + bπ)/c)/(2π)`. -/
theorem growth_of_linear_relation {a b c : ℚ} (hc : c ≠ 0)
    (hrel : (a : ℝ) + (b : ℝ) * π + (c : ℝ) * VOL_4_1 = 0) {N : ℕ} (hN : 36 ≤ N) :
    bandCentre N - bandPeakErr N + Real.log (bandLowerIndex N) - 1
        ≤ Real.log (kashaev N) - (N : ℝ) * (-((a : ℝ) + (b : ℝ) * π) / (c : ℝ)) / (2 * π)
      ∧ Real.log (kashaev N) - (N : ℝ) * (-((a : ℝ) + (b : ℝ) * π) / (c : ℝ)) / (2 * π)
        ≤ bandCentre N + bandPeakErr N
            + Real.log (kashaevUpperConst N (bandUpperSplit N)) := by
  have hc' : (c : ℝ) ≠ 0 := by exact_mod_cast hc
  have hV : VOL_4_1 = -((a : ℝ) + (b : ℝ) * π) / (c : ℝ) := by
    field_simp
    linear_combination hrel
  rw [← hV]
  exact log_kashaev_sub_vol_band hN

/-- **A rational volume becomes a rational multiple of `1/π` as growth rate.** -/
theorem growth_of_rational_vol {r : ℚ} (hr : VOL_4_1 = (r : ℝ)) {N : ℕ} (hN : 36 ≤ N) :
    bandCentre N - bandPeakErr N + Real.log (bandLowerIndex N) - 1
        ≤ Real.log (kashaev N) - (N : ℝ) * (r : ℝ) / (2 * π)
      ∧ Real.log (kashaev N) - (N : ℝ) * (r : ℝ) / (2 * π)
        ≤ bandCentre N + bandPeakErr N
            + Real.log (kashaevUpperConst N (bandUpperSplit N)) := by
  rw [← hr]
  exact log_kashaev_sub_vol_band hN

/-- A failure of the linear rung is exactly such a relation with `c ≠ 0` or a relation
`a + bπ = 0` with `(a, b) ≠ 0`; the latter is excluded once `π` is irrational. So a failure of
`Fig8LinIndep` produces the circle-only growth rate of `growth_of_linear_relation`. -/
theorem exists_linear_relation_of_not_linIndep (h : ¬ Fig8LinIndep) :
    ∃ a b c : ℚ, (a, b, c) ≠ (0, 0, 0) ∧
      (a : ℝ) + (b : ℝ) * π + (c : ℝ) * VOL_4_1 = 0 := by
  unfold Fig8LinIndep at h
  rw [Fintype.linearIndependent_iff] at h
  push_neg at h
  obtain ⟨g, hg, i, hi⟩ := h
  refine ⟨g 0, g 1, g 2, ?_, ?_⟩
  · intro h0
    simp only [Prod.mk.injEq] at h0
    obtain ⟨h0, h1, h2⟩ := h0
    fin_cases i <;> simp_all
  · simpa [Fin.sum_univ_three, Rat.smul_def] using hg

end QOU.Archimedean.Fig8Motive
