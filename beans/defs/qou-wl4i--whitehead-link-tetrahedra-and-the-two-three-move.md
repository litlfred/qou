---
# qou-wl4i
$schema: bean/1.0.0
title: "The 2-3 move and the Whitehead link's four geometric tetrahedra, proved in Lean"
status: completed
type: task
priority: normal
tags:
    - bloch-group
created_at: 2027-01-01T21:10:00Z
updated_at: 2027-01-01T21:10:00Z
---

Follows qou-f8bc. Owner, 2027-01-01: "keep working. make sure some one is queued to attack all". The two facts that were still cited are now proved.

Claimed by thread "Prove the figure-eight's geometric tetrahedra", branch claude/pachner-whitehead-2027-01-01 (no PR before the owner's yes on a card; the card is posted).

## Done when

- A 2-3 move changes the shapes by the five-term relation over any commutative ring (`shapeClass_five_points`) and does not change the glued space (`Glue.IsMove.exists_homeomorph`). Lean done.
- The complement of the Whitehead link is four ideal tetrahedra, and every complete structure with them ideal has the shapes i and the class 4[i] (`whitehead_blochClass`). Lean done.
- A quantum 2-3 move with two parameters and non-commuting arguments forces both parameters to be the commutator (`pentagon_iff`). Lean done. The present axioms give no such mixed move (argued by hand, not in Lean).
- The pull request is merged.

## Pull requests (2027-01-01)

- https://github.com/litlfred/qou/pull/22642 merged 21:53Z: the 2-3 move, the Whitehead link, one parameter in the quantum pentagon.
- https://github.com/litlfred/qou/pull/22671 merged, on Carl's tap: the same for 5_2 (`fiveTwo_blochClass`, class 3[y]), the equations of #22637 have the solutions of the proved gluing (`exists_solution_iff`), and one corrected sentence on the Whitehead page.
