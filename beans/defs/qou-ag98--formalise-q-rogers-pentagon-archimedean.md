---
# qou-ag98
$schema: bean/1.0.0
title: 'Formalise the O((q-1)^2) q-deformed Rogers five-term relation (conj:q-rogers-pentagon-archimedean)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - tracking
created_at: 2026-12-11T14:31:46Z
updated_at: 2026-12-14T23:46:15Z
parent: qou-r9ih
---

Demoted from prop:q-rogers-pentagon-archimedean by the result-completeness drain 2026-12-11 (owner standing rule, verbatim "Yes, standing rule (Recommended)", rule 1). The lean.ref QRogersAnalyticContinuation is a class whose predicate is read as q = 1; neither the q-dilogarithm series, the uniform O((q-1)^2) estimate nor the classical Rogers-Abel five-term identity (not in Mathlib) is formalised. The narrative proof (1/[n]_q = phi(nh)/(n phi(h)) with phi(t) = t/sinh t even, so the first-order variation vanishes; uniform second-order bound) appears complete given the classical identity at q = 1.

## Done when

Lean: the Rogers five-term identity for the real dilogarithm on (0,1)^2 (or a citation with provedIn), the bound |1/[n]_q - 1/n| <= C n h^2 uniformly, and the resulting O(h^2) estimate uniform on compacts; then restore the block to a proposition.

Reconciled 2026-12-14 (milestone drain qou-sfms, batch C): done on main @ba19585. prop:q-rogers-pentagon-archimedean is restored to a proposition with Lean QOU.Transcendental.MassTheory.QRogersPentagonEstimate.qRogers_pentagon_estimate (folio/quantum-observable-universe/mass-theory/q-rogers-pentagon-archimedean.ts, status note 2026-12-11).
