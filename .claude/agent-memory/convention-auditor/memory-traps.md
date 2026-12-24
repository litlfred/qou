# convention-auditor — memory traps

Sections moved word for word out of `MEMORY.md` on 2026-12-22, which indexes them.

## TRAP — `y_lambda_at` is anchor-NEUTRAL; do not "fix" call sites

`AGENTS.md` described it as serving the muon-built cache on a `q`-match.
That is **pre-2026-08-09** behaviour. The live body is
`y_lambda_su_n(n, mpf(str(q_val)), 2)` — the *caller's* `q`, no
`.witness.json` anywhere in the cone. The gate moved into
`_y_lambda_at_convention_C_HISTORICAL`, which is dead.

Measured cost of acting on the stale wording: promoting `y_lambda_at` to a
muon *identifier* in `q0_producer_pin_classifier` reclassified **56
producers** proton → `BOTH`, and `BOTH` shields a producer from triage as a
possible deliberate comparison. It would have hidden 56 clean files.
