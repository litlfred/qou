---
# qou-4tee
$schema: bean/1.0.0
title: 'EPIC: Higgs carrier: 4_1 vs T(2,8)'
status: in-progress
type: epic
priority: high
tags:
    - sm-8fold-open
    - stability
created_at: 2026-12-04T15:55:00Z
updated_at: 2026-12-26T12:25:00Z
parent: qou-0uga
---

Open item from the SM / eightfold-way hub thread "Run the stability epic on SM and 8-fold gaps" (Carl, 2026-12-04: "make sure each is epic under milestone and siblings attacking").

**Owner thread:** S4 Derive electroweak hypercharge and Higgs.

Carl's Dec 4 tap keeps both 4₁ and T(2,8) open. Derive a discriminating invariant/test. S2's S5 test (if applied to all carriers) would exclude T(2,8) (conditional). CategoricalHiggsMechanism wants lk = 1 bosons.

**Related beans:** qou-pgzo, qou-ukqh.

Rules: no empirical values in formal proofs; no fitting; literature first; axiom / core-definition / master-parameter changes need Carl's own tap. Cross-front map: project file stability-sm-8fold-2026-12-04/gap-map.md.


- 2026-12-22 (bean qou-ftqw, thread "Consolidate the milestone hierarchy"): owner tapped "Merge to 7 and re-home epics" on the card "Merge the qou milestones down to seven?".  Moved under qou-0uga.
- 2026-12-25 (S4 thread): results on main via PR #15493 (merged 2026-12-18): under the CP antiparticle no T(2,2k) is self-conjugate (Lean `HiggsCPReadings.not_isConj_mirror_of_expSum`); only L10n36 passes both CP self-conjugacy and two-component boson (genus 2 braid orientation, D⁴; other orientation open); helicity reading excludes T(2,8). Owner card on which reading holds for neutral bosons is open. Notes: /mnt/project-files/n12-electroweak-attack-2026-12-18/followon-higgs-qou-4tee.md. Higgs dressing D¹ labelled fitted beside derived D⁴ (replayed on main 694216a7588).

## 2026-12-26T12:25Z criterion study (S4 thread)
Preregistered criteria K1 (CP self-conjugacy on h vs doublet H), K2 (N12 two components), K3 (genus budget, -chi = 6), K4 (custodial swap as mirror vs component exchange); probe 21/21 as predicted. If the carrier stands for h: no candidate survives main rulings (no_candidate_h_two_comp_budget). If it stands for H/Phi with h its A+ channel (main reading): T(2,8) is the unique survivor (t28_unique_K2_K3_K4x). L10n36 components are square knot + unknot, so no component exchange. Branch claude/higgs-carrier-criterion-2026-12-26 @9528354e629, Lean HiggsCarrierCriterion.lean; owner card posted. 4_1 and T(2,8) stay open per Dec 4 ruling until Carl taps.
