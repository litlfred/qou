---
# qou-xs4g
$schema: bean/1.0.0
title: 'Koide''s relation in QOU: state the CV and power-mean forms in Lean; record the Z3-orbit vs reflection result'
status: completed
type: task
priority: normal
created_at: 2026-11-29T16:44:49Z
updated_at: 2026-12-22T19:40:29Z
parent: qou-8lxd
---

First pass (pre-registered). The angle/equipartition/circulant forms are already proved over a CommRing; the CV and power-mean forms are one-line corollaries not yet stated. In the Hecke (2,1) block the e→μ connector is a rotation but every step into τ is a reflection, so the ruled words do not form Brannen's Z3 orbit without a chosen axis (a selection, not a derivation).

Source: /mnt/project-files/koide-2026-11-29/report.md (filed 2026-11-29 by the thread "File today's explorations under milestones").

2026-12-15: CV and power-mean forms proved in Lean (koide_iff_variance_eq_mean_sq, koide_iff_power_mean) in PR #14658 / issue #14657. The Z3-orbit vs reflection record is not done here. Complete on merge only if that part is judged covered.

2026-12-15: PR #14658 merged (CV and power-mean forms). The Z3-orbit vs reflection record remains, so the bean stays open.

## 2026-12-22 claim released
Reset in-progress → todo: no bean update for more than 48 h, no running lane holds it (milestone-drain-2026-12-22/round5 lane map) and no open PR from either swarm names it. Owner's standing rule of 2026-11-29 ("Reset quiet >3h", docs/coordination/owner-rulings.md). Re-claim before working; re-measure on main first.

## 2026-12-22T16:04:25Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Claimed. Working on the remaining part: the Z3-orbit versus reflection record in Lean.

## 2026-12-22T16:32:47Z ("Complete the Standard Model and isotope results", round-5 lane F5)
LeptonWordPermutationOrbit.lean (commit a124211726): the muon and tau words have the same S3 image, so the three words are not one cyclic orbit. This corrects the first line of this bean, which used the retired tau word: with the ruled word every connector is a rotation, not a reflection. Close when the PR merges; it waits on an owner card.

## 2026-12-22T17:55:12Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Draft PR https://github.com/litlfred/qou/pull/17456 (issue #17455) carries the results at 81793316f7 (owner tapped "Open one PR", 2026-12-22T17:51Z). Merging waits on its own card.

## 2026-12-22T19:40:29Z ("Complete the Standard Model and isotope results", round-5 lane F5)
Merged to main in PR #17456 (owner approved the merge on a card, 2026-12-22 18:09Z; merged). Closing.
