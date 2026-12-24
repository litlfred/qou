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

## 5. Backup variant: derived q0 sensitivity, and literature checks

**Derived sensitivity** ([`q0_sensitivity_probe.py`](../../computations/probes/beta_log_coordinates/q0_sensitivity_probe.py), output beside it). The production strong binding (`strong_contact_budget_mev`, with the nucleon masses recomputed at the perturbed q0) was re-evaluated at q0(1 ± 1e-8), 60 dps, for six parent/daughter pairs from A = 3 to A = 90. Result: `d ln B_strong / d ln q0 = 12.02` to `12.05`, falling slowly with A, for parent and daughter alike; parent and daughter agree to `1e-3` relative, and `d ln|dB_strong| / d ln q0 = 12.00` for the four pairs with nonzero strong difference. So (a) the assumed s = 10 of PR 12489 is low by `1.2` for the strong part, and (b) the shared-sensitivity best case is the right one for the strong part (the sensitivities are common mode). **Limits:** the corpus Coulomb and the shell term are not perturbed (they depend on q0 through alpha and the pion length and were not rewritten here), the pairs with equal strong budgets (`3H/3He`, `14C/14N`) give a zero difference by isospin symmetry, and six pairs are a sample. Effect on the floor: F2 naive becomes about `2.2e-9`, best case about `8e-12`, against `2.1e-3`; the conclusion of section 3 is unchanged.

**Literature checks (against sources, 2026-12-06).** Wikipedia's [Formal group law](https://en.wikipedia.org/wiki/Formal_group_law) states that the logarithm gives a strict isomorphism of a formal group law (over a ring containing the rationals) with the additive law; Lazard's universal ring is a polynomial ring over the integers on generators of degrees 2, 4, 6, ...; I did not locate the rational-algebra qualifier as a verbatim sentence in the page text I read. The ISO/BIPM [GUM, Annex E](https://www.iso.org/sites/JCGM/GUM/JCGM100/C045315e-html/C045315e_FILES/MAIN_C045315e/AE_e.html) describes the first-order Taylor expansion giving the law of propagation of uncertainty, with covariance and correlation terms; the displayed formula did not survive extraction. Both support sections 0 and 3. The variance-stabilising remark on log transforms was not checked against a source.

## 6. Where in the model the differential error sits

Probe [`error_localisation_probe.py`](../../computations/probes/beta_log_coordinates/error_localisation_probe.py), output `error-localisation.out.json`. R = dB_pred - dB_AME (MeV) over the same 1009 transitions, rms `7.264` MeV (matches the composite error split). Diagnostic shapes, least squares in mpmath, scope (a): they locate the error, they are not model inputs and not a fit of the model.

| Piece of R | Share of the mean square of R | Where it lives |
|---|---|---|
| Constant offset (mean `+5.83` MeV) | `0.643` | A-dependence of the missing symmetry energy (see `composite-qbeta-ablation`); strong part in `TetrahedralSimplicialEvaluator.strong_contact_budget_mev` (contact budget, PR 12144 / 12127) |
| Isospin asymmetry slope, change of `(N-Z)^2/A`, coefficient `+13.8` MeV | `0.131` | Same strong part: no symmetry-energy term in `B_pred` |
| Pairing, change of `delta/sqrt(A)`, coefficient `-8.07` MeV | `0.032` | No pairing term in `B_pred`; scale is a Reading only (bean qou-r6r0) |
| Coulomb, change of `Z(Z-1)/A^(1/3)`, coefficient `+0.11` | `0.012` | `computations/coulomb_energy.py`, `coulomb_energy_mev` (PR 11007, 11819) |
| Shell (distance to magic numbers) | `0.0002` | `computations/nuclear_shell_term.py`, folded-Yukawa `ShellTerm` (included in `B_pred` for `A >= 16`) |
| Per-nuclide scatter, not carried by any shape | `0.182` | not localised (consistent with PR 12046, residual not shell-localised) |

Of the centred variance (after the constant): asymmetry `0.367`, pairing `0.089`, Coulomb `0.032`, shell `0.0007`, scatter `0.511`. Each shape alone explains `0.367 / 0.029 / 0.019 / 0.008`; the asymmetry share is order independent, the pairing and Coulomb shares overlap with it. The correlation of R with the model's own Coulomb change is `0.14`, so the model Coulomb is not the main error. Reading: the error in `e_p - e_d` is chiefly the missing symmetry-energy structure (constant plus asymmetry slope, 77% of the mean square), then per-nuclide scatter (18%); pairing, Coulomb and shell together are about 4%.
