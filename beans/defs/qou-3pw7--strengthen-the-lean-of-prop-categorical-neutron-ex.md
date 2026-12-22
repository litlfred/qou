---
# qou-3pw7
$schema: bean/1.0.0
title: 'Strengthen the Lean of prop:categorical-neutron-exists to distinguish the neutron'
status: completed
type: task
priority: normal
created_at: 2026-12-22T15:08:24Z
updated_at: 2026-12-22T23:20:24Z
parent: qou-da6d
---

Owner card 2026-12-22 15:05Z ("Both: scope now, Lean later") on the RT-3 finding that the title of `prop:categorical-neutron-exists` promises more than its Lean proves. A scope sentence and narrower title were added to the statement on the same day; this item is the "Lean later" half.

The Lean (QOU.CategoricalNeutron.exists_in_hecke) proves only that the Borromean word has a normal form in H3(q); nothing refers to the strand weights (u,d,d), so it does not distinguish the neutron from the proton. Strengthen it so the strand weights enter, or record why they cannot.

## Done when
The Lean statement proves what the original title claimed, or the owner accepts the narrowed scope as final. Any math PR goes through an owner card first.

Claimed 2026-12-22 by thread "Work the backlog, lane 1 of 3 (evening)": read the weights through the weight spaces (2,1) and (1,2) of V^{x3}.

2026-12-22: proved on branch `claude/neutron-strand-labels` (`QOU.CategoricalNeutron.exists_labelled`); waits for an owner card.

## Completed 2026-12-22T23:20:24Z

Merged in PR #17611 (thread "Work the backlog, lane 1 of 3 (evening)").
