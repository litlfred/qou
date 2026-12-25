---
# qou-dm8q
$schema: bean/1.0.0
title: 'EPIC: N = 3: derive the flavour fundamental''s dimension'
status: in-progress
type: epic
priority: high
tags:
    - sm-8fold-open
    - stability
created_at: 2026-12-04T15:55:00Z
updated_at: 2026-12-22T09:31:11Z
parent: qou-0uga
---

Open item from the SM / eightfold-way hub thread "Run the stability epic on SM and 8-fold gaps" (Carl, 2026-12-04: "make sure each is epic under milestone and siblings attacking").

**Owner thread:** S1 Derive eightfold flavour SU(3) and GMO.

Derive N = 3 instead of postulating it. Routes: docs/coordination/eightfold-n3-surface.md, qou-8pl3, atomicity chain qou-atsd T2–T6 (T2 wired in PR #11307, conditional on hEmbed, hRankSp). Name the cheapest premise and discharge it in Lean.

**Related beans:** qou-8pl3, qou-atsd-t2, qou-atsd-t3, qou-atsd-t4.

Rules: no empirical values in formal proofs; no fitting; literature first; axiom / core-definition / master-parameter changes need Carl's own tap. Cross-front map: project file stability-sm-8fold-2026-12-04/gap-map.md.

## 2026-12-18 — S1 follow-on (PR #15614)
`QOU/Confinement/AtomicityTangentForm.lean`: T6 proved from the definitions (a dual-number tangent of a J-preserving group is symplectic ⇒ `SelfDualToSymplectic`). T4 evidence at SL₂ only: the diagonal-torus tangent space is K·diag(1,−1), dim 1 = rank 𝔰𝔩₂; general `RankGroupEqRankLie` open. W stays postulated.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Moved under qou-0uga.

- 2026-12-25 (S1 restart): PR #15614 MERGED 2026-12-24 20:14Z (AtomicityTangentForm: T6 from the definitions, SL₂ case of T4; ConductorSevenModular: PSL(2,7) relations ring-first, braid action, irreducibility). General T4 (`RankGroupEqRankLie`) is owned by thread "Prove rank G equals rank Lie G" (AtomicityGroupRank now over an integral domain, 2026-12-20); level-7 selection by thread "Derive why flavour picks conductor 7". W stays postulated (owner card 2026-12-04).
