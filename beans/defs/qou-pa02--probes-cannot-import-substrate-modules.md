---
# qou-pa02
$schema: bean/1.0.0
title: Three probes fail to import codata_constants or q_parameter
status: todo
type: bug
priority: normal
tags:
    - stabilization
created_at: 2026-12-22T21:40:00Z
updated_at: 2026-12-22T21:40:00Z
parent: qou-agvb
---

beta_asymmetry_shape_probe, beta_bond_class_split_probe and qbeta_counit_trace_transport_overshoot_probe fail with ModuleNotFoundError unless computations/substrate is put on PYTHONPATH by hand. Add the path bridge the other probes use.

Found while tracing moved values for qou-agvb; details are in /mnt/project-files/moved-results-2026-12-22/README.md (section 3). Do not refresh the witness until the producer is fixed.
