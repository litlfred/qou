---
# qou-wbd3
title: Drain the strangler debt admitted to land Weil's bound (22 pre-transcription files, 11 base-ring files, 4 per-theorem units)
status: in-progress
type: task
priority: normal
tags:
    - strangler
    - lean-formalisation
created_at: 2026-12-23T04:05:00Z
updated_at: 2026-12-24T04:17:07Z
parent: qou-stm0
---

Drain bean for the strangler debt admitted with Weil's bound for Bring's curve (bean qou-8e6n, issue #17602): PR #17919 (lower bound) and the final Weil's-bound PR from branch claude/project-thread-q0e601. Admission is pending the owner card "Admit the reduced strangler debt and land Weil's bound?" (2026-12-23).

Debt to drain:

- pre-transcription (stage 4 in docs/audits/pre-transcription-baseline.json), 22 files:
  - PR #17919 (11): QOU/MathlibExt/WeilLowerBound/{ChartTower,FrobeniusCount,FrobeniusElements,FrobeniusPower,GaloisAction,Main,ProjectiveLine,RationalPlaces,Transport,TwistedCount,TwistedSum}.lean
  - final PR (11): QOU/MathlibExt/CurveRH/{BringZeta,ConstExtGalois,Main,OneField,ConstantDescent,LocalZeta,RationalPlace,RecipRoots,Statement}.lean, QOU/MathlibExt/Bombieri/TwistedNoDec.lean, QOU/MathlibExt/WeilLowerBound/NoDec.lean
- base-ring exceptions (docs/audits/base-ring-exceptions.json), 11 files: QOU/MathlibExt/CurveRH/{BringZeta 3,ConstExtGalois 10,Main 4,OneField 7,ConstantDescent 5,LocalZeta 2,RationalPlace 6,RecipRoots 3,Statement 2+1 tactic}, Bombieri/TwistedNoDec 2, WeilLowerBound/NoDec 5 (field-class counts).
- transcendental per-theorem, 4 units: QOU/Transcendental/WeilRH/CurveRH.lean (1, curveRH_of_lower_bound uses a limit argument), QOU/Transcendental/WeilRH/PowerSumsRe.lean (3).

Routes: the per-theorem units go if the lower-bound criterion is proved by a finite argument on power sums (no atTop); the field-level files go only with a ring-level restatement of function fields over a finite field, or an owner ruling that they are field-bound in substance (reasons are recorded in the exceptions file).

## Done when

Every entry above is gone from its baseline or exceptions file (or the owner rules it permanent and the ruling is in docs/coordination/owner-rulings.md), and the three ratchet checks show no entry for these files.



## 2026-12-24 04:17Z claimed
Claimed by 'Derive electric charge from braid writhe'. Base-ring entries first, one PR per batch.
