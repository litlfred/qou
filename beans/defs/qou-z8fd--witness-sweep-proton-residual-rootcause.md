---
# qou-z8fd
$schema: bean/1.0.0
title: 'Witness sweep: proton_residual_rootcause.py fails on main (imports module ''proton_mass_tower_derivation'', which is no l)'
status: todo
type: bug
priority: normal
tags:
    - stabilization
    - witness-sweep
created_at: 2026-12-22T17:20:00Z
updated_at: 2026-12-22T17:20:00Z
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
