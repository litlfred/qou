---
# qou-ky44
$schema: bean/1.0.0
title: "Kyed, L2-Betti numbers of coamenable quantum groups: Theorems 4.3 and 4.4 in Lean"
status: completed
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

2026-12-27T21:00Z: the branch `claude/cited-results-kyed-coamenable` (local, commit b7b7505802) also proves Banica and Vergnioux 2009, Proposition 2.1 (polynomial growth implies amenability; `banicavergnioux2009`, new library entry arxiv-math-0611232v3). Their Theorem 4.1 (exponential growth of A_o, A_u, A_s) is not in Lean: it needs the classification of the irreducible corepresentations. Checks running, then the owner card.

2026-12-27: Kyed Theorems 4.3, 4.4 and Banica-Vergnioux Proposition 2.1 proved; local branch claude/cited-results-kyed-coamenable at b7b7505802, 16 ratchets clean, paper-preflight pass. Owner card posted.

2026-12-27: owner card tap 21:02:57Z, "Open it, merge when checks pass" (DR-3403). PR 21010 opened, head caac8bbd8e, handed to the merge steward. Close on merge.

2026-12-27: done. PR 21010 (head caac8bbd8e) merged at 21:46:51Z, merge commit 3471199e39. Kyed Theorems 4.3 and 4.4 and Banica-Vergnioux Proposition 2.1 are on main with their `Cited result` tags.
