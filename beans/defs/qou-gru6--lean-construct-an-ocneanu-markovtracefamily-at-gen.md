---
# qou-gru6
$schema: bean/1.0.0
title: 'Lean: construct an Ocneanu MarkovTraceFamily at general z on the presented Hecke tower (discharges trm-hopf-sigma1-sq existence)'
status: todo
type: task
priority: normal
tags:
    - lean
    - formalisation
    - braids-and-knots
created_at: 2026-12-11T20:15:36Z
updated_at: 2026-12-14T23:39:10Z
parent: qou-k4oq
---

Owner ruling 2026-12-11 (Formalise now). prop:trm-hopf-sigma1-sq-closed-form is now computed in QOU/BraidsAndKnots/TrMHopfSigma1SqFromHecke.lean for EVERY MarkovTraceFamily on QOU.SchurWeyl.Hecke (trM_sigma0_sq_conventionD). Remaining gap: no MarkovTraceFamily instance exists at z != 0 (MarkovTraceUnique.lean proves uniqueness only). Construct the Ocneanu trace (Jones 1987 / Ocneanu) as a MarkovTraceFamily, e.g. by packaging the seminormal/ocneanuWeight trace (cyclicity + consistency), at convention D z = q^3/(q^2+1). Then instantiate trM_sigma0_sq_conventionD.
