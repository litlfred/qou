import QOU.Core.PolylogStep
import QOU.Transcendental.Realisation.CutRealisation
import Mathlib.NumberTheory.LSeries.RiemannZeta
import Mathlib.Analysis.PSeries

/-!
# QOU.Transcendental.Bridges.Periods.Zeta — `riemannZeta n` names the `ζ(n)` cut

Owner, 2026-12-04 (Carl, card "Build the tiny-Transcendental layout", and the
family split 20:50Z): `ζ(n)` at an integer `n ≥ 2` is a **period**
(`Bridges/Periods/`), `ζ(n) = Li_n(1)`.

Human statement: for every integer `n ≥ 2`, Mathlib's `riemannZeta n` is the real
point of the located cut of `Σ_{k<m} 1/(k+1)ⁿ`, with error at most `2/(m+1)`
(`riemannZeta_eq_value`). Only the integer values are named here; the
continuation in `s` is T1 and stays with the RH thread.

Archimedean step: T2 riemannZeta_eq_value

No `sorry`, no axiom, no empirical input.
-/

namespace QOU.Transcendental.Bridges.Periods.Zeta

open QOU.Core.PolylogStep QOU.Core.ArchimedeanStep
open QOU.Transcendental.Realisation.CutRealisation Filter Finset

/-- **Bridge.** For integer `n ≥ 2`, `riemannZeta n = value (zetaStep n)`. -/
theorem riemannZeta_eq_value (n : ℕ) (hn : 2 ≤ n) :
    riemannZeta n = (value (zetaStep n hn) : ℂ) := by
  have hb : Summable fun k : ℕ => 1 / ((k : ℝ) + 1) ^ n := by
    have := (summable_nat_add_iff 1).mpr (Real.summable_one_div_nat_pow.mpr (by omega : 1 < n))
    simpa using this
  have hlim := hb.hasSum.tendsto_sum_nat
  have h3 := tendsto_realise (zetaStep n hn)
  have h4 : (fun m => ((zetaStep n hn).realStage m : ℝ)) =
      fun m => ∑ k ∈ range m, 1 / ((k : ℝ) + 1) ^ n := by
    funext m
    rw [zetaStep, liStep_realStage]
    push_cast
    refine Finset.sum_congr rfl fun k _ => ?_
    rw [liCoeff]
    push_cast
    ring
  rw [h4] at h3
  have hv : value (zetaStep n hn) = ∑' k : ℕ, 1 / ((k : ℝ) + 1) ^ n :=
    tendsto_nhds_unique h3 hlim
  rw [hv, Complex.ofReal_tsum,
    zeta_eq_tsum_one_div_nat_add_one_cpow (by simp; exact_mod_cast (by omega : 1 < n))]
  refine tsum_congr fun k => ?_
  push_cast
  rw [Complex.cpow_natCast]

end QOU.Transcendental.Bridges.Periods.Zeta
