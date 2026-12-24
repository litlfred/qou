---
# qou-pz4t
$schema: bean/1.0.0
title: 'Witness sweep: the_qbeta_bridge_table_and_its_witness_compute_different_z_probe.py fails on main (KeyError ''predicted_bridge_ratio'')'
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

Witness sweep shard-02 (main 8e2a805994, `timeout 240 python3 computations/probes/the_qbeta_bridge_table_and_its_witness_compute_different_z_probe.py` from the repo root): the producer fails, so its witness cannot be refreshed. Cause: KeyError 'predicted_bridge_ratio' (its input witness changed shape).

Last lines of the run:

```
    raise SystemExit(main())
                     ~~~~^^
  File "/tmp/ws02/computations/probes/the_qbeta_bridge_table_and_its_witness_compute_different_z_probe.py", line 189, in main
    / mp.mpf(data["predicted_bridge_ratio"]))
             ~~~~^^^^^^^^^^^^^^^^^^^^^^^^^^
KeyError: 'predicted_bridge_ratio'
```


Done when the producer runs on main and its witness is regenerated, or the producer is retired to fsh-guts with its witness (scripts/retire-to-fsh-guts.sh).

_2026-12-22T17:45:49Z_ — Claimed by Antigravity swarm (Wave 1, Worker 1 — branch antigravity/fix-witness-sweep-qbeta-2026-12-22).

_2026-12-22T18:41:36Z_ — READY PR #17544 (issue #17542, head `0c282f7a5fb0`): retired obsolete probe + witness (subject table retired, upstream schema replaced) to fsh-guts (`0f135a98c`) via retire-to-fsh-guts.sh (0 live refs, deletion guard OK). Ready for merge manager.

- **2026-12-22 (antigravity swarm):** Merged on main 2026-12-22T20:00:55Z via PR #17544 (retired to fsh-guts).
