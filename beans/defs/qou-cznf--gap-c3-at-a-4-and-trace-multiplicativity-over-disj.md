---
# qou-cznf
$schema: bean/1.0.0
title: 'GAP: c3 at A = 4 and trace-multiplicativity over disjoint blocks'
status: scrapped
type: task
priority: normal
tags:
    - 13a-sweep
created_at: 2026-12-27T18:05:00Z
updated_at: 2026-12-27T19:05:00Z
---

From qou-yaig: (1) c3 at A = 4 needs P = 5 against the committed P_OF = 3, a long compute; (2) the ladder form rests on a trace law nothing states formally: BraidJuxtapositionMonoid proves the monoid and the commutation of disjoint blocks, not trace-multiplicativity over them. Done when: both are settled (Lean statement for 2; witness for 1).

Opened by the 13a sweep (qou-7sin) because qou-yaig is completed while this residue had no live tracker.

## 2026-12-27T19:05:00Z — 13a sweep correction (qou-7sin)

Scrapped: I opened this from qou-yaig's early 'What stays open' section and missed its later sections. Both items are settled. (1) c3 at A = 4: qou-yaig's own 'COMPLETE' section gives c3(4He) = 1329/256 at P = 5, and c4 at A = 2, 3, 4 as well. (2) Trace-multiplicativity over disjoint blocks is proved in Lean: `DisjointBlockMultiplicative` (HeckeTemperleyLieb/DisjointBlockTraceLaw.lean), `disjointBlock_of_braided` on every braided tower, instantiated on the Iwahori-Hecke tower as `disjointBlock_heckeColimit` (BraidKnotOctonion/HeckeColimitMarkovTrace.lean), with the connected-sum form `tr_towerRep_csum`. Nothing left to track.
