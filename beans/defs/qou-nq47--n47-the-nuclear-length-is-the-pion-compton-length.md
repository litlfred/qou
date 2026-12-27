---
# qou-nq47
$schema: bean/1.0.0
title: "N47: The nuclear length is the pion Compton length: the nearest-neighbour spacing of the close-packed…"
status: todo
type: task
priority: normal
tags:
    - named-choices
    - decision-log
created_at: 2026-12-11T16:30:00Z
updated_at: 2026-12-11T16:30:00Z
parent: qou-nt13
blocked_by:
    - qou-nq46
targets:
    - 'prop:calibration-lengths'
---

Open question DR-1111 in the decision log (decisions/records/DR-1111.json): can named choice N47 be derived, merged or retired, or must it stay a choice?

Register row: folio/quantum-observable-universe/introduction/intro-named-choices.md (group "Nuclear length and conventions"). Rests on: N46. Changing or retiring the choice needs the owner's card.

## 2026-12-22 — narrowed by prop:calibration-lengths (PR 14249)
Clause 1 proves every length monomial in hbar, c, m_e, m_pi is lambda_C (m_pi/m_e)^e, so lambda-bar_pi is the only hadronic length unit the calibrations give. N47's remaining content is the pure numbers d = (3/2) lambda-bar_pi and a/d = 1/3. Narrowing the row is a content change: offered to the owner on a card in thread "Find open derivations the length scale closes", https://claude.ai/code/project/chan_01H9cBvdoT3vcjHkS7QAyTqg?thread=cmsg_01H9cBvdoT3vcjHkS7QAyTqgCvJrPWRLBAuNwt7puBLHLm. Not done without the owner's answer.

## 2026-12-23 — thread "Narrow the open N-table derivation gaps" (https://claude.ai/code/session_01Qmmkt5KtPtDigr7KY9h8VB)
N47 is narrowed: chosen are the unit, two strands of one pion range each, and d = 3a (Lean T2NuclearLengthStrandPair). PR 18345 corrects the row; the proofs go in the PR for issue 18371. The row stays active.
