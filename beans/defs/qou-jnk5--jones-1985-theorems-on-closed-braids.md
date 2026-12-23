---
# qou-jnk5
$schema: bean/1.0.0
title: 'Prove Jones 1985 (s0273-0979-1985-15304-2) Theorems 2, 3, 12, 14, 16 and Definition 17 on closed braids'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
created_at: 2026-12-23T01:58:30Z
updated_at: 2026-12-23T15:18:42Z
parent: qou-a30t
---

Claimed by thread "Prove cited information and knot results in Lean".

Proved on closed braids up to the Markov moves, standard axioms only, on top of PRs 17758 and 17782 (Theorem 15, Conway polynomial). Files: HeckeTemperleyLieb/SkeinInduction, JonesClosedBraid, JonesClosedBraidValues, JonesClosedBraidDerivative, QOU/BraidsAndKnots/LinkCarrierLinking. Backup: project files, round5/jones1985/jones.bundle. Waits for the owner card.

The step from closed braids to links up to isotopy (Alexander, Markov) is qou-bxeb, not this bean.

2026-12-23: also proved: Theorems 5, 21, 22, Corollary 23. Corollary 24 is false as printed (closed 4-braid with 15 crossings, value 2 + 3 phi at e^(2 pi i/5)); counterexample and corrected bound proved. The Conway polynomial as a Burau determinant for every number of strands. One owner card is open. Theorems 8, 10 and Corollaries 9, 11 are held by thread "Clear stalled milestone items, part 1".

Completed 2026-12-23T15:18:42Z: PR 18279 merged (14d6e9ae3e).
