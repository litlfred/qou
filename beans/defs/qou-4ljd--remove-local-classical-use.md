---
# qou-4ljd
$schema: bean/1.0.0
title: 'Remove local classical use (722 declarations whose own term is classical)'
status: todo
type: epic
priority: medium
tags:
    - constructive
    - axioms
created_at: 2026-11-29T17:05:00Z
updated_at: 2026-11-29T17:05:00Z
parent: qou-ifwe
---

722 declarations name a classical constant in their own term: Classical.choose, Exists.choose, Classical.em, Classical.propDecidable (which the classical tactic and open Classical insert), Classical.byContradiction and byCases. Static counts on the same tree: 43 files with open Classical, 537 using the classical tactic, 17 using Classical.choose, Exists.choose or Classical.epsilon. Fix: supply Decidable instances, or give explicit witnesses in definitions. This overlaps qou-dk7p item 9 (Classical.choose in model definitions); keep that item there and do the rest here. Moving a declaration down a stratum this way only works if everything it uses is also below; decls.csv.gz has the flags. Cheap and mechanical. Each edit to an existing file waits on the owner's go.
