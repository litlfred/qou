---
# qou-wbd3
$schema: bean/1.0.0
title: Drain the strangler debt admitted to land Weil's bound (22 pre-transcription files, 11 base-ring files, 4 per-theorem units)
status: completed
type: task
priority: normal
tags:
    - strangler
    - lean-formalisation
created_at: 2026-12-23T04:05:00Z
updated_at: 2026-12-31T16:25:00Z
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



## 2026-12-24 05:13Z electric charge thread
litlfred/qou#18716 (lower bound, root families and constant extensions over commutative rings) and #18721 (Frobenius counts, action on an integral closure, no base field) are with the merge steward. 5 of 22 pre-transcription files are drained: RecipRoots, TwistedNoDec, NoDec, ChartTower, GaloisAction. The other 17, of which 15 have a field, wait on a card in that thread about permanent exceptions; each field entry in base-ring-exceptions.json gives a counterexample over a ring, or the reason the field is forced. Next: the 4 per-theorem units in Transcendental/WeilRH (CurveRH 1, PowerSumsRe 3), by a finite power-sum argument in place of the limit.



## 2026-12-24 05:43Z
The 4 WeilRH per-theorem units are drained in litlfred/qou#18730, which is with the merge steward. The point-count criterion is proved in MathlibExt with Bernoulli's inequality and an explicit threshold. A fully finite proof is impossible, because the absolute value is archimedean. So norm_le_of_powerSum_re_le stays in Transcendental/WeilRH/PowerSumsRe with an explicit threshold, as the module's single archimedean step, and its debt is 0. What remains is only the 17 exceptions waiting on the card.



## 2026-12-24 07:20Z owner ruling
litlfred chose "Keep these 17" on the card in 'Derive electric charge from braid writhe', so the 17 Weil-bound files stay as permanent exceptions. litlfred then wrote "Fix others". The ruling is recorded in owner-rulings.md on the qou-fbrh branch. Close when PRs 18716, 18721 and 18730 merge and the exceptions entry lands.

## 2026-12-31 — Verified Closed

All three closing PRs merged on 2026-12-24 (`#18716` `0bd17ca85839`, `#18721` `7934c46be2a6`, `#18730` `8a59dfb0e9c4`). Verified on `origin/main` (`3e204429f3da`): `0` `WeilRH` entries remain in `docs/audits/transcendental-per-theorem-baseline.json`, the owner ruling "Keep these 17" is recorded at `docs/coordination/owner-rulings.md:2243`, and all 17 permanent base-ring exception entries are in `docs/audits/base-ring-exceptions.json`.
