---
# qou-pnzy
$schema: bean/1.0.0
title: Canonical layered/veering triangulation of 3-braid closure-plus-axis complements from the Farey word
status: completed
type: task
priority: normal
tags:
    - graph-theory
created_at: 2026-11-29T18:08:33Z
updated_at: 2026-12-27T16:51:11Z
parent: qou-tpzf
---

From docs/audits/2026-11-29-bring-icosahedral-volume-options.md (owner questions 2026-11-29 18:01-18:06Z). Option 1a (recommended). Farey words RL, R^2L, R^4L proved in QOU/Observations/LeptonFareyWords.lean. Next: shape/gluing equations for the layered triangulation of the 4-punctured-sphere bundle (closure plus axis), via LayeredFlipPtolemyStokes; Guéritaud-Futer 2006 and Agol 2011 cited. Backups 1b Epstein-Penner/Ford (needs SnapPy, case by case), 1c octahedra per crossing (not canonical). Caution: closure-plus-axis complement is not the knot complement except for 4_1.

## 2026-12-15 — re-measured, still open (milestone drain round 2, conjectures slice; https://claude.ai/code/session_01Qmmkt8aUZmDYSYiHEg3MwY)
Checked against main 129211883 and the 124 PRs merged since 2026-12-14 20:00Z: no merged PR or main commit since then names this bean or its labels; nothing in it is done or superseded.
Theme: Bring graph theory (card G1).



## 2026-12-27 11:53Z claimed
Claimed by 'Prove volume additivity over blocks'.



## 2026-12-27 14:00Z proved for every cyclic word with both letters R and L
This includes the three lepton words. litlfred/qou#20765 is in the merge queue; close this bean when it merges. Still cited, not proved: that the glued space is the four-punctured-sphere bundle, that is, the complement of the closed 3-braid together with its axis.



## 2026-12-27 14:01Z
'Prove volume additivity over blocks' takes the bundle step: the layered gluing is the bundle with fibre the four-punctured sphere (litlfred/qou#20766). The link with its axis comes after that.



## 2026-12-27 15:22Z
litlfred/qou#20765 (every such word is hyperbolic) is merged. For every cyclic word with both R and L, the glued space of the layered triangulation is the bundle of its matrix, and also the complement of a closed 3-braid with its axis: litlfred/qou#20839, in the merge queue. Close this bean when 20839 merges. Not stated: which of the two mirror images the braid is.



## 2026-12-27 15:47Z chirality
The crossing signs of the letters are proved for every word: R is σ₀ and L is σ₁⁻¹, so the muon word is σ₀²σ₁⁻¹ and not its mirror image. The PR waits on the owner's card. Not proved: that the homeomorphisms preserve orientation, and the isotopy to the polygonal closed braid.



## 2026-12-27 16:51Z closed
Merged into main:
- litlfred/qou#20839: the closed 3-braids and their axis, for every word in R and L.
- litlfred/qou#20848: which of the two mirror images the braid is.
