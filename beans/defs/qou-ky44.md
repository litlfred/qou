---
title: "Kyed, L2-Betti numbers of coamenable quantum groups: Theorems 4.3 and 4.4 in Lean"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T20:25:00Z
updated_at: 2026-12-27T20:25:00Z
---

Cited as `kyed2008` and `kyed2008-l2-betti-coamenable` (arXiv 0704.1582) Theorems 4.3, 4.4 in the coamenability files. Claimed by the thread "Prove cited quantum-group results in Lean" (R5-N1).

On main: `CompactQuantumGroup.amenable_iff_mem_spectrum` (Banica 6.1) for a compact matrix quantum group. Missing: Theorem 4.4 for a general compact quantum group (coamenable iff the dimension is in the spectrum of Re of the character for every unitary corepresentation), and condition (ii) of Theorem 4.3 for an arbitrary completion.

## Done when
- [ ] Lean theorems in the source's form, axioms clean; library entry and tags; audit says proved.
- [ ] Owner card, PR.

2026-12-27T20:40Z: Theorems 4.3 and 4.4 compile (`coamenable_tfae`, `isCoamenable_iff_mem_spectrum`; axioms propext, Classical.choice, Quot.sound). Next: library entry, repository checks, owner card.
