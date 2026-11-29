---
# qou-qc3e
title: 'Error-controlled averaging for tr_M at many strands: cumulant linearity, cited Berry-Esseen, transfer matrix'
status: in-progress
type: task
priority: normal
tags:
    - qclt
created_at: 2026-11-29T12:00:00Z
updated_at: 2026-11-29T12:00:00Z
parent: qou-e1uf
---

Mirror of issue #10323 (owner pick A + B + D, "lean all you can", 2026-11-29). Branch claude/project-thread-z2x41a.

- A: Lean, cumulants of S_n = sum(e_i - eps) under a Markov trace on the TL tower are affine in n. File QOU/Observations/QCltMarkovCumulants.lean (kappa3 = n(delta-2eps)v; kappa4 = n(mu4 - 2 delta eps v - 3v^2) + 2 delta eps v).
- B: ingest FMN mod-phi II (1705.10485), Brandao-Cramer (1502.03263), Anshu (1508.07873), Kuwahara-Saito (1906.10872); state as named Lean hypotheses.
- D: probe nuclear braid words for bounded-depth translation-invariant structure (transfer matrix).

Open: general-r cumulant linearity (needs the conditional expectation e x e = E(x) e); the analytic bounds T2-T5 need an Archimedean field. Do not close while those stay open.
