---
# qou-ifhs
$schema: bean/1.0.0
title: 'Settle conj:hbar-derivative-reading: The hbar-derivative of the stripped log-mass reads as Vol over hbar squared'
status: in-progress
type: task
tags:
    - result-completeness
    - observations
created_at: 2026-12-07T23:38:36Z
updated_at: 2027-01-01T05:05:00Z
parent: qou-dtg4
targets:
    - 'conj:hbar-derivative-reading'
---

Tracking bean for the conjecture block `folio/quantum-observable-universe/observations/hbar-derivative-reading.ts` (conj:hbar-derivative-reading, "The hbar-derivative of the stripped log-mass reads as Vol over hbar squared"). Lean carrier: `QOU.Transcendental.MassTheory.HbarCarrier.HbarDerivativeCarrier`.

## Done when
Either (a) the carrier is proved from the QOU axioms with no measured input and the block is promoted to a proved result (narrative statement, explanatory narrative proof, agreeing Lean), or (b) it is refuted or superseded and, with the owner's consent, retired to fsh-guts. Owner decides any change of statement.

Created by the observations result-completeness drain (epic qou-dtrs).

## 2026-12-27 claimed ("Drain the exposition backlog lane")
Testing the reading for L = log of the braid-class mass. Clearing denominators, -D(m)·ħ² = V·m; at q = 1 ħ = 0 and m is not zero, so V = 0. So the reading cannot come from the mass of a fixed braid; it needs the N-coloured Kashaev sequence.

## 2026-12-27 owner choice: "Add theorem, keep conjecture"
Proved prop:log-mass-slope-not-volume (PR 20925): for the mass of a fixed braid class the reading forces V = 0. The conjecture is now limited to the sequence of Kashaev, and stays open. What is left: say why that sequence would be a mass, and in what sense L is a function of real hbar.
