---
# qou-g7f6
$schema: bean/1.0.0
title: 'Conjectural sorries: lepton tower + tower depth + motivic perpetual'
status: completed
type: task
priority: normal
tags:
    - reorg-2026-10-04
created_at: 2026-08-04T01:39:43Z
updated_at: 2026-12-22T10:40:00Z
parent: qou-v2om
---

Conjectural sorry items (not provable, tracked): lepton_mass_tower_canonical (2), n_v_tower_depth_ninety (1), motivic_perpetual_obstruction (1), kashaev_volume_conjecture (2). These are genuine open conjectures.

- **Round 89 (`https://github.com/litlfred/qou/pull/8408`, head `10a16c52a2f1ad211bfb233927428389e8e4dd3e`)**: Formalized theorem + 80-dps witness (`status: in-progress`).



## 2026-11-29 — claim released (owner card: reset claims quiet > 3 h)
Status in-progress → todo. No bean update since before 07:22Z and no open PR updated in the last 3 h cites this bean or its branch. Owner tapped "Reset quiet >3h" in thread "Drain the stability epic". Re-claim with `beans update <id> --status in-progress` if you are working it.

## claim 2026-12-22

Claimed by thread "Prove the 3D binding network conjectures" (drain lane D3, qou-10v9 part 2).

## Re-measured 2026-12-22 on main (34df18fb90d): closed, no conjectural sorry left

None of the four tracked items is a `sorry` any more:
- `motivic_perpetual_obstruction`: a proved `theorem` in `QOU/LiftingDescent/MotivicPerpetualObstruction.lean:59` (no `sorry` in the file).
- `n_v_tower_depth_ninety`: `observations/n-v-tower-depth-ninety.lean` now states the value as `class TowerDepthNinetyConjecture` (line 26), docstring line 20: "A genuine projection (no `sorry`); the conjectural content is the *value* `= 90` below."
- `lepton_mass_tower_canonical`, `kashaev_volume_conjecture`: no declaration of either name in `folio/` Lean; the Kashaev statement is the conjecture block `conj:kashaev-surreal`.

The open mathematics is carried by those conjecture classes and blocks, which have their own work items; this work item only tracked the sorries. PR #8408 not needed.
