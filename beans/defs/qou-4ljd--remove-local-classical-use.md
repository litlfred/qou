---
# qou-4ljd
$schema: bean/1.0.0
title: 'Remove local classical use (722 declarations whose own term is classical)'
status: in-progress
type: epic
priority: medium
tags:
    - constructive
    - axioms
created_at: 2026-11-29T17:05:00Z
updated_at: 2026-12-03T13:56:00Z
parent: qou-ifwe
---

722 declarations name a classical constant in their own term: Classical.choose, Exists.choose, Classical.em, Classical.propDecidable (which the classical tactic and open Classical insert), Classical.byContradiction and byCases. Static counts on the same tree: 43 files with open Classical, 537 using the classical tactic, 17 using Classical.choose, Exists.choose or Classical.epsilon. Fix: supply Decidable instances, or give explicit witnesses in definitions. This overlaps qou-dk7p item 9 (Classical.choose in model definitions); keep that item there and do the rest here. Moving a declaration down a stratum this way only works if everything it uses is also below; decls.csv.gz has the flags. Cheap and mechanical. Each edit to an existing file waits on the owner's go.


## 2026-12-03T13:56Z (session_0151ZZJy1AVkFZ7kVUxgipSw)

Census (extended scanner, restored cache, 3,466 modules): 571 local-classical declarations; only 35 change stratum if their own classical use goes (restbits column); list in docs/audits/2026-12-03-constructive-strata-axioms-classical-noncomputable.md section 3. Slice in PR #10961: 9 proofs, classical + Finset.induction_on -> Finset.cons_induction, statements unchanged; bondSum_tower and additive_map_prod drop S2 -> S1, lean-direct exit 0. Remaining: 32 real droppable candidates (3 are opaque carriers that must stay), 39 more classical+induction sites on source (MathlibExt ones wait for qou-lwoj). Needs a reseeded cache first: the list is from the 2026-11-21 build.
