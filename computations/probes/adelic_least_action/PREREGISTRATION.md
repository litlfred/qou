# Preregistration: least action at the finite places of Q(q) (issue #21641, bean qou-0fgy)

Written 2026-12-29. Committed before the producer `adelic_least_action_probe.py` first runs.
Owner card 2026-12-29: "Merge + test finite places".

## Question

`conj:adelic-least-action` (PR #21642). For a feasible set F, its selected word w*, and a place P of
Q(q) with valuation v_P, the action is a_P(w) = -v_P(tr_M(T_w)), Markov trace with tr(1) = 1 and
z = q^3/(q^2+1). The claim is that w* minimises a_P over F at every non-cancelling place P.
At P = infinity this is `conj:least-action-principle`, which is already tested
(`computations/probes/least_action_agreement/`). Does the selected word also minimise a_P at the
other places?

## Inputs (no measured value; nothing fitted; no new reading-3 computation)

The same feasible sets as `least_action_agreement`. They are fixed before this run and are not chosen
by outcome.

- Gluon stabiliser: the 84 positive words of length 1..3 over {σ₀, σ₁, L₊ = σ₀σ₁, L₋ = σ₁σ₀} in H₃.
  The rule selects the fewest-crossing words. The selected set is the argmin of the crossing count
  (the length-1 words σ₀ and σ₁). Least action at P "holds" if every selected word attains min a_P.
- Covalent bond, positive part: for each of the four configurations of
  `h2_ruled_electron/h2-ruled-electron.witness.json`, the feasible cut-crossing bonds built from
  σ₄, σ₅, σ₆ only (reading-3 flags read from that witness). The selected bond is the fewest-crossing
  one (σ₅², from the earlier probe).
- Descriptive only: all positive words of length 0..6 in σ₁, σ₂ (H₃). For each place, report whether
  a_P is weakly monotone in the crossing count. No hypothesis is tied to this.

## Places

∞; 0; and the cyclotomic places Φ_n(q) for n = 1..12, including Φ₄ = q² + 1, a pole of z.

- v_∞(f) = -(deg numerator - deg denominator).
- v_0(f) = the order of f at q = 0 (lowest exponent of the Laurent numerator).
- v_{Φ_n}(f) = the multiplicity of Φ_n in the numerator, minus its multiplicity in the
  denominator (q²+1)^J. The denominator matters only for n = 4.

Exact integer polynomial arithmetic (Python ints), no floats.

## Non-cancelling (operational reading, fixed now)

The conjecture asks for the initial coefficients at P of the traces over F to lie in one positive
cone. The initial coefficient is the residue of f / π_P^{v_P(f)} in the residue field, with
π_∞ = 1/q, π_0 = q and π = Φ_n.

- For P ∈ {∞, 0, Φ₁, Φ₂} the residue field is Q. Call P non-cancelling on F if all initial
  coefficients have one sign.
- For Φ_n with n ≥ 3 the residue field is Q(ζ_n), and no ordering decides the question. Call P
  non-cancelling if all initial coefficients are rational and of one sign. Call it
  "cone undetermined" if some coefficient is irrational. That case is reported, not counted either
  way.

A cone closed under multiplication cannot hold a negative rational, since (-1)² = 1 and
1 + (-1) = 0. So "all negative" is read as "the cone up to the common unit -1". If that case occurs,
the results will say that the wording of `conj:adelic-least-action` needs "up to a common unit".

## Hypotheses (fixed now)

- C0 (calibration). At ∞ the selected words minimise a_∞ on both feasible sets, which reproduces
  `least_action_agreement` G1/B1.
- A1. At every non-cancelling place P in the list, the gluon selected words minimise a_P over the 84.
- A2. At every non-cancelling place P in the list, σ₅² minimises a_P over the positive feasible
  bonds, in all four configurations.

There is no predicted direction. Each (rule, place) cell is reported as holds, fails, cancelling, or
cone undetermined. A failure at a non-cancelling place is a counterexample to the conjecture as
stated, and will be reported as one. It is a scope-(a) negative for that feasible set; it is not
evidence about other sets.
