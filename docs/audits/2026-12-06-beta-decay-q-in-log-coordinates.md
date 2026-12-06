# Beta-decay Q as a group-law quotient in log coordinates: does it reduce propagated error?

Date 2026-12-06. Scope: audit and preregistered test only (scope-(a) result). No compute wired, no scorecard row changed. Probe, preregistration and witness: [`computations/probes/beta_log_coordinates/`](../../computations/probes/beta_log_coordinates/). 1009 beta-minus transitions, AME2020 and the production binding column of `mass-table-comprehensive`.

## 0. Literature first (from memory, not re-verified against sources)

* First-order (GUM / Jacobian) error propagation is coordinate invariant: for Q = f(x), delta Q = f'(x) delta x, and under a smooth change of coordinate x = g(y) the chain rule returns the same delta Q. A reparametrisation alone cannot change a propagated error; it can only change numerical conditioning in finite precision and the shape of the error distribution (the log transform is the standard variance-stabilising choice for multiplicative errors).
* Over a Q-algebra every one-dimensional formal group law is isomorphic to the additive one through its logarithm (Lazard; see [`2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md`](2026-12-06-quantum-hyperbolic-functions-and-formal-group-laws.md) section 0). So q, ln q and o = tanh ln q coordinates carry the same real-number content.
* Differences of nearly equal quantities lose relative accuracy only when their errors are independent; correlated (common-mode) errors cancel in the difference. That is the only lever, and it is about the error's structure, not about the coordinates.

## 1. Setup (exact)

Q = Q_n - dB, dB = B_p - B_d, rho = B_d/B_p, so dB = B_p (1 - rho). With e_p, e_d the relative binding errors,

d(dB) = dB e_p + B_d (e_p - e_d).

First term: common mode, amplification |dB|/Q. Second: differential, amplification B_d/Q.

## 2. Results (witness `beta-log-coordinates.witness.json`)

| Test | Result |
|---|---|
| T1 coordinate invariance: dQ/d rho transported through ln rho and o = (1-rho)/(1+rho) | agrees with the exact value B_p to `7e-37` (60 dps), pass |
| T2 median relative binding error | parent `5.40%`, daughter `5.99%`, correlation `0.733` |
| T2 median of the difference e_p - e_d | `0.563%`, ten times smaller than either |
| T2 median Q error from the common part | `4.0%` |
| T2 median Q error from the differential part | `118%` (amplification B_d/Q about `221` times `0.56%`) |
| T2 share of squared Q error | common `5e-5`, differential `1.004`, cross `-0.004` |
| T3 amplification B/Q median / best-case |dB|/Q | `221` / `0.85`; best-case reduction factor `272` |
| T3 calibration floor F2 (assumed s = 10), naive / best case | `1.8e-9` / `7.0e-12`, against AME resolution of Q `2.1e-3` |

## 3. Reading

1. **The coordinate change does not reduce the propagated error.** T1: it is an identity of first-order propagation. A quotient `B_p (1 - rho)` with `rho` read in log or hyperbolic coordinates is the same function.
2. **The part that can cancel already does.** The uniform deficit of the production binding is common to parent and daughter (correlation `0.73`, difference ten times smaller than either error) and contributes only `5e-5` of the squared Q error. A common-mode-free quotient form would remove that and nothing else.
3. **The error is in the differential part**: `e_p - e_d`, the isospin slope of the model, amplified by `B_d/Q` about `221`. Staying in the algebra does not help unless the model computes `rho` (equivalently `ln rho`) more accurately than it computes the two bindings; to land a 1% Q the log-ratio must be right to about `0.0045%`.
4. **The calibration (input) error is not the limit.** The best case, shared sensitivity to q0, lowers the F2 amplification by `272` (from `B/Q` to `|dB|/Q`), but F2 was already about `1e6` below the AME floor, so the floor of ACCURACY.md section 1b does not move. The s = 10 sensitivity is an assumption (as in PR 12489), not derived.
5. Expectation recorded in advance that the parent and daughter errors correlate above `0.9` **failed** (`0.733`); this does not change the reading, the differential part still carries essentially all squared error.

## 4. What remains a live lead

A model that supplies `ln rho` directly, with the cancellation done in the trace algebra before any binding is formed (for example `ln tr_M(W_d) - ln tr_M(W_p)` as a single log-trace quotient), is a different model, not a change of coordinates. Whether its error in `ln rho` is below `0.0045%` is the open question; nothing here tests it. Not wired, not Conditional, no Lean class.
