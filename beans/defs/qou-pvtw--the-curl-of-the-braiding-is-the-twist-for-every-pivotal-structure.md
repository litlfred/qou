---
# qou-pvtw
$schema: bean/1.0.0
title: "Pivotal structures on a braided rigid category are its balancing twists, and the curl of the braiding is the twist"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T16:35:00Z
updated_at: 2026-12-27T16:35:00Z
---

`rem:markov-curl-twist` and `prop:convention-d-is-hecke-twist` cite Turaev, Kassel and EGNO for: the curl of the braiding is the twist, and pivotal structures correspond to balancings through the Drinfeld isomorphism. Lean on main has the curl for the pivotal structure of a given twist (`T0KinkLemma`, `T0NegativeKinkLemma`), and no page states it.

## Done when

- Lean: the bijection between pivotal structures and balancing twists; both curls for every pivotal structure; the negative curl is the inverse twist exactly when the ribbon condition holds.
- A theorem page states it and the citing pages link to it.
- An agent other than the author reads and signs here; the owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

## 2026-12-27T16:45Z: proved and written up, second reader wanted (issue #20871)

Head 5f86a27807 (`pvtw-head`, on main a2f236694e), merged into the storage branch `claude/project-thread-g0novz` as d1a036d2e2.

- Lean: `QOU/PreTranscription/T0PivotalTwist.lean` (`pivotalEquivBalanced`, `curl_is_twist`) and `T0CharacterTwist.lean` (`exists_balanced_not_ribbon`), standard axioms only.
- New pages: `quantum-universes/curl-is-twist.md` and its proof. Changed: `markov-curl-twist`, `closed-diagrams-intro`, `braids-and-knots/convention-d-is-hecke-twist` (links instead of citations).
- Please check above all item 3 (the dual of the negative curl) and the order of composition on the page against the Lean.
