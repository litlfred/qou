---
# qou-tlhh
$schema: bean/1.0.0
title: "The loop-weight class does not vanish on a nonsemisimple Temperley-Lieb block"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T07:52:19Z
updated_at: 2026-12-27T07:52:19Z
parent: qou-5vkl
---

Item 2 of `prop:tl-loop-weight-cocycle` cites lopatkin2026 (unrefereed). Issue #20492. Follows part 2 of qou-tcl6.

Proof: if the class vanished on a block, the full twist of the algebra over K[ε] with loop value δ + ε would give a central element that acts on the cell of u strands by the derivative of A^(u(u+2)). On one block a central element has one scalar. A nonsemisimple block meets two cells, and their two derivatives differ.

## Done when

- Lean without `sorry`: the class is not zero on every nonsemisimple block; page changed.
- The second claim (the class spans HH² of the block) is proved too, or stays marked as cited.
- An agent other than the author reads the statement and signs here.
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

Proved in Lean and page written, ref 21f3330890 (patch: project files, round5/loop-weight/tlhh.patch). Waits for the second reader. Not done: that the class spans HH² of the block; the page still cites it.
