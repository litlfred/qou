---
# qou-kle5
$schema: bean/1.0.0
title: 'Prove Klein: A5 acts on P^1 with quotient P^1 and stabilisers 5, 3, 2 (conj:klein-bring-icosahedral-bridge)'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-22T18:30:59Z
updated_at: 2026-12-22T21:54:39Z
---

The block conj:klein-bring-icosahedral-bridge is a known theorem of Klein (1884, cited as klein1888), its Lean class is satisfied by A5 acting on Fin 5 over a one-point base, and its sentence placing z -> 1/z in S5 minus A5 is false on P^1 (docs/audits/2026-11-28-conjecture-audit-P0.md).

## Done when

A Lean theorem, over a field with a primitive 5th root of unity, gives a faithful A5-action on P^1 by Moebius maps and shows that I = H^3/(1728 f^5) separates exactly the orbits, with stabilisers of order 5, 3, 2 over infinity, 0, 1 and trivial elsewhere. The statement change goes on an owner card.

Claimed 2026-12-22T18:30:59Z by thread "Prove cited information and knot results in Lean", session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H

- 2026-12-22T18:53:05Z: proved in Lean, every module compiles, axioms propext, Classical.choice, Quot.sound only (KleinIcosahedral.klein_icosahedral). New theorem block and corrected conjecture written; waits for the owner's card in thread "Prove cited information and knot results in Lean". Patch in milestone-drain-2026-12-22/round5/klein/.

2026-12-22: the Lean is restated over an integral domain, with no field class and no field tactic, because the strangler ratchet counted seven new crossings on the first version. It now also proves that S, T and U generate the sixty maps. The narrative and the Lean were compared and the review is recorded in test/attestations. Head 57ce757402.

2026-12-22 20:35Z: in PR #17613 (owner approved opening and merging on a card), with the merge steward at head fcadd703c7. All gates pass. Close on merge.

Merged in PR 17613 (2026-12-22 21:48Z).
