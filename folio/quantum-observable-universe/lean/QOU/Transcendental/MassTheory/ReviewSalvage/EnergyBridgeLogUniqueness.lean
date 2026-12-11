import QOU.Transcendental.MassTheory.ReviewSalvage.EnergyBridgeLogUniqueness.EqMulLogOfContinuousOn

/-!
# Continuous log-uniqueness for the energy bridge (review-salvage P1)

Probe-side Lean for `docs/audits/2026-12-03-review-salvage.md` §P1. Not a content block.

The energy bridge (ACCURACY Row 9b) uses `E = c · ln τ(x†x)`. The 2026-12-03 vetting
(`energy-bridge-decay-phase/findings.md`) found that the logarithm is forced only under named
premises. This file proves the Cauchy step:

* `eq_mul_log_of_continuousOn`: a function `g` continuous on `(0, ∞)` with
  `g(xy) = g x + g y` for `x, y > 0` is `g x = g(e) · log x`;
* `energy_eq_c_log`: an energy that **factors through** a positive trace value
  (`E w = g (τ w)`) with such a `g` is `c · log τ`, `c = g(e)`;
* `energy_additive`: it is then additive on any pair where `τ` is multiplicative.

What it does **not** give: the value or sign of `c`, nor which trace (plain `|τ(x)|`, paired
`τ(x†x)`, or another Markov parameter) — each satisfies the same hypotheses. The premises
"factors through `τ`" and "continuous" are hypotheses here, not derived.

Base ring `ℝ`: continuity and `Real.log` are archimedean (§7c).

The earlier steps of this file are a chain of modules under `EnergyBridgeLogUniqueness/`, one
archimedean step each (issue #12834).

Archimedean step: T3 energy_eq_c_log
-/

namespace QOU.MassTheory.ReviewSalvage

open Real

/-- **Energy bridge, conditional form.** If the energy factors through a positive trace
value and the factor `g` is continuous and product-to-sum, then `E = c · log τ`. -/
theorem energy_eq_c_log {W : Type*} (τ E : W → ℝ) (g : ℝ → ℝ)
    (hfac : ∀ w, E w = g (τ w)) (hpos : ∀ w, 0 < τ w)
    (hg : ContinuousOn g (Set.Ioi 0)) (hadd : MulToAddOnPos g) :
    ∀ w, E w = g (exp 1) * log (τ w) := fun w => by
  rw [hfac]; exact eq_mul_log_of_continuousOn hg hadd _ (hpos w)

end QOU.MassTheory.ReviewSalvage
