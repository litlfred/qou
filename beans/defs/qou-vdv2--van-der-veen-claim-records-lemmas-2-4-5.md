---
# qou-vdv2
$schema: bean/1.0.0
title: 'van der Veen (math/0611181): claim records, and Lemmas 2, 4, 5 in the form of the source'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T21:25:00Z
updated_at: 2026-12-27T21:25:00Z
---

Lane R5-N1 (stabilization milestone), thread "Prove cited quantum-group results in Lean". Issue #17388.

The main theorem and Lemmas 1 and 3 are on main (bean qou-vdwc, `WhiteheadChains/`), but `library/arxiv-math-0611181v2/candidates.json` has no records and no declaration carries a `Cited result` tag. So seven citations count as unproved in the audit.

## Done when
- [ ] records for Definition 1, Lemmas 1 to 5 and the main theorem
- [ ] Lemma 2 (a) and (b) in Lean, with signed distances (the printed absolute values are wrong)
- [ ] Lemmas 4 and 5 in terms of the central term S~_N
- [ ] tags; audit shows the claims as proved

2026-12-27: Lemmas 2, 4, 5 proved, seven claims linked, commit b117ed4fd1 saved as cited-results/van-der-veen/0001.patch in the project files; paper-preflight pass; ratchets running, then the owner card.

2026-12-27: owner card 23:06:01Z; PR #21064 opened, head a8ec17523d58831910cf5b0ce71f4e5c81243842, DR-3406, handed to the merge steward.

2026-12-28: closed. PR 21064 (head a8ec17523d) merged 2026-12-27T23:39:27Z, merge commit 247775a5ae: van der Veen's Lemmas 2, 4 and 5 are on main. 16 ratchets clean, paper-preflight pass, KG-UPDATE PASS before the merge.
