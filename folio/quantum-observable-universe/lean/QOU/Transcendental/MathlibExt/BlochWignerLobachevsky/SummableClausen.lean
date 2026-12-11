import Mathlib.Tactic
import Mathlib.Analysis.PSeries
import QOU.Transcendental.MathlibExt.ClausenFunctionMathlibFiller
import QOU.Core.BlochWignerArgumentAlgebra

/-!
# `BlochWignerLobachevsky`, step 1 of 16: `summable_clausen`

Split from `QOU.Transcendental.MathlibExt.BlochWignerLobachevsky` so that each module carries one archimedean step
(issue #12834). The file's overview is in `BlochWignerLobachevsky.lean`.

Archimedean step: T2 summable_clausen
-/

namespace BlochWignerLobachevsky
open _root_.ClausenFunctionMathlibFiller

open Complex

/-! ## Part 1 — Clausen series infrastructure

The filler defines `Cl_2` as a `tsum` but proves nothing about convergence, so
every `tsum` manipulation below would be vacuous without this. -/

/-- **The Clausen series is summable**, by comparison with `∑ 1/(k+1)²`.
`|sin x| ≤ 1` is the only analytic input. -/
theorem summable_clausen (θ : ℝ) :
    Summable (fun k : ℕ => Real.sin (((k : ℝ) + 1) * θ) / ((k : ℝ) + 1) ^ 2) := by
  have hb : Summable (fun k : ℕ => 1 / ((k : ℝ) + 1) ^ 2) := by
    have h : Summable (fun n : ℕ => 1 / (n : ℝ) ^ 2) :=
      Real.summable_one_div_nat_pow.mpr one_lt_two
    have h2 := (summable_nat_add_iff 1).mpr h
    simpa using h2
  apply Summable.of_abs
  refine hb.of_nonneg_of_le (fun k => abs_nonneg _) (fun k => ?_)
  have hpos : (0 : ℝ) < ((k : ℝ) + 1) ^ 2 := by positivity
  rw [abs_div, abs_of_pos hpos]
  gcongr
  exact Real.abs_sin_le_one _

end BlochWignerLobachevsky
