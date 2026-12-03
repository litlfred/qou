# The convention-D `c_k` ladder cannot correct either live Q_β base

Bean `qou-cds1`. Preregistered in
[`2026-12-03-cds1-ladder-on-live-bases-PREREGISTRATION.md`](2026-12-03-cds1-ladder-on-live-bases-PREREGISTRATION.md)
(commit `cf3b238c1`, before the probe ran). Probe
[`qbeta_cds1_ladder_on_live_bases_probe.py`](../../computations/qbeta/qbeta_cds1_ladder_on_live_bases_probe.py),
5/5, proton pin, 50 dps, mpmath only. Nothing wired, no row moved.

## Result

The ladder, as the corpus defines it under convention D, is
`F = cos(α − u/2)(1 − u²)(1 + c₃u³)(1 + c₄u⁴)(1 + c₅u⁵)` with every rung
negative and `u = 0.0085172`. Every arm (three phases, the cap, two rung sets)
gives `F` in `[0.998325, 0.999927]`: the ladder can only lower a base, and by at
most 0.17 %.

| base | Q_base (MeV) | base error | `F_required` | best ladder arm |
|---|---|---|---|---|
| B0 ruled `z_D`, order-zero `E₀` (calibration) | 0.444700408522 | −43.16 % | 1.7592373 | −43.16 % |
| B1 9-strand, `Λ = 8G·m_e` (C9-F, C9-H, C9-Λ) | 0.781399236251 | −0.1194 % | **1.0011957** | **−0.1267 %** |
| B2 9-strand, one-temperature `E₀` (C9-F, C9-H) | 0.882197316930 | +12.76 % | 0.8868011 | +12.58 % |

- **B1, scope (b) for the form.** `F_required > 1`, so by
  `LadderFactorBound.ladder_lt_of_rungs` (cos ≤ 1, every rung negative) no real
  phase helps; every arm moves B1 further from CODATA. The 9-strand row's
  −0.12 % residual therefore cannot be a ladder correction. It has to come from
  the base, i.e. from C9-Λ or the conditionals, not from `c_k`.
- **B2, scope (a).** The sign is right (`F_required < 1`), but the ladder lowers
  by at most 0.17 % against the 11.3 % needed.
- **B0** reproduces the bean's base `0.444700408522` exactly. Deviation from the
  preregistration: the bean's `F_required = 1.75923699418` used an older Q_β
  reference; against the live CODATA-2022 value it is `1.7592373299`
  (1.9e-7 relative). The probe checks the base, which is what it computes.

## A requirement, not a candidate

For B1 to be reached, the N=1 phase would have to be imaginary:
`cosh(β)(1 − u²)·tail = F_required` gives `β = 0.05036` (c₂ only) or
`0.05038` (corpus tail). No imaginary eigenphase is derived anywhere in the
corpus.

**Post-hoc, not evidence:** `β/|a_odd| = 0.980` and `β/|α_C| = 0.962`, where
`a_odd` is the bar-parity-forced D phase. A 2 % near-coincidence is what a
small number compared against three nearby phases produces. Choosing
`α → i·a_odd` because of it would be selection against the target, and it
still misses (it would leave about 0.02 % of the 0.12 %). Recorded only so
that nobody rediscovers it and mistakes it for a lead.

## What would change this

A derived positive rung (the "Derive the c2 coefficient" thread could supply
one; if `c₂ > 0` is derived, B1 is re-run), or a derived imaginary eigenphase.

## Status of `qou-cds1`

Unchanged in substance: the rungs `c₂…c₅` are z-free, the only convention-D
object is the N=1 phase, and on every live base the ladder cannot supply the
correction. The bean stays open (it tracks open conjectures).

## Verification

Probe exit 0, 5/5. `scripts/precision-gates.sh --changed` timed out at 400 s
(known); in the part that ran, the new witness carries `q0Anchor: proton` and
appears in no NEW list. The gate run rewrote seven audit witnesses; they were
restored, not committed.
