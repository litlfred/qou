import QOU.Transcendental.MassTheory.LogEnergyUniqueness.EnergyEqMulLog

/-!
# The logarithm is the only continuous additive reading of a positive multiplicative trace

`QOU.Brings.AtomWordCut.chain_paired_tr` (#10484) shows that the paired Markov trace of a
word cut into pieces is the product of the pieces' paired traces, τ(x†x) = ∏ τ(aₖ†aₖ). The
energy bridge B = E₀·ln(τ(free)/τ(atom)) reads that product as a sum. This file proves the
one step of that reading that is a theorem: if the energy depends on the word only through a
positive value v, through a function g that is continuous on (0, ∞) and turns products into
sums, then g = c·log with c = g(e).

What this does NOT prove (these remain premises of the bridge, item 2 of
`mtower-assumed-principles`):
* that the energy depends on the word only through τ(x†x) (piece-counting functionals are
  additive too);
* that the dependence is continuous (without it any ℚ-linear map on the logarithms of the
  piece values is additive);
* which trace is read (plain or paired, and the Markov parameter);
* the constant c, i.e. the unit E₀ and its sign.

Audit: `docs/audits/2026-12-03-energy-bridge-log-uniqueness-and-eigenphase-wraps.md`.

The earlier steps of this file are a chain of modules under `LogEnergyUniqueness/`, one
archimedean step each (issue #12834).

Archimedean step: T3 mul_log_mul_add
-/

namespace QOU.MassTheory.LogEnergyUniqueness

open Real

/-- Additivity alone does not fix the constant: every `c · log` satisfies the hypotheses. -/
theorem mul_log_mul_add (c : ℝ) :
    ∀ x y, 0 < x → 0 < y → c * log (x * y) = c * log x + c * log y := by
  intro x y hx hy
  rw [log_mul hx.ne' hy.ne']
  ring

end QOU.MassTheory.LogEnergyUniqueness
