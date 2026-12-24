import Mathlib.Tactic
import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Analysis.SpecialFunctions.Sqrt
import QOU.MassTheory.MultiplicityCountingBound
import QOU.Core.MultiplicityNotExtensiveCuts

/-!
# `MultiplicityNotExtensive`, step 1 of 3: `card_ge_exp_of_linear_le_log_card`

Split from `QOU.Transcendental.MassTheory.MultiplicityNotExtensive` so that each module carries one archimedean step
(issue #12834). The file's overview is in `MultiplicityNotExtensive.lean`.

Archimedean step: T3 card_ge_exp_of_linear_le_log_card
-/

namespace QOU.Mass.MultiplicityNotExtensive

open QOU.Mass.MultiplicityCountingBound

/-! ## Part 1 — the counting bound

`MultiplicityCountingBound.abs_sum_le_card_mul` supplies `|Σ a| ≤ card · M`
over a generic linearly ordered ring: the whole multiplicity channel, for
arbitrary signs. Everything in this file turns that into an archimedean
statement about growth in `A`. -/

/-! ## Part 2 — the log form: the multiplicity surplus -/

/-- The **multiplicity surplus**: how much the sum's log-amplitude exceeds the
log-amplitude of its own largest summand. Under the archimedean bridge
(`ArchimedeanTraceBridge`) binding is `E₀` times a log-amplitude, so this is the
part of the binding that multiplicity — as opposed to any single partition's
weight — could be responsible for. -/
noncomputable def multiplicitySurplus (T M : ℝ) : ℝ :=
  Real.log T - Real.log M

/-! The bounds `0 ≤ multiplicitySurplus T M ≤ log m` (for `M ≤ T ≤ m·M`) are stated on cuts in
`QOU/Core/MultiplicityNotExtensiveCuts.lean` (`applyMono_logCut_le`,
`multiplicitySurplus_le_log_card_cut`); their `ℝ` forms were retired to fsh-guts by the
per-theorem strangler (shard S2, 2026-12-05). -/

/-! ## Part 3 — a `√` law is not a linear law, with an explicit threshold

`sqrt_lt_linear_of_sq_lt` (`c·s < a·A` for a square root `s` of `A` once `c² < a²A`) holds in
any ordered commutative ring and lives in `QOU/Core/MultiplicityNotExtensiveCuts.lean`. -/

/-- **The contrapositive with teeth.** If the multiplicity channel is to supply
a term linear in `A` at rate `a`, the number of summands must be at least
`exp (a·A)` — exponential in the nucleon count. The partitions of `3A` number
`exp(O(√A))`, so this is not a bound that a larger search could meet; it is a
bound on the index set itself. -/
theorem card_ge_exp_of_linear_le_log_card {m a A : ℝ} (hm : 0 < m)
    (h : a * A ≤ Real.log m) :
    Real.exp (a * A) ≤ m := by
  have h2 := Real.exp_le_exp.mpr h
  rwa [Real.exp_log hm] at h2

/-! ## Part 4 — the scale-free shape statement

`E₀` is undetermined (`BindingScaleCandidates`, bean `qou-v8ct`), so the
exclusion must not turn on its value. Normalise instead: let the `√` law agree
with the measured binding at one mass number, and read off what it does
everywhere else. The three statements (`sqrt_law_shortfall`, `sqrt_law_undershoots`,
`sqrt_per_nucleon_antitone`) hold for any square root `s` in an ordered commutative ring and
live in `QOU/Core/MultiplicityNotExtensiveCuts.lean`; `√` is an algebraic extension. -/

/-! ## Part 5 — the applied corollary, with Hardy–Ramanujan named

The growth bound on the partition function is classical and is **not** proved
here. It is carried as an explicit hypothesis so that the conditional is visibly
a conditional, per AGENTS.md §"Conditional-proved ≠ premise-established". -/

end QOU.Mass.MultiplicityNotExtensive
