---
# qou-mb32
$schema: bean/1.0.0
title: 'Masbaum 2003, Theorem 3.2: prove the skein-theoretic input, so that the coefficients of omega^p are proved in the source form'
status: completed
type: task
priority: normal
tags:
    - cited-results
created_at: 2026-12-27T17:30:00Z
updated_at: 2026-12-27T17:30:00Z
parent: qou-sfms
---

Claim agt-v3-n1-p17-p#theorem:3.2, rung `partial`: missing "the skein theory that gives the values at the nodes".

Plan: closures of Temperley-Lieb elements in the solid torus; twist eigenvalues and Hopf pairing (Masbaum (2)-(4)) from the
Kauffman relation and the Jones-Wenzl idempotents of `HeckeTemperleyLieb/RTL/JonesWenzl.lean`; then (24) and (33) for the powers of omega.
Held by the thread "Prove cited quantum-group results in Lean" (issue #17388).

2026-12-27: Proved: masbaum_theorem_3_2_skein, twist_closure, hopf_closure, and a model (annularClosure); standard axioms only. Branch claude/cited-results-masbaum-3-2 (local) and patch in project files; checks running, then a decision card.

2026-12-27: owner card tap 17:51Z (DR-3397). Opened as PR 20911 (head 3091373d2f), handed to the merge thread.

2026-12-27: PR 20911 merged into main (train 488, 18:23Z).
