---
# qou-fvdf
$schema: bean/1.0.0
title: 'Witness sweep: qbeta_c_k_recursion_depth_sweep.py fails on main (TypeError: cannot create mpf from None)'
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

Witness sweep shard-02 (main 8e2a805994, `timeout 240 python3 computations/qbeta/qbeta_c_k_recursion_depth_sweep.py` from the repo root): the producer fails, so its witness cannot be refreshed. Cause: TypeError: cannot create mpf from None (an input c_k is unresolved).

Last lines of the run:

```
                                  ~~~~~~^^^
  File "/usr/local/lib/python3.13/site-packages/mpmath/ctx_mp_python.py", line 71, in __new__
    val = cls.mpf_convert_arg(val, prec, rounding)
  File "/usr/local/lib/python3.13/site-packages/mpmath/ctx_mp_python.py", line 96, in mpf_convert_arg
    raise TypeError("cannot create mpf from " + repr(x))
TypeError: cannot create mpf from None
```


Done when the producer runs on main and its witness is regenerated, or the producer is retired to fsh-guts with its witness (scripts/retire-to-fsh-guts.sh).

_2026-12-22T17:45:49Z_ — Claimed by Antigravity swarm (Wave 1, Worker 1 — branch antigravity/fix-witness-sweep-qbeta-2026-12-22).

_2026-12-22T18:41:36Z_ — READY PR #17544 (issue #17542, head `0c282f7a5fb0`): retired dead conv-C/null-c_k probe + witness to fsh-guts (`a9ff3ac9a`) via retire-to-fsh-guts.sh (0 live refs, deletion guard OK). Ready for merge manager.

- **2026-12-22 (antigravity swarm):** Merged on main 2026-12-22T20:00:55Z via PR #17544 (retired to fsh-guts).
