# Preregistration: `e⁻V³` and the W* loop as main's bound-electron words (bean `qou-sbgk`)

Date 2026-12-26. The definitions are the owner's ruling of the same day
(`docs/coordination/owner-rulings.md`, card tap 12:08:17Z, option "Adopt main's words").

## Definitions (a reading, fixed by that ruling)

On four strands (`0-based` generators `σ₀, σ₁, σ₂`, strand 3 the electron):

* `e⁻V³ := V³·σ₂²`, the γγ clasp of `NPBoundElectronMarkovRatios.lean`;
* `W* loop := V³·J`, `J = σ₂σ₁σ₀σ₀σ₁σ₂`, the Hopf loop of the same file.

The functional is unchanged from `PREREGISTRATION.md`: the convention-D trace with the flavour
split on strands 0–2, and the spectator strand traced with its own `K`.

## Disclosure

These values were already seen once, in an exploratory run on 2026-12-26 (recorded in bean
`qou-sbgk`, 12:15Z), before this file existed. So this is a written record of that run, and
not a blind prediction. No definition or functional is changed after that run.

## Predictions

* **E1.** `R(e⁻V³)(1) = 3/4`. The bean's `1/4` is therefore not reproduced.
* **E2.** `R(W* loop)(1) = 3/4`, agreeing with the bean.
* **E3.** Each of the following has the stated closed form, so the probe can check them as
  identities:
  * clasp: `−(q+1)(q¹⁶ − 3q¹⁴ + 2q¹² + q¹⁰ − 13q⁸ + 13q⁶ − 11q⁴ + 5q² − 1) / (q³(2q−1)(q²+1)⁴)`;
  * loop: `−(q+1)(q¹⁶ − q¹⁴ − 4q¹² + 3q¹⁰ − 9q⁸ + 8q⁶ − 7q⁴ + 4q² − 1) / (q(2q−1)(q²+1)⁴)`.
* **E4.** Both stay `≤ 3/4` for real `q ≥ 1`. This is checked on the closed form by sign of
  `3/4 − R(q)` on an exact rational grid `q ∈ {1, 11/10, 6/5, 3/2, 2, 3, 10}`. It is a sample,
  not a proof.
