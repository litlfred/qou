# Preregistration: dn2m stage 25, is the log drift from the quantile reference far from the Fermi level?

Written 2026-12-26 and committed before any stage-25 number was computed. This is the follow-up to stage 24
(outcome X: with the smooth cutoff the edge oscillation is gone, but a drift of about 0.01 Δ̄ per window step stays,
growing like ln Λ). The coordinator asked for it, after the owner's 16:07:34Z message "I have siblings take on any
follow-up work". The conjecture is already restated on three named premises (owner card tap 21:11:49Z). This stage
changes no number of record, and **the window is not adjusted to fit anything**. Bean qou-11j1.

## Literature

The order-0 Gaussian average of a level density is biased wherever the density curves. This bias is the reason for
Strutinsky's curvature correction (Strutinsky, Nucl. Phys. A95 (1967) 420; A122 (1968) 1; Brack, Damgaard, Jensen,
Pauli, Strutinsky and Wong, Rev. Mod. Phys. 44 (1972) 320, §II.C). That correction uses Hermite polynomials up to
order 2M̄, and for an oscillator spectrum it makes the average exact on polynomials of degree < 2M̄. Production's
shell energy already uses order 6 (`_occ_and_energy`). The stage-22 quantile reference does not use it: it inverts
the plain order-0 counting function N₀(e) = Σ_k ½(1 + erf((e − ε_k)/γ)).

## Derivation (the claim)

For an oscillator-like spectrum the doublet count grows like e³. The order-0 smoothing then adds a bias
(γ²/4)·N''(e), so the reference density differs from the mean discrete density by δg ≈ (γ²/4)·g''. Near λ this is a
smooth, nearly constant relative offset. G is renormalised on the reference, so the reference's
log-divergent sum ½Σ1/E is cancelled by construction. The discrete side's sum, however, has density g instead of
g + δg, so it keeps an uncancelled piece of order Δ²·δg·ln Λ. That is a drift linear in ln Λ, coming from the levels
far from λ, which is what stage 24 saw.

If this is right, then replacing N₀ by the order-6 curvature-corrected count N₆ removes the bias to O(γ⁶) and should
remove most of the ln Λ drift. N₆ has the same width γ and the same order as production's shell energy, so no new
constant is introduced.

## Method (fixed now)

- New env value `DN2M_LN_REF=quantile6` in `deformed_oscillator_dn2.py`. It is stage 22's quantile reference, with
  the levels e_j solving N₆(e_j) = j + ½, where
  N₆(e) = Σ_k [½(1 + erf(x_k)) − (1/√π)e^{−x_k²}(a₁H₁(x_k) + a₂H₃(x_k) + a₃H₅(x_k))],
  x_k = (e − ε_k)/γ and a_m = (−1)^m/(4^m m!), exactly as in `_occ_and_energy` with order 6.
- Everything else is as in stage 24: `DN2M_LN_FP=1`, `DN2M_LN_CUT=smooth`, Λ = mw·d̃, γ = 1 (the width passed to
  `pairing_corrections`), the same index-range rule, G renormalised on the reference, and
  δP = −(E_corr(discrete) − E_corr(reference)).
- **Void rule:** if N₆ is not strictly increasing on the bisection grid of any group (checked by asserting that each
  quantile's bisection converged with N₆(lo) < j + ½ ≤ N₆(hi)), the run is void (outcome V). It is not repaired by
  changing the order or the width.

## Arm

c1bP (Thomas set, stage-19 tables, LN at its fixed point, order-6 quantile reference, smooth cutoff), at mw = 24,
32, 40, 48, 64, 80, 98 and 128, for M ≥ 48 as in stage 24. Production gets no new arm.

## Tests, on per-entry δP/Δ̄ for M ≥ 48

- **L1, log drift removed.** L(a, b) = median |δP(b) − δP(a)| / ln(b/a). It passes if L(64, 98) and L(98, 128) of
  stage 25 are each at most one third of the same quantity on the stage-24 tables (/tmp/s24-mw*).
- **T2, limit (as in stage 24).** δP∞(a, b) = δP(b) + (δP(b) − δP(a))·a/(b − a). It passes if
  median |δP∞(64, 98) − δP∞(98, 128)| ≤ 0.01 Δ̄.
- Stage 24's T1 is reported again, with the same definition, for comparison only.
- **Information only, the localisation:** for every M group at mw = 128, the mean of (q_j − e_j)/d̃ (reference minus
  discrete level, in units of the local spacing), over the levels with |ξ| < 24 d̃ ("near") and over those with
  24 d̃ ≤ |ξ| < 128 d̃ ("far"), separately above and below λ, for both N₀ and N₆. Median over groups.

## Outcomes, fixed now

- **(F)** L1 and T2 both pass. The drift came from the order-0 reference far from λ, and the window has a stable
  limit. Any change to the conjecture's premises or to numbers of record goes to Carl on a card. Scores are reported
  but play no part in the choice.
- **(P)** L1 passes and T2 fails. The cause is identified, but the limit is not yet stable at these Λ. Record it;
  nothing is adopted.
- **(N)** L1 fails. The order-0 bias far from λ is not the cause of the drift. Record it; the window stays premise W.
- **(V)** Void by the rule above. Record it; nothing is adopted.

## Amendment A1 (2026-12-26, before any δP was computed)

The first launch stopped on the code's monotonicity check. That check was stricter than the bracket check written
above: it asserted that N₆ increases on a grid running 2γ below the first quantile. No δP was computed, and no
table row was written.

Diagnosis, on three grid points (the first, the middle and the last deformation): N₆ decreases only for
e ∈ [−0.18, 0.68] ħω₀, below the lowest level (e₀ ≈ 1.50 ħω₀). There N₆ ≈ −0.04, which is the known negative
overshoot of a curvature-corrected count beneath a spectrum. Its smallest slope is −5.9·10⁻⁵. Every target j + ½
is ≥ ½, so no quantile can fall in that stretch, and the bisection of every quantile is unaffected.

The void rule is therefore applied where it has meaning: N₆ must increase at every grid point where N₆ > 0, together
with the bracket check. The order, the width, the tests and the outcomes are unchanged. The grid is evaluated in
chunks, because the first launch also ran out of memory.

## Amendment A2 (2026-12-26, before any δP was computed)

The A1 form of the rule (N₆ increasing wherever N₆ > 0) stopped the run again, still before any row was written.
A full-range scan of the first deformation shows why. N₆ wobbles by about ±0.04 around 0 below the lowest level, so
it is sometimes just above 0 there. It wobbles the same way around the total count above the top of the truncated
spectrum (e > 37.2 ħω₀, N₆ ≈ 3654.0). Neither stretch contains any target j + ½ that is solved.

The rule is therefore stated on the targets themselves: N₆ must increase at every point of a grid running from the
first solved quantile to the last (forty points per quantile), together with the bracket check. This is what
"strictly increasing on the bisection grid" was meant to say. The order, the width, the tests and the outcomes are
unchanged.
