---
# qou-pzx7
$schema: bean/1.0.0
title: 'GAP: cor:jet-prolongation-C for the projective state bundle'
status: completed
type: task
priority: normal
tags:
    - narrative-proof
created_at: 2026-11-29T16:33:44Z
updated_at: 2026-12-28T05:17:38Z
parent: qou-uisz
---

The proof now covers the case where S is a vector bundle associated to P (e.g. P x_G C^2). The state bundle S = P x_G CP^1 is a projective bundle; give the connection on J^1 S via the horizontal distribution of A and the Fubini-Study vertical metric, and decide whether (C, Theta~, G, S') satisfies the archimedean QOU conditions (now stated as not asserted; brane-tower-levels relies on it). Lean jet_prolongation_C formalises only dimension preservation.

From the narrative-proof owner-items pass, 2026-11-29.



## 2026-12-28 01:55Z claimed
Claimed by 'Prove Bloch group and Borel regulator results' (session_01Qmmkt9PdEQ9PEGgumienYD), to work while the qz4w card is pending.

2026-12-28: settled, waits for the owner's card (project files bloch-group-drafts/fibre-jet-connection/commit.patch). New `prop:fibre-jet-connection` (Lean `MathlibExt.VerticalConnection.fibre_jet_connection`, any commutative ring): the vertical connection v[X,W] + Levi-Civita of the fibres on J^1 E for any fibre bundle with isometric structure group. (C, Theta~, G, S') is NOT an archimedean quantum universe: the fibre of S' is O(r), of dimension r(r-1)/2, never 2. Older conflicts found, not changed: weight-space-decomposition-brane (fibre su(2) of ad S_n for every n), direct-limit-algebra-remark (tau of the direct limit algebra), notation-collisions line 23 (reads prop:euler-char-stability as tr(id) = chi_eu(S_n)); in tension: q-harmonic-basis-brane, archimedean-lifting-intro, arc-space-brane-tower.



## 2026-12-28 02:38Z
Done, reviewed and checked; waits for the owner's card in 'Prove Bloch group and Borel regulator results'.
- In Lean, over any commutative ring: the connection exists on the jets of any fibre bundle whose structure group acts by isometries.
- (C, Θ̃, G, S′) is not an archimedean quantum universe, because the fibre of S′ is O(r), never P¹(ℂ).

2026-12-28 05:06Z: merged, PR 21159 (issue #21158, owner tap 03:20Z).



## 2026-12-28 05:18Z: litlfred/qou#21159 merged
Closed.
