---
# qou-sitn
$schema: bean/1.0.0
title: 'Witness sweep: spectrahedral_phase_collapse_frame_probe.py fails on main (reads a Lean file that no longer exists)'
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

Witness sweep shard-02 (main 8e2a805994, `timeout 240 python3 computations/probes/spectrahedral_phase_collapse_frame_probe.py` from the repo root): the producer fails, so its witness cannot be refreshed. Cause: reads a Lean file that no longer exists (QOU/Interactions/GramMatrixH3Symbolic.lean).

Last lines of the run:

```
    with self.open(mode='r', encoding=encoding, errors=errors, newline=newline) as f:
         ~~~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
  File "/usr/local/lib/python3.13/pathlib/_local.py", line 537, in open
    return io.open(self, mode, buffering, encoding, errors, newline)
           ~~~~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
FileNotFoundError: [Errno 2] No such file or directory: '/tmp/ws02/folio/quantum-observable-universe/lean/QOU/Interactions/GramMatrixH3Symbolic.lean'
```

Related: qou-zf9n (convention-D migration of the H_3 Gram Lean file).
Done when the producer runs on main and its witness is regenerated, or the producer is retired to fsh-guts with its witness (scripts/retire-to-fsh-guts.sh).

_2026-12-22T17:45:49Z_ — Claimed by Antigravity swarm (Wave 1, Worker 2 — branch antigravity/fix-witness-sweep-imports-2026-12-22).

_2026-12-22T18:36:16Z_ — READY PR #17538 (issue #17537, head `191a6420fc5a`): fixed moved Lean path (`QOU/Interactions` -> `QOU/Confinement`), witness regenerated (7/7 pass, conventionC/D payloads 100% identical to main, KG-UPDATE PASS). Ready for merge manager.

- **2026-12-22 (antigravity swarm):** Merged on main 2026-12-22T20:00:58Z via PR #17538.
