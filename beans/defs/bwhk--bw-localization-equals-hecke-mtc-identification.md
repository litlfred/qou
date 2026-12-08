---
# bwhk
$schema: bean/1.0.0
title: 'BWH-2: Beasley-Witten localization = Hecke MTC (the physics identification)'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-02T09:20:00Z
updated_at: 2026-11-28T21:10:00Z
parent: b9cj
---

Parent: rtep. TIER: PHYSICS — NOT a Lean theorem. That the CS/Beasley-Witten localization on S³/2I
outputs the Hecke MTC is an identification of a gauge-theory construction with a specific category.
It is NOT derivable in Lean without formalizing Chern-Simons QFT + non-abelian localization (far
beyond Mathlib). §Axiomatization-is-NOT-a-Proof: stating it as a hypothesis/class is NOT closing it.
ACHIEVABLE scope-(a) instead: numerically match the two sides' modular data — BW/WRT S-matrix and
twist (from the Σ(2,3,5) surgery / colored-Jones side, cf. keystone_lr_amplitude_level7.py) vs the
Hecke MTC S,T (hkmt) — an empirical corroboration of the identification, honestly labeled. The
identification itself is either an owner modeling postulate or an open physics derivation.

## Merge Resolution (2026-11-28)
- Closed on `origin/main` via PR #10085 (`d6faed8dd10aab7aecb27b29ba528b460babd08e`).
