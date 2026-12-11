import QOU.Transcendental.BraidKnotOctonion.FigureEightVolumeSaddle
import QOU.Transcendental.BraidKnotOctonion.KashaevEndpointSplit
import QOU.Transcendental.BraidKnotOctonion.LogSincNearZero

/-!
# The "Gabriel's horn" reading of the endpoint split, and the closed-form area bound

Owner idea (2026-12-04): use Gabriel's horn to give the transcendental error terms structure.
Gabriel's horn has finite volume (`Σ 1/n²` converges, weight two) and infinite area
(`Σ 1/n` diverges logarithmically, weight one).

The exact split is already on main: `KashaevEndpointSplit.sum_log_two_sin_split`,

  `Σ_{j≤k} log(2 sin(jπ/N)) = k·log(2π/N) + log k! + Σ_{j≤k} logSinc(jπ/N)`,

with `logSinc_nonpos` (`LogSincNearZero`) and the sharp asymptotic
`KashaevAsymptotic.kashaev_log_sum_asymptotic`. This file only adds the horn reading on the
squared tower term and one consequence.

* **Area (cusp) part** `k·log(2π/N) + log k!`: the log singularity at the cusp `θ = 0`,
  carried exactly by the divided powers `k!` and one `log` of the circle constant. Weight one.
* **Volume (bulk) part** `Σ logSinc`: continuous at `0`, even, nonpositive. Classically a
  convergent series of even zeta values (Euler's sine product; cited, not formalised here).

`log_kashaevProd_le_area`: every tower term is bounded **in closed form** by its area part.

Archimedean step: T2 log_kashaevProd_le_area
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset

/-- The horn split of a squared tower term, from `sum_log_two_sin_split`. -/
theorem log_kashaevProd_horn {N k : ℕ} (hkN : k < N) :
    Real.log (kashaevProd N k)
      = 2 * ((k : ℝ) * Real.log (2 * π / N) + Real.log (Nat.factorial k))
        + 2 * ∑ j ∈ Finset.Ico 1 (k + 1), logSinc ((j : ℝ) * π / N) := by
  rw [log_kashaevProd hkN, ← Finset.Ico_succ_right_eq_Icc, Order.succ_eq_add_one]
  have h := sum_log_two_sin_split (N := N) (k := k) (by omega) hkN
  simp only [mul_div_assoc] at h ⊢
  rw [h]; ring

/-- The bulk (horn volume) part is nonpositive. -/
theorem sum_logSinc_nonpos {N k : ℕ} (hkN : k < N) :
    ∑ j ∈ Finset.Ico 1 (k + 1), logSinc ((j : ℝ) * π / N) ≤ 0 := by
  apply Finset.sum_nonpos
  intro j hj
  obtain ⟨hj1, hjk⟩ := Finset.mem_Ico.mp hj
  have hN : (0 : ℝ) < N := by exact_mod_cast (by omega : 0 < N)
  have hjpos : (0 : ℝ) < j := by exact_mod_cast hj1
  have hjN : (j : ℝ) < N := by exact_mod_cast (by omega : j < N)
  apply logSinc_nonpos (by positivity)
  rw [div_lt_iff₀ hN]; nlinarith [Real.pi_pos]

/-- **Closed-form area bound.** Every tower term is bounded by its horn-area part. -/
theorem log_kashaevProd_le_area {N k : ℕ} (hkN : k < N) :
    Real.log (kashaevProd N k)
      ≤ 2 * ((k : ℝ) * Real.log (2 * π / N) + Real.log (Nat.factorial k)) := by
  rw [log_kashaevProd_horn hkN]
  linarith [sum_logSinc_nonpos hkN]

end QOU.Knot.FigureEightVolume
