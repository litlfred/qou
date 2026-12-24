---
# qou-z8fd
$schema: bean/1.0.0
title: 'Witness sweep: proton_residual_rootcause.py fails on main (imports module ''proton_mass_tower_derivation'', which is no l)'
status: completed
type: bug
priority: normal
tags:
    - stabilization
    - witness-sweep
created_at: 2026-12-22T17:20:00Z
updated_at: 2026-12-22T22:12:00Z
parent: qou-5glq
---

Witness sweep shard-02 (main 8e2a805994, `timeout 240 python3 computations/proton_residual_rootcause.py` from the repo root): the producer fails, so its witness cannot be refreshed. Cause: imports module 'proton_mass_tower_derivation', which is no longer on main.

Last lines of the run:

```
Traceback (most recent call last):
  File "/tmp/ws02/computations/proton_residual_rootcause.py", line 63, in <module>
    from proton_mass_tower_derivation import (  # noqa: E402  — late path-insert
    ...<5 lines>...
    )
ModuleNotFoundError: No module named 'proton_mass_tower_derivation'
```


Done when the producer runs on main and its witness is regenerated, or the producer is retired to fsh-guts with its witness (scripts/retire-to-fsh-guts.sh).

_2026-12-22T17:45:49Z_ — Claimed by Antigravity swarm (Wave 1, Worker 2 — branch antigravity/fix-witness-sweep-imports-2026-12-22).

_2026-12-22T18:36:16Z_ — READY PR #17538 (issue #17537, head `191a6420fc5a`): replaced retired imports with live `computations/mass_endomorphism.py` helpers, witness regenerated (3/3 pass, agrees with main to <2e-14, KG-UPDATE PASS). Ready for merge manager.

- **2026-12-22 (antigravity swarm):** Merged on main 2026-12-22T20:00:58Z via PR #17538.
