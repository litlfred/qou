---
name: lone-edge-share-stokes-walk
description: 2026-12-05 edge share from Stokes walk geometry; s=1/2 = z_D(q=1); min(1,2/t) fixes 2H,3H,4He; PR 12136, issue 12135
---
- PR 12136, issue 12135, probe computations/probes/lone_edge_share/ (prereg first), audit docs/audits/2026-12-05-lone-edge-share-stokes-walk.md. Scope (a)/(b), nothing wired. Split: Stokes thread (PR 12113) owns the Markov-trace share (predicts lone edge = z_D), I own 2H/3H application.
- 1/2 = z_D at q=1 (exact). Production 2H = edges 2.278 only; 3H edges 6.352 + face 2.780. Target shares 0.9765 / 0.8975.
- R4 min(1,2/triangles through edge): 2H +2.4, 3H +7.7, 4He -6.3 %, bulk median 13.8 vs 13.1 (R0). z_D rule fixes bulk median (8.6%) not light. Prereg mean criterion failed by all: dominated by exotics (5Be +6708%); bad criterion.
- Needs PR 12115 evaluator (probe argv[1]); shell term not reproduced. Open: R3 vs R4 (4He distinguishes); Conditional row needs Lean class + 2542 table rerun + owner go.
