---
# qou-ca2a
$schema: bean/1.0.0
title: Compute Accelerator 2 — CRM Askey–Wilson AW(3) / q-Heun O(N) 3-term Miller recurrence & Habiro rational pre-folding in _li_2_q_util.py / connector probes
status: completed
type: task
priority: high
created_at: 2026-12-08T21:32:59Z
updated_at: 2026-12-09T00:09:53Z
parent: qou-spz0
---

Owner-approved Compute Accelerator 2 under `qou-spz0`: implement CRM Askey–Wilson `AW(3)` / `q`-Heun `O(N)` 3-term Miller recurrence (`baseilhac-martin-vinet-zhedanov2019`) and Habiro rational pre-folding in `_li_2_q_util.py` and connector probes.

- 2026-12-09T00:09Z (merge-steward): Completed (Habiro-Chebyshev / AW(3) rational pre-folding in computations/_li_2_q_util.py + computations/probes/li2q_habiro_miller_speedup_benchmark_probe.py: 59.34x cold 19-point speedup, 1,095.18x cold 48-crossing T_2/T_3 speedup, 1.663 ms 238-caller replay, max diff 1.397e-86 at 85 dps, probe-float64-guard clean, 12/12 strangler ratchets clean) and landed on origin/main via PR #13270 (26c85d4f2b8872daf1d81e534fc8ce960d576f1a -> 690e213467017300730bdbf5bb4a613e83736163).
