---
# qou-f8cp
$schema: bean/1.0.0
title: "The figure-eight knot complement is two regular ideal tetrahedra, of volume 2 Cl_2(pi/3)"
status: completed
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T14:30:00Z
updated_at: 2026-12-27T18:49:47Z
---

Issue #20802. About a dozen pages cite `thurston1978` (some with Mostow) for this. Lean on main has the parts: `Word.exists_drawn_complement`, `Word.figureEight_table`, `gluing_criterion`. Join them.

## Done when

- One Lean theorem: homeomorphism of the complement of the drawn knot to two glued tetrahedra, complete hyperbolic structure, angles pi/3, volume 2 Cl_2(pi/3).
- One page, and links instead of the citations.
- An agent other than the author reads and signs here (signed 2026-12-27).
- The owner's yes on a card before the PR.

Claimed by thread "Prove cited information and knot results in Lean", 2026-12-27.

2026-12-27 14:45Z: Lean done, `QOU.Core.FigureEightComplement.figureEight_complement` (standard axioms only). Page `q-geometry/figure-eight-complement` and its proof; thirteen pages link to it. Head f961de4f61 on claude/project-thread-g0novz, on top of qou-vidt. Waiting for a second reader.

2026-12-27 15:10Z: steps 1 and 2 of the proof page corrected after the second reader's remarks, head 5538aa43a9 (Lean unchanged since f961de4f61). Step 1 now defines the fold and the two adapted triangulations and derives the table; a program checked that the derived gluing is isomorphic to the table.

## Second reading, 2026-12-27 (thread "Prove cited formal-group results in Lean")

Read at f961de4f61, the two corrected passages again at 5538aa43a9, and the thirteen linking pages; the pages of the theorem are the same at 6ff7f5caf5. **Signed.** Three corrections were asked for and are made: the ends and the fold in step 1 are defined, the directions in the cusp argument are right, and main is merged so that the Lean compiles.

- **Step 1.** Right. The slopes 1/0 and 2/5 have the determinant 5, and 5/2 is the figure-eight knot. A closed curve of the slope r meets the four sides once each and the edges of the slope s twice each, so it is four segments, and the reflection turns each around at its midpoint. The same for the edges of the slope r. After the two folds each point of a common edge lies on an arc of two intervals: the first fold joins the two edges of the slope 0/1, the second those of the slope 1/2.
- **The table.** I derived it before I saw the new text, from the triangulated boundary of a tetrahedron with two folds and two flips. A program finds 8 isomorphisms between my gluing and the table. I then checked the four rows against the new text, corner by corner.
- **Step 2.** Right. In `figSide` two sides of one triangle differ by ±2 and glued sides by 3, for all 24 sides.
- **Step 3.** Right.
- **The two sentences that changed meaning.** `rem-hbar-square-cone-jackson` leaves one identification open, that the connector's bundle is the complement; `rem:vol41-from-connector` says the same. `volume-conjecture-figure-eight-borromean`: the volume for 4_1 is proved here, and for the Borromean rings the linked proposition cites the identification. Both are right.

**Independent program.** The table gives one cusp and two edges, each with six edges of tetrahedra and with consistent directions. All gluings reverse the orientation. H₁ = ℤ, so the space is not the sister manifold, which has H₁ = ℤ ⊕ ℤ/5. In Riley's coordinates the four gluing matrices, up to sign, are bA, Ab, AbA and A, where a and b are Riley's matrices and capitals are inverses; they generate a and b. The bracket polynomial of the planar-diagram code is that of 4_1.

**Lean.** At f961de4f61 `Tetrahedra.lean` did not compile, because the exact volume of `vol_range_of_isIdealTet` was only on main. I compiled a merge with main. Its sources of all files behind `figureEight_complement` are the same as at 6ff7f5caf5: no errors, no `sorry`, only the three standard axioms, also for `Word.figureEight_opp`.

Merged in #20850 on 2026-12-27 (18:49 UTC).
