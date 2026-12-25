---
# qou-q6ji
$schema: bean/1.0.0
title: 'Epic: MathlibExt: quantum 6j infrastructure'
status: completed
type: epic
priority: high
tags:
    - strangler
    - mathlibext
    - six-j
created_at: 2026-12-17T13:34:06Z
updated_at: 2026-12-25T14:06:17Z
parent: qou-ifwe
---

Owner directive (litlfred, 2026-12-17, verbatim): "add needed 6j mathlib infra"

Reusable, division-free infrastructure for U_q(sl2) / Temperley-Lieb recoupling under folio/quantum-observable-universe/lean/MathlibExt/QuantumSixJ/ (namespace MathlibExt.QuantumSixJ), over a generic [CommRing R] with loop value delta. Pure algebra: terminating sums only, no reals, no fitting. Author session: session_01EucfRpt9tZKHoAX6iuAxzo. Consumers: N-table worker (N18 via the 6j associator), vacuum-stratum worker (V1, u_n(delta)).

## Children
- qou-q6j1 part 1: carrier (qInt, qFact, qBinom) and the spin-1/2 hook associator. PR #15415.
- qou-q6j2 part 2: theta, tetrahedron, 6j symbol (cleared), Racah sum, orthogonality, pentagon, symmetries.

## Existing corpus this builds beside (not duplicated)
- QOU/PreTranscription/T2VacuumAetherHypothesisStrata.lean: chebU (same recursion as qInt; MathlibExt may not import QOU, bridge lemma to be added on the QOU side).
- QOU/MassTheory/RacahSumIntegrality.lean, RacahSchultenGordon*.lean: Racah sum over a unit q, Schulten-Gordon recursion.
- HeckeTemperleyLieb/SixJLevelFour*.lean: pentagon at level 4 over Q.
- HeckeTemperleyLieb/RTL/JonesWenzl*.lean, QOU/MassTheory/MTower/JonesWenzl*.lean.

## 2026-12-25 — completed (thread "Drain work items on epics")
All children are completed (q6j1 via PR 15415, q6j2 via PR 15423, q6j3 via PRs 18457 and 18703). Goal checked on main c111686de3: MathlibExt/QuantumSixJ/ has 15 modules covering qInt, the spin-1/2 hook, theta, tetrahedron and its symmetries, the cleared 6j symbol, the Racah sum and its recurrences, orthogonality, the pentagon (Biedenharn-Elliott) and the root-of-unity case, with no sorry. The owner's ask, "add needed 6j mathlib infra", is met.
