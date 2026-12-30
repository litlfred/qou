---
# qou-stk5
$schema: bean/1.0.0
title: 'The 5_2 and 4_1 Stokes matrix identities to all orders in q'
status: completed
type: task
priority: high
created_at: 2026-12-23T11:15:00Z
updated_at: 2026-12-23T15:20:00Z
parent: qou-pcit
---
Owner direction, 2026-12-22 21:59Z, verbatim: "No exceptions. Do everything as general as possible".

Issue #18260. prop:fivetwo-stokes-unimodular said that the all-orders statements were checked numerically and not proved. Proved in Lean: MathlibExt/QDifferenceDuality.lean (duality for q-difference equations of any order over any commutative ring), QCalculus/FiveTwoStokes{QSeries, Determinant, Source}.lean, and figureEight_stokes_all_orders in QCalculus/FigureEightStokesDeterminant.lean. On top of the branch of issue #18240, whose card is open; the pull request follows after that one. Patch copies: project files, round5/stokes-all-orders/. Claimed by thread "Prove all temporarily approved results".

Merged in PR 18308 (3197ef492c, 2026-12-23 15:06Z).
