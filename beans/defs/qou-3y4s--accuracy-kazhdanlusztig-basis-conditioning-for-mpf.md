---
# qou-3y4s
$schema: bean/1.0.0
title: 'Accuracy: Kazhdan–Lusztig basis conditioning for MPFR evaluation at real q'
status: todo
type: task
priority: normal
tags:
    - graph-theory
created_at: 2026-11-29T17:10:49Z
updated_at: 2026-11-29T17:14:44Z
parent: qou-tpzf
---

KL structure constants are positive (Elias–Williamson 2014), so evaluating products in the C_w basis at real q>0 avoids cancellation. Test whether hecke-engine's MPFR paths lose fewer digits in the KL basis than in the T_w basis on the same inputs (kazhdan_lusztig.rs exists). Report digits lost per basis; no change to results expected, only conditioning.

Report: /mnt/project-files/braid-graph-rewrites-2026-11-29/report.md (thread 'Explore braid relations as graph rewrites', 2026-11-29). Issue #10379.
