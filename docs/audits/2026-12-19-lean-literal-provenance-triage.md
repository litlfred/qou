# Lean literals that cite a stale witness: triage of the 34 checkable pairs (bean qou-381n)

Measured 2026-12-19 on main `c8987eabc`. The per-file verdicts are in
[`lean-literal-provenance-ledger.json`](lean-literal-provenance-ledger.json).

## What was asked

`computations/audits/lean_literal_producer_drift_screen.py` lists Lean files that
carry numeric literals and name a producer whose committed witness no longer
matches the producer's source. Each one is a provenance claim that nothing checks.
The bean asked whether the Lean numbers still come out of the producer.

## Population

| | 2026-09-14 | 2026-12-19 |
|---|---:|---:|
| stage-1 candidates (Lean with literals, citing a stale producer) | 46 | 85 |
| stage 2: a Lean literal also appears in the stale witness | 22 | **34** |
| stage 2: pointer only, no shared number | 24 | 51 |

The stage-2 pairs are the ones that can be checked. The pointer bucket was not
checked, because a Lean file that shares no number with the witness makes no
numeric claim the run could confirm or refute.

## Method

Each stage-2 producer was re-run from the repo root (and from its own directory if
that failed) with `PYTHONPATH=computations:computations/substrate`. A pair is
**current** when both hold:
1. a second run wrote the witness afresh, carrying the producer's live `scriptHash`;
2. every Lean literal it shares with the stale witness appears in the fresh witness
   or in the run's stdout.

Condition 1 rules out a false match against the old file. The tree was restored
after every run, so no witness is changed by this PR.

The 2026-09-14 blocker was that no producer could be re-run interpretably, because
mpmath and the compiled `pyhecke_native` differed from the recorded environment.
That blocker is gone. Here mpmath is 1.3.0, the version most of these witnesses
record. `pyhecke_native` 0.9.0 was built from `crates/pyhecke-native`, and
SnapPy 3.3.2 was installed. One producer,
`four_body_term_and_the_h12_collapse_probe`, formats mpf values with f-string
specs. Those specs need mpmath ≥ 1.4, so it was run under 1.4.1, the version its
witness records.

## Result

| verdict | pairs |
|---|---:|
| **current**: the Lean numbers still come out | **30** |
| refuses by design (convention-C extractor, see qou-cds1) | 1 |
| unrunnable here (needs the Rust `qou-gg-cli` binary) | 1 |
| too slow here (over 20 min) | 1 |
| producer writes no witness (`knot_volumes.py` is a library module) | 1 |

**No Lean literal has moved.** No new defect was found, so no Lean file changes.
The one defect found on 2026-09-14 (`JetOrderIndependence`) is already fixed on
main. One of the 30, `phi_k_weight_family_discriminator`, prints the Lean's
`0.991 / 1.111 / 1.517` but fails 2 of its own 8 assertions; that is the
witness-side finding already routed to qou-oots, not a Lean defect.

Three of the four unresolved pairs share only generic tokens with their witness
(\`0.9\`, \`1/2\`, \`0.0\`), so they make no numeric claim worth chasing. The fourth,
\`c5-involution-leibniz-decomposition.lean\`, shares the convention-C triple
\`343/128 / 49/16 / 7/8\`. Its producer refuses to run on purpose, so that pair
waits on the convention-D re-derivation (qou-cds1) like the rest of that ladder.

## What this means for the screen

All 34 pairs had a stale witness, and the Lean claim was current in every
pair that could be run (30 of 30). So a stale `scriptHash` here almost always
comes from a comment or refactor edit that leaves the numbers alone. A stale
witness on its own is therefore not evidence against a Lean constant. The bean's
recommendation stands: keep the screen unwired (option C). If it became a gate, it
would flag 34 pairs, 30 of them confirmed false alarms.
