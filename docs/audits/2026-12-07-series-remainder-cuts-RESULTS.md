# Results: exact remainders for three truncated-series families (bean qou-sdx9)

Preregistration: [`2026-12-07-series-remainder-cuts-PREREGISTRATION.md`](2026-12-07-series-remainder-cuts-PREREGISTRATION.md),
committed before any probe or proof. PR #12701, issue #12700.

## Outcome against the preregistration

| # | Expected | Result |
|---|---|---|
| 1 | Hasse series, real `s > 0`: `0 ≤ D_{n+1} ≤ D_n ≤ 1`, so `η(s) − S_N ∈ [0, 2^{−N} D_N(s)]` | **Proved.** `HasseDifferenceNonneg.D_nonneg_antitone` (T3: Sondow's box integral of a positive function), `Core.AntitoneWeightedTail.weighted_tail_le` (algebra, ordered ring), `HasseGeometricCut.eta_geometric_cut` (T2: `(1 − 2^{1−s}) ζ(s)` is the real sum and lies in the cut, `s ≠ 1`). Not refuted: exact check at `s = 1, 2, 3, 4, 7`, `n < 40`. |
| 2 | Renewal `≤ ρᴺ (1 − ρʲ) B`; slot `≤ |h| K |x| qi^{2N+1}/(1 − qi²)` | **Proved,** over an ordered commutative ring: `RenewalTail.obs_tail_le`, `obs_tail_le'`, and `slot_tail_le` in the division-free form `(1 − qi²)·|tail| ≤ |h| K |x| qi^{2N+1}`. |
| 3 | Euler q-exponential: Python for `eRate` only | **Done.** `series_cuts.euler_qexp_cut` (Fraction) and `euler_qexp_ball` (Arb, for an `mpf` argument read exactly). |

All Lean: no `sorry`, `#print axioms` = `propext, Classical.choice, Quot.sound`; checked with
`lean -DautoImplicit=false -s 65536` on the full import cone. `strangler-ratchet-diff.py`
clean (9 ratchets); `nonexact-compute-audit.py --check` green; KG check passes.

The `C/(N+1)` rate (`HasseRate`, from the Hasse branch carried here) stays the statement for
every complex `s`. For compute it is too slow (one part in `10^{15}` needs `N ≈ 10^{15}`);
the geometric cut needs `N ≈ 50`.

## Python

`tools/qou-substrate/python/qou_substrate/series_cuts.py`: `hasse_eta_cut`, `hasse_zeta_cut`,
`hasse_eta_cut_to` (integer `s`, rational intervals), `renewal_cut`, `slot_cut`,
`euler_qexp_cut`, `euler_qexp_cut_to`, `euler_qexp_ball`, `euler_qexp_value`. 51 tests
(`tools/qou-substrate/tests/test_series_cuts.py`); mpmath appears there only as a check.

## Converted call sites

| Site | Before | After | Effect |
|---|---|---|---|
| `computations/probes/peter_weyl_haar_and_qhankel_probe.py` `q_exp_euler` | Euler series stopped when the last term `< 10^{−(dps−5)}` (no remainder) | `euler_qexp_value` (certified) | identity residuals ~100× smaller (inversion `7.4e−91 → 6.5e−93`), 4× faster |
| `computations/probes/keystone_qhankel_eq2_vacuum_row.py` `qpoch_inf` | 400 factors of `(a; q)_∞`, no remainder | `euler_qexp_value` (certified) | printed roots and verdict identical |

The keystone witness was not regenerated in this container: its environment block would drop
`pyhecke_native`, `scipy`, `sympy` (not installed here), and the numbers are unchanged.

## What this does not cover

The audit's `truncation` cluster counts identifiers containing `trunc` (474 hits). Most are
exact formal-power-series truncations (a polynomial cut at degree `D`, a root-of-unity
truncation), which need no remainder. The numeric series cut at a fixed order without that
identifier (`while abs(t) < tol` loops, `terms=400` products) are not counted by the audit; the
helpers above apply to those in the three families. Sites in other families (Borel–Padé,
state integrals, `Li₂^q` at `q > 1`) are out of scope here.
