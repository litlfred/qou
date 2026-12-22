---
# qou-2pzj
$schema: bean/1.0.0
title: 'Witness sweep: qbeta_multiblock_ck_lambda_probe.py fails on main (ZeroDivisionError)'
status: in-progress
type: bug
priority: normal
tags:
    - stabilization
    - witness-sweep
created_at: 2026-12-22T17:20:00Z
updated_at: 2026-12-22T17:45:49Z
parent: qou-5glq
---

Witness sweep shard-02 (main 8e2a805994, `timeout 240 python3 computations/probes/qbeta_multiblock_ck_lambda_probe.py` from the repo root): the producer fails, so its witness cannot be refreshed. Cause: ZeroDivisionError.

Last lines of the run:

```
                                                           ~~~~~~~~~~^~~~~~~~~~~~~~
  File "/usr/local/lib/python3.13/site-packages/mpmath/ctx_mp_python.py", line 286, in __truediv__
    val = mpf_div(sval, oval, prec, rounding)
  File "/usr/local/lib/python3.13/site-packages/mpmath/libmp/libmpf.py", line 844, in mpf_div
    raise ZeroDivisionError
ZeroDivisionError
```


Done when the producer runs on main and its witness is regenerated, or the producer is retired to fsh-guts with its witness (scripts/retire-to-fsh-guts.sh).

_2026-12-22T17:45:49Z_ — Claimed by Antigravity swarm (Wave 1, Worker 1 — branch antigravity/fix-witness-sweep-qbeta-2026-12-22).
