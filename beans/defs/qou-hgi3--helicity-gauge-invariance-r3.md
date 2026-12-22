---
# qou-hgi3
$schema: bean/1.0.0
title: 'Prove HelicityGaugeInvariance on R^3 (cited helicity03mmj Thm 2.2, named hypothesis of KhesinHelicityR3)'
status: completed
type: task
priority: normal
tags:
    - lean-formalisation
parent: qou-pcit
created_at: 2026-12-22T18:56:28Z
updated_at: 2026-12-22T21:54:39Z
---

Self-serve pool line "cited-proof HelicityGaugeInvariance". Prove the Poincare lemma for C1 closed 1-forms on R^3 and the integration by parts, and make khesinTheorem22 unconditional.

## Done when

HelicityGaugeInvariance is a theorem with the three standard axioms, and KhesinTheorem22 holds for every VolDiffeo with no hypothesis.

Claimed 2026-12-22T18:56:28Z by thread "Prove cited information and knot results in Lean", session https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H

- 2026-12-22T19:03Z: proved. QOU.FluidDynamics.KhesinHelicityR3.khesinTheorem22 holds for every VolDiffeo with no hypothesis; axioms propext, Classical.choice, Quot.sound. Branch claude/project-thread-g0novz at e458e2b102. Waits for the owner's card.

2026-12-22 20:35Z: in PR #17613 (owner approved opening and merging on a card), with the merge steward at head fcadd703c7. All gates pass. Close on merge.

Merged in PR 17613 (2026-12-22 21:48Z).
