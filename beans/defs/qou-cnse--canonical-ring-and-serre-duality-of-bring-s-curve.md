---
# qou-cnse
$schema: bean/1.0.0
title: Prove the canonical ring of Bring's curve and Serre duality for its powers in Lean
status: in-progress
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-24T01:32:00Z
updated_at: 2026-12-24T02:06:00Z
parent: qou-rtxm
targets:
    - 'prop:aether-classical-limit-canonical-ring'
    - 'rem:quantum-gap-collapse-serre-duality'
---

Issue #18654. Follow-up of qou-3fxj: prop:aether-classical-limit-canonical-ring and rem:quantum-gap-collapse-serre-duality cited that k[x0..x4]/(e1,e2,e3) is the canonical ring of Bring's curve, and Serre duality for the powers of the canonical sheaf.

- 2026-12-24 PROVED in Lean, no sorry, standard axioms. Canonical ring (exists_canonicalEquiv, 10 invertible) and Serre duality for every integer power (serre_duality, every commutative ring): CompactQuantumMetrics/BringCanonicalRing/. Branch claude/bring-serre-duality-1798077769 (Lean), claude/bring-serre-duality-text-1798077831 (text, waits for the owner's card).

## Done when
Both pull requests are merged.
