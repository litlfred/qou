---
# qou-gt6r
$schema: bean/1.0.0
title: 'GAP: derive the equatorial-belt activation rule N(N+1) > 6 behind the FCC magic closures'
status: todo
type: task
priority: normal
created_at: 2026-12-29T08:40:00Z
updated_at: 2026-12-29T08:40:00Z
parent: qou-ncxf
targets:
    - 'prop:fcc-gamow-teller-selection'
---
The proof of `prop:fcc-gamow-teller-selection` (item 1) uses the rule that a layer N folds its 2(N+1)-state equatorial belt exactly when N(N+1) > 6, which reproduces the magic closures (2, 8, 20, 28, 50, 82, 126, 184). It cites `prop:framing-spin-orbit-belt-scale` for the rule, but that block does not contain it, and a corpus grep on 2026-12-29 finds it nowhere else. The owner card of 2026-12-29 08:37Z ("All three, one PR") labelled the threshold a selection in the statement.

Done when: the threshold is derived from a corpus object (for example the RMF saturation cited by the N43 merge, or the |S_3| = 6 belt count), with a Lean statement, or a scope-(a) negative is recorded. Until then the statement keeps the selection label.

Found by the RT-3 blind audit, pass 12 P06 (bean qou-da6d).
