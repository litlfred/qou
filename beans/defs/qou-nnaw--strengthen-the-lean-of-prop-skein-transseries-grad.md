---
# qou-nnaw
$schema: bean/1.0.0
title: 'Strengthen the Lean of prop:skein-transseries-grade-and-counting-decision-barrier'
status: completed
type: task
priority: normal
created_at: 2026-12-22T15:08:24Z
updated_at: 2026-12-23T00:05:00Z
parent: qou-da6d
---

Owner card 2026-12-22 15:05Z ("Both: scope now, Lean later") on the RT-3 finding that the title of `prop:skein-transseries-grade-and-counting-decision-barrier` promises more than its Lean proves. A scope sentence and narrower title were added to the statement on the same day; this item is the "Lean later" half.

Items 2-4 are proved only in the propositional model W = (PEqNP, FPEqSharpP, toda), and the last conjunct restates its hypotheses V_C and not V_R. Strengthen toward statements with real content, or split the bundle.

## Done when
The Lean statement proves what the original title claimed, or the owner accepts the narrowed scope as final. Any math PR goes through an owner card first.

2026-12-22 (lane 1): not taken. Item 2 is an independence statement about P, NP and #P; a version about the classes themselves would need an oracle or a separation result, and an unconditional one is not available. The narrowed scope looks final; the owner can accept it.

2026-12-22: done in PR litlfred/qou#17809 (owner card 23:06Z, "Strengthen all four"): the bundle drops the conjunct that restated its hypotheses, and items 2-4 are separate theorems.
