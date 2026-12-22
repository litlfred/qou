---
# qou-gru6
$schema: bean/1.0.0
title: 'Lean: construct an Ocneanu MarkovTraceFamily at general z on the presented Hecke tower (discharges trm-hopf-sigma1-sq existence)'
status: completed
type: task
priority: normal
tags:
    - lean
    - formalisation
    - braids-and-knots
created_at: 2026-12-11T20:15:36Z
updated_at: 2026-12-22T13:35:00Z
parent: qou-k4oq
---

Owner ruling 2026-12-11 (Formalise now). prop:trm-hopf-sigma1-sq-closed-form is now computed in QOU/BraidsAndKnots/TrMHopfSigma1SqFromHecke.lean for EVERY MarkovTraceFamily on QOU.SchurWeyl.Hecke (trM_sigma0_sq_conventionD). Remaining gap: no MarkovTraceFamily instance exists at z != 0 (MarkovTraceUnique.lean proves uniqueness only). Construct the Ocneanu trace (Jones 1987 / Ocneanu) as a MarkovTraceFamily, e.g. by packaging the seminormal/ocneanuWeight trace (cyclicity + consistency), at convention D z = q^3/(q^2+1). Then instantiate trM_sigma0_sq_conventionD.

## 2026-12-22: closed, met on main
The Markov trace exists as a `MarkovTraceFamily`: `ocneanuMarkovTraceOf` (convention D, commutative ring) and `SeminormalRep.ocneanuMarkovTraceEveryZ` (every z). `QOU.Braiding.trM_sigma1_sq_closed_form` takes any linear functional with tr 1 = 1 and tr sigma = z, so it applies to them. `trM_sigma0_sq_conventionD`, named above, is no longer in the tree.
