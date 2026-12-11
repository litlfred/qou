import QOU.Transcendental.BraidKnotOctonion.KashaevHornSplit.SumLogSincNonpos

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

The earlier statements of this file are a chain of modules under
`KashaevHornSplit/`, one archimedean statement each (`qou-lean-rules` §7e).
-/

namespace QOU.Knot.FigureEightVolume

open Real Finset

/-- **Closed-form area bound.** Every tower term is bounded by its horn-area part. -/
theorem log_kashaevProd_le_area {N k : ℕ} (hkN : k < N) :
    Real.log (kashaevProd N k)
      ≤ 2 * ((k : ℝ) * Real.log (2 * π / N) + Real.log (Nat.factorial k)) := by
  rw [log_kashaevProd_horn hkN]
  linarith [sum_logSinc_nonpos hkN]

end QOU.Knot.FigureEightVolume
