---
# qou-cnse
$schema: bean/1.0.0
title: Prove the canonical ring of Bring's curve and Serre duality for its powers in Lean
status: completed
type: task
priority: normal
tags:
    - lean-backing
created_at: 2026-12-24T01:32:00Z
updated_at: 2026-12-31T16:28:37Z
parent: qou-rtxm
targets:
    - 'prop:aether-classical-limit-canonical-ring'
    - 'rem:quantum-gap-collapse-serre-duality'
---

Issue #18654. Follow-up of qou-3fxj: prop:aether-classical-limit-canonical-ring and rem:quantum-gap-collapse-serre-duality cited that k[x0..x4]/(e1,e2,e3) is the canonical ring of Bring's curve, and Serre duality for the powers of the canonical sheaf.

- 2026-12-24 PROVED in Lean, no sorry, standard axioms. Canonical ring (exists_canonicalEquiv, 10 invertible) and Serre duality for every integer power (serre_duality, every commutative ring): CompactQuantumMetrics/BringCanonicalRing/. Branch claude/bring-serre-duality-1798077769 (Lean), claude/bring-serre-duality-text-1798077831 (text, waits for the owner's card).

## Done when
Both pull requests are merged.

## 2026-12-31 — Verified Closed

Verified closed on `origin/main` (`f5c90ea0fc0a`): all 16 Lean modules in `CompactQuantumMetrics/BringCanonicalRing/*.lean` (`exists_canonicalEquiv`, `serre_duality`) are present with `0` `sorry`, and the text block `folio/meqou-foundations/lifting-and-descent/bring-canonical-ring-serre-duality.ts` (`QOU.BringCanonicalRing.bring_canonical_ring_serre_duality`) is merged on `origin/main`.
