---
# qou-a4r0
$schema: bean/1.0.0
title: 'Strata census: commit the axiom-strata scan as a re-runnable report and ratchet'
status: completed
type: epic
priority: high
tags:
    - constructive
    - axioms
created_at: 2026-11-29T17:05:00Z
updated_at: 2026-11-29T18:05:00Z
parent: qou-ifwe
---

Commit the scanner used for the qou-ifwe baseline (AxiomFrontier.lean, plus a batch driver, because some modules declare the same name and cannot be imported together) under scripts/lean/, next to lean-axiom-guard.py. Output: counts per stratum and per directory, the Zorn and choice entry points from Mathlib, and a per-declaration CSV. Then add a ratchet so the S3 count without ℝ or ℂ, and the local-classical count, cannot grow. Source: /mnt/project-files/constructive-strata-2026-11-29/. Cost: cheap. A full run takes about 40 minutes on one core, or about 15 with three batch drivers.

## Done (2026-11-29)
Branch claude/project-thread-7tjf9f, PR https://github.com/litlfred/qou/pull/10401 (issue #10400). scripts/lean/axiom-strata/ adds the scanner, the batch driver, `run.py check` (the ratchet) and baseline.json.
