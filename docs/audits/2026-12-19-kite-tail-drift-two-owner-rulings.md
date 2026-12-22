# Kite-tail reconciliation drift: both causes are owner rulings (bean qou-bb0i)

**Finding.** `computations/kite_tail_reconciliation.py` fails 3 of 4 assertions
when re-run on main, under either intra word (bean qou-bb0i, found in PR #15964).
The committed witness is from 2026-05-09 and was never regenerated. Two later
owner rulings, and nothing else, account for the whole difference:

1. **Markov parameter C → D** (`hecke_symbolic.z_markov`, 2026-08-09, bean
   qou-wgta; owner rulings 2026-08-09 and 2026-08-15). With `u = √q`,
   convention C contributes `(q+1) = (u^2+1)` to the denominator and convention D
   contributes `(q^2+1) = (u^4+1)`. The producer hardcodes `KITE_FACTOR = u^2+1`,
   so under D it reads kite power 0.
2. **Colour-weighted p-n interface** (`pn_convention="bring_color_weighted"`,
   owner directive 2026-06-01). This affects only the deuteron, the only one of
   the three atoms with an interface letter.

This is not an effect of the intra word, not a sympy change, and not an
unintended code change.

## Evidence (preregistered; exact sympy, no float)
Preregistration and both addenda were committed before each run:
[`PREREGISTRATION.md`](../../computations/probes/kite_tail_convention_drift/PREREGISTRATION.md).

| atom | today's main (D, colour-weighted), together \| cancel | C, colour-weighted | C, colour-blind | 2026-05-09 witness |
|---|---|---|---|---|
| p | `4u^18(u^4+1)^2` \| same | `4u^19(u^2+1)^2` \| `4u^19(u^2+1)` | — | `4u^19(u^2+1)^2` \| `4u^19(u^2+1)` |
| n | `4u^18(u^4+1)^2` \| `4u^18` | `4u^19(u^2+1)^2` \| `4u^19(u^2+1)` | — | same as p |
| d | `192u^46(u^4+1)^5` \| `192u^46(u^4+1)^3` | `192u^48(u^2+1)^5` \| `…^3` | `32u^40(u^2+1)^5` \| `…^3` | `32u^40(u^2+1)^5` \| `…^3` |

- P1 (C alone reproduces the old witness): holds for p and n, fails for d.
- P4 (C plus the colour-blind p-n letter reproduces d): holds exactly.
- P2 (under D the un-reduced power of `(u^4+1)` is `3A−1`): holds, 2/2/5. This
  is the `D(u) = u^e (u^4+1)^{n-1}` that `prop:full-pole-structure-mass-trace`
  already states at `z = q^3/(q^2+1)`.
- P3 (under D the prefactor and u-shift do not match PR #545's `2^(2A+1)·u^shift`):
  holds. PR #545's prefactor and shift are convention-C statements.

Outputs: [`probe.out.txt`](../../computations/probes/kite_tail_convention_drift/probe.out.txt),
[`probe_pn.out.txt`](../../computations/probes/kite_tail_convention_drift/probe_pn.out.txt).

## What it means
The producer is a convention-C, colour-blind reconciliation of the PR #545 / #546
dispute from May. Its assertions test C-era objects (the `(u^2+1)` kite factor and
PR #545's `(1+u^2)^(3A−1)`), so under the current rulings they cannot pass. Under
D, the "kite power drops under cancel" assertion also fails for the proton,
because there is no common `(u^4+1)` factor to cancel. Nothing on the paper side
depends on it: the witness is `auditOnly`, and no content block's `.ts` cites it.
The corpus claim it once supported is stated correctly for D in
`prop:full-pole-structure-mass-trace`.

## Owner decision and the rescope
The owner chose to rescope the producer to convention D (card tap 2026-12-19
15:18:52Z; row in `docs/coordination/owner-rulings.md`). The producer now
uses the kite factor `u^4+1` and asserts, on the un-reduced form, that each
atom's denominator is `c·u^e·(u^4+1)^(3A−1)` with `c` a positive integer.
The reduced form is recorded as data only. PR #545's prefactor and shift
assertions are dropped. Regenerated witness: 6 of 6 assertions pass
(proton `4u^18(u^4+1)^2`, neutron `4u^18(u^4+1)^2`, deuteron
`192u^46(u^4+1)^5`).
