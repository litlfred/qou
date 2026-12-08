---
# qou-u55u
$schema: bean/1.0.0
title: 'Decide lean.ref convention: file path vs declaration namespace (12 refs)'
status: completed
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:45Z
updated_at: 2026-11-29T16:52:02Z
parent: qou-uisz
---

Refs such as qou:QOU.MassTheory.brings_riemann_hurwitz name a file path while the declaration lives in another namespace (QOU.ArchimedeanUniverse, QOU.Archimedean, QOU.BraidsKnots, QOU.Information, QOU.BraidKnot.IsotopeKnot, QOU.ParticleInteractions, QOU.QuantumObservableUniverse, QOU). Seven of the twelve blocks have no sibling .lean, so resolution currently goes through the path. Owner to choose: re-point refs to fully qualified names (and confirm the resolver's grep fallback finds them) or move namespaces to match paths; then one pass over all 12.

From the narrative-proof owner-items pass, 2026-11-29.

Done in #10374 (owner ruling 2026-11-29).
