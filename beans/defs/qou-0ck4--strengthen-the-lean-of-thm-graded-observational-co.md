---
# qou-0ck4
$schema: bean/1.0.0
title: 'Strengthen the Lean of thm:graded-observational-completeness beyond finite Bool completeness'
status: completed
type: task
priority: normal
created_at: 2026-12-22T15:08:24Z
updated_at: 2026-12-23T00:05:00Z
parent: qou-da6d
---

Owner card 2026-12-22 15:05Z ("Both: scope now, Lean later") on the RT-3 finding that the title of `thm:graded-observational-completeness` promises more than its Lean proves. A scope sentence and narrower title were added to the statement on the same day; this item is the "Lean later" half.

The Lean proves completeness over finite admissible sets with Bool evaluation, consistency as non-provability of bottom over finite models, and the trivial recursive fixed point. Strengthen toward the Goedel/Lawvere-shaped results the block's framing suggests, or keep the narrowed scope.

## Done when
The Lean statement proves what the original title claimed, or the owner accepts the narrowed scope as final. Any math PR goes through an owner card first.

Claimed 2026-12-22 by thread "Work the backlog, lane 1 of 3 (evening)".

2026-12-22: proved on branch `claude/neutron-strand-labels` (`QOU/InformationTheory/BoundedObservationalCompleteness.lean`, clause 5 of the statement). Waits for an owner card.

## Completed 2026-12-22T23:20:24Z

Merged in PR #17611 (thread "Work the backlog, lane 1 of 3 (evening)").

2026-12-22: Lawvere's fixed-point theorem, in any category with binary products and a terminal object and for types, added in PR litlfred/qou#17809 (owner card 23:06Z); clause 1's diagonal obstruction is derived from it. Lane 1 had landed clause 5 in #17611.
