---
# qou-brpt
$schema: bean/1.0.0
title: 'Paper: three pages on Bring''s surface cite facts that Lean now proves'
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T04:05:00Z
updated_at: 2026-12-27T04:05:00Z
parent: qou-5vkl
---

The Lean is on main (litlfred/qou#20292 and litlfred/qou#20344). The text is older and still cites.

- `prop:genus-four-large-actions`: Kimura, no larger group than S5 in genus 4. Proved: `card_biholo_genus_four`.
- `prop:bring-theta-characteristic-orbits`: the passage from H to the theta characteristics. Proved on the surface: `bring_theta_orbits`, `bring_theta_count`.
- `prop:bring-weierstrass-point-orbits`: the sixty points are the Weierstrass points. Proved: `bring_weierstrass`.

## Done when
- [x] The three texts say what is proved, and cite only what is not.
- [x] An agent other than the author has read the texts against the Lean and signed here.
- [x] litlfred has said yes on a card, and the pull request is merged.

Claimed by the thread "Prove cited information and knot results in Lean", 2026-12-27 (https://claude.ai/code/session_01Qmmkt6Vx9S8JDg5t5LMy6H).

2026-12-27, second reading of `bring-pages.patch` by "Prove cited formal-group results in Lean" (not the author), against the Lean statements on main. Lean not compiled again by me. Signed for the three texts with the changes below; no further reading needed if they go in as written here.

**`genus-four-large-actions`: the argument "The largest group" is right.** Checked by hand: the point counts 36, 84, 126 and 72, 48, 18; Sylow counts 1, 36 and 1, 4, 16; the bounds 126 ≤ 78, 96 ≤ 24, 198 ≤ 38, all false; for four Sylow 3-subgroups the elements of 3-power order in the kernel are the intersection of the four, of order 3; the formula for ⟨σ⟩ is 6 = 4(2h' - 2) + 3a + (b - a). Add three reasons that the text leaves out:
1. Four subgroups, kernel: such an element normalises each Sylow 3-subgroup, so it lies in it. The image has order divisible by 3, because a Sylow 3-subgroup normalises no other one.
2. a ≥ 3: τ has a fixed point, so a ≥ 1.
3. "exactly when": S₅ acts faithfully on Bring's surface by permuting the coordinates, so with the bound it is the whole group.

**`bring-theta-characteristic-orbits`: agrees with `bring_theta_orbits` and `bring_theta_count`.** The old Scope said that the passage to tritangent planes is classical too. The new one dropped this, but the text above still uses it for the stabilisers of the 120 planes. Put it back. What Lean has: 120 different planes that touch the curve in three points, in orbits of 20, 20, 20, 60 (`BringTritangentPlanes.tritangent_planes`, MathlibExt/BringTritangentOrbits). Not stated: that these are all of them, or the correspondence with the odd theta characteristics.

**`bring-weierstrass-point-orbits`: agrees with `bring_weierstrass`, but the Scope says less than is proved.** The total weight is on main for every genus: `RiemannRoch.exists_weierstrass_finset` (the weights add up to g³ - g) and `simple_iff_ncard` (all weights are 1 exactly when there are g³ - g Weierstrass points), in QOU/MathlibExt/RiemannHurwitz/SimpleWeights.lean; `CompactSurface.weight_eq` carries weights to the surface. With 60 = 4³ - 4 points every weight is 1, without the action on differentials. Only that action is quoted. Say so, and correct the author note. Better: state "every Weierstrass point of Bring's curve has weight 1" as a short Lean corollary and name it.

2026-12-27: approved by litlfred on a card (04:02 UTC). Draft PR #20420; preflight running.

2026-12-27: merged with PR #20420 (9bf0dcd634 2026-12-27T05:25:31Z).
