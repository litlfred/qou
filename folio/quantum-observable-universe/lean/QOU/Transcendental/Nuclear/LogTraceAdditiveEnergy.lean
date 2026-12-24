import Mathlib.Analysis.SpecialFunctions.Log.Basic
import HeckeTemperleyLieb.DisjointBlockTraceLaw

/-!
# Route L: the log-trace energy `E_κ = κ · log |tr|` is additive where `tr` is multiplicative

Bean `qou-99qc`, route L (owner-selected 2026-11-21). P1 (#8681), P2 (#8680) and P3 (#8682)
stopped at one wall: the Markov-trace mass channel `E ∝ |tr| · [N]_q!/q^N` is
**multiplicative** on split and one-strand (connected-sum) words, so the energy of a composite
is not the sum of the energies of its parts. This file proves the elementary half of the remedy
and nothing more:

* `logEnergy_mul` / `logEnergy_list_prod`: `κ · log |·|` turns a product of non-zero traces into
  a sum. This is `Real.log_mul`; it is recorded so the consumers below have a name.
* `logEnergy_tr_mul_adjoin_gen`: for **any** `MarkovTrace` over `ℝ`, an element `a` of level `n`
  and any polynomial `b` in the single generator `g n` (a one-strand join: clasp, trefoil, …),
  the log-energy of `a * b` is the sum of the two. **Unconditional**: it rests on
  `DisjointBlockTrace.tr_mul_adjoin_gen`, which is proved from the Markov axioms alone.
* `logEnergy_disjoint_of_towerSpan`: the same for every `b` in the shifted subalgebra
  (disjoint blocks), **conditional** on the unproved tower hypothesis `TowerSpan`
  (`DisjointBlockTraceLaw.lean`), which is why the name carries `_of_towerSpan`.
* `crossTerm_eq_log_ratio`: on a word that does not factorise, the energy defect is
  `κ · log |tr W / (tr a · tr b)|` — the log of the ratio P1/P2 called the cross term.
* `logEnergy_qsq_ratio`: P3's index character has `χ(p) = q² χ(n)`, so the log-energy
  difference is `κ · 2 log q`.
* `no_kappa_for_index_character`: P3's sign problem **survives** the log. With `q > 1` the
  p-over-n shift `2 log q` and the electron's `3 log q` have the same sign, so no real `κ`
  makes the proton lighter than the neutron while giving the electron positive energy.
* `markov_log_signs`: for Markov traces `0 < t_e < 1` and `0 < t_n < t_p · t_e` (the hypotheses
  the probe verifies exactly for the P2 words), the decay balance
  `κ (log t_n − log t_p − log t_e)` is positive **iff** `κ < 0`, and the electron's
  `κ log t_e` is positive **iff** `κ < 0`. So the two orderings agree with each other, and both
  require the sign **opposite** to the corpus binding convention `B = −α log μ`, `α = E₀ > 0`
  (state energy `+α log tr`).

## What this file does NOT do

It does **not** fix `κ`. Additivity is a property of `log`; it is invariant under `κ ↦ c κ`,
so no amount of additivity can select a scale or a sign. The corpus's `α = E₀` (B_sym) is a
named normalisation, and its free-energy reading has no energy spectrum
(`QOU.Mass.FreeEnergySigned`). Calling `κ · log |tr|` an energy is the route's premise, not a
result. Ground field `ℝ` throughout, because `Real.log` is archimedean (AGENTS.md §7c); the
multiplicativity inputs are the generic-ring theorems of `DisjointBlockTraceLaw.lean`.

-- Ref: [leitner2026] bean qou-99qc (route L); Jones 1987 (`jones1987`) for multiplicativity
-- of the Markov trace under connected sum, of which `tr_mul_adjoin_gen` is the one-strand case.

Archimedean step: T3 `logEnergy_mul`. The remaining 9 statement(s) of this file are one per module in the `LogTraceAdditiveEnergy/` chain; import `QOU.Transcendental.Nuclear.LogTraceAdditiveEnergy.MarkovLogSigns` for all of them.
-/

namespace QOU.QBeta.LogTraceAdditiveEnergy

open QOU.MathlibExt.DisjointBlockTrace

/-- The log-trace energy with scale `κ`. -/
noncomputable def logEnergy (κ t : ℝ) : ℝ := κ * Real.log |t|

/-- `κ · log |·|` is additive on a product of two non-zero values. -/
theorem logEnergy_mul (κ a b : ℝ) (ha : a ≠ 0) (hb : b ≠ 0) :
    logEnergy κ (a * b) = logEnergy κ a + logEnergy κ b := by
  unfold logEnergy
  rw [abs_mul, Real.log_mul (abs_ne_zero.mpr ha) (abs_ne_zero.mpr hb)]
  ring

section Markov

variable {A : Type*} [Ring A] [Algebra ℝ A] (T : QOU.MathlibExt.OcneanuTrace.MarkovTrace ℝ A)

end Markov

end QOU.QBeta.LogTraceAdditiveEnergy
