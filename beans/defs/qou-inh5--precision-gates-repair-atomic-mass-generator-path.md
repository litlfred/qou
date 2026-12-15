---
# qou-inh5
$schema: bean/1.0.0
title: 'Precision gates: repair atomic-mass generator path, witness-provenance alias, dps-via-import detection'
status: completed
type: task
priority: normal
created_at: 2026-11-28T17:39:54Z
updated_at: 2026-12-15T12:03:56Z
parent: qou-9nnz
---

Branch `claude/ci-green-gates-20261128`. Repairs three precision-gate checkers, not math content:

- `gen_atomic_mass.py` points at `QOU/MassTheory/AtomicMass.lean` (277d1cec6).
- witness-provenance audit recognises module-qualified `WitnessBuilder` calls (fed300f61).
- never-raises-dps resolves sys.path-inserted and importlib-loaded imports (3720a2584).
- import-time-dps / module-const credit dps raised by an import's side effect, only when unconditional and global (09567bd4e, fdfe13cba). Judgement call for the owner: these credit dps raised by an imported module.

Measured effect: `scripts/precision-gates.sh` goes from 7 blocking reds to 4. The remaining 4 come from new probes: q0-anchor stamps missing on 28 witnesses, float64 padding in 4 witnesses, 6 hand-copied values, and the dps ordering in `catalan_residue_period_compute_probe`.

Owner consent: decision card cmsg_01H9cBvdoT3vcjHkS7QAyTqgCxfQiH3DJi3orViuRAjWme ("Open qou PRs and merge all", 2026-11-28T17:33:28Z).



PR: litlfred/qou#10105 (draft).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## 2026-12-15 — Lean check on main 6fcf4f721e (milestone drain, batch D)
A tooling item, not Lean. Precision-gate repairs still to check; not done here.

## 2026-12-15: completed (milestone drain, round 2)
PR #10105 (the precision-gate repairs on branch `claude/ci-green-gates-20261128`) merged into main. The four gates' fixes are on main at 12921188384. The remaining reds it named are tracked by their own beans (q0 anchor stamps: qou-q0dr; float64 padding: qou-qrsp).
