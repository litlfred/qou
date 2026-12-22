---
# qou-xa8x
$schema: bean/1.0.0
title: Formalise shi2002 in Lean (prop:toffoli-hadamard-universality, provedIn)
status: in-progress
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
    - provedin-citation
created_at: 2026-12-11T14:40:00Z
updated_at: 2026-12-22T16:36:14Z
parent: qou-pcit
---

`prop:toffoli-hadamard-universality` (`folio/quantum-observable-universe/information-theory/toffoli-hadamard-universality.ts`) is provedIn **shi2002**: Thm. 1.2 (see also aharonov2003, Thm. 1).

Owner 2026-12-11, verbatim: "external citation counts as a proof.... but then needs bean to formalize in lean" (rule landed in #13421).

## Lean today

- No lean.ref.
- Block caveat: Lean pending: needs quantum-circuit types (no front yet). Tracked in bean xa8x.

The block's caveat already says "Tracked in bean xa8x", but no such bean existed. This bean takes that id so the reference resolves.

## Done when

Lean proves the statement shi2002 gives at the locator above, in the form the block uses, with no empirical values and no new axioms; lean.ref points at it; the block's caveat is updated. If part of the statement is out of reach, say which part and why in the block caveat.


## 2026-12-22, backlog lane 2 (evening)

Checked, still open: the Solovay-Kitaev compiler for each gate is packed in the hypothesis `THUniversalGateCompiler`; the theorem derives the statement from it.

## 2026-12-22 — closed as a duplicate (thread "Probe lattice stiffness and anisotropy")
Same block `prop:toffoli-hadamard-universality` and same source as qou-12h1, which is completed. On main 25651c4f38 the block's lean.ref is ref: "qou:QOU.InformationTheory.ToffoliHadamard.toffoli_hadamard_computational_universality" with validation "leanok". Nothing left for this twin.

## 2026-12-22 — REOPENED (correction to the duplicate close above)
QOU.InformationTheory.ToffoliHadamard.toffoli_hadamard_computational_universality (ToffoliHadamardUniversality.lean:1236) takes `(comp : THUniversalGateCompiler R s m Γ)` as an argument, and its length bound reads `comp.c_SK * (C.length + logInvEps) ^ comp.d`: the Solovay–Kitaev compiler is carried by that hypothesis, not proved. leanok here means proved from that premise. Its twin qou-12h1 was closed on the same theorem. Done-when still open: construct a THUniversalGateCompiler (or prove the approximation it packages) ring-first.

## 2026-12-22, claimed after the reopening

Claimed by thread "Prove cited information and knot results in Lean" (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H). Working on the premise `THUniversalGateCompiler`: prove the approximation it packages.
