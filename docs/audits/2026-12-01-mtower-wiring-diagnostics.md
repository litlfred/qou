# M_tower wiring and diagnostic routes (F7b)

Owner, 2026-12-01 (relayed by the M_tower lead): *"wire o=up all slots/biding we can to compute... what still outstanding that is tracatable?"*.

This note does not restate other audits; it cites them (owner ruling #10637). The producer is `computations/mtower_diagnostics.py`, and it writes the witness `computations/mtower-diagnostics.witness.json`. It makes no new choice, fits nothing, and changes no scored value. `ACCURACY.md` §3.2a shows its rows as an **unscored** table, and the dashboard gives one line.

## Assertions in the producer, each with its canonical source

| Assertion | Canonical source |
|---|---|
| Slot constant f(1) equals its closed form, within the stated remainder | `docs/audits/2026-12-01-mtower-f18-dilog-routes.md` (N1) |
| Gaussian orientation identity, within the stated remainder | same file (N3) |
| The scored row equals the Markov state of the K₀-valued mass | `docs/audits/2026-12-01-mtower-f12k-k0-states.md`; scored row `docs/audits/2026-11-30-mtower-colour-fidelity-production.md` |
| Production D-masses equal F10o's at K = 20 | `computations/probes/mtower/f10o_results.md` |
| q-Koide split | `folio/quantum-observable-universe/lean/QOU/StandardModel/KoideQVersion.lean` |
| Neutron heavier on every tested colour | `computations/probes/mtower/f10o_results.md` |

## Diagnostic rows

Each row in the `ACCURACY.md` table gives its verdict, one key number and its canonical source. The numbers are read at run time from the merged probe outputs, and the witness records each output's hash.

## Not here

Framing weights, P₊ exclusion, the Molien/τ₀ weights, κ_k and the tractable/not-tractable table belong to F17.
