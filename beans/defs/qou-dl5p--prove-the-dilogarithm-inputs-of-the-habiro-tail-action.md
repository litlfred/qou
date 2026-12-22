---
# qou-dl5p
$schema: bean/1.0.0
title: 'Prove the dilogarithm inputs of the 4_1 Habiro-tail action, and correct its remarks'
status: completed
type: task
tags:
    - result-completeness
created_at: 2026-12-22T17:10:00Z
updated_at: 2026-12-22T21:18:00Z
parent: qou-vwtg
---

prop:habiro-tail-archimedean-action assumed the three functional equations of the dilogarithm (reflection, duplication, Landen) and the integral of ln(2 sinh s). Branch claude/project-thread-dj3ne9 proves all of them from results already in the library, so Li_2(phi^-2) = pi^2/15 - ln^2 phi and A_0 = pi^2/5 have no hypotheses.

An independent review also found, and a second computation confirmed: the probe `qbeta_double_twist_lovejoy_osburn_probe.py` used a wrong inner saddle. The action of 6_1 (q > 1) is 1.5732, not 1.6433; that of 8_3 is 0.9677, not 0.9913. The geometric action in the variable ln q is Vol(4_1) = 2.030, not Vol/pi.

## Done when
The PR is merged (owner card first, as for every math PR) and qou-x40x is closed with it.

Thread "Complete the surreals appendix results".

## 2026-12-22 closed
PR #17458 merged 21:17:20Z (merge commit 1f0e10ac91), with the owner's OK on a card at 20:14:58Z.
