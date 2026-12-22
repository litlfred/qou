---
# qou-1fci
$schema: bean/1.0.0
title: 'Witness sweep: tower_walk_magic_replication_probe.py fails on main (imports module ''hoefsmit_blocks_direct'', which is no longer )'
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

Witness sweep shard-02 (main 8e2a805994, `timeout 240 python3 computations/probes/tower_walk_magic_replication_probe.py` from the repo root): the producer fails, so its witness cannot be refreshed. Cause: imports module 'hoefsmit_blocks_direct', which is no longer on main.

Last lines of the run:

```
Traceback (most recent call last):
  File "/tmp/ws02/computations/probes/tower_walk_magic_replication_probe.py", line 130, in <module>
    from hoefsmit_blocks_direct import extract_blocks_direct          # noqa: E402
    ^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^^
ModuleNotFoundError: No module named 'hoefsmit_blocks_direct'
```


Done when the producer runs on main and its witness is regenerated, or the producer is retired to fsh-guts with its witness (scripts/retire-to-fsh-guts.sh).

_2026-12-22T17:45:49Z_ — Claimed by Antigravity swarm (Wave 1, Worker 2 — branch antigravity/fix-witness-sweep-imports-2026-12-22).

_2026-12-22T18:36:16Z_ — READY PR #17538 (issue #17537, head `191a6420fc5a`): retired dead/superseded probe + witness cleanly to `fsh-guts` (`531600ff2`) via `retire-to-fsh-guts.sh` (0 live citations, `fsh-guts-deletion-guard` OK). Ready for merge manager.

- **2026-12-22 (antigravity swarm):** Merged on main 2026-12-22T20:00:58Z via PR #17538 (retired to fsh-guts).
