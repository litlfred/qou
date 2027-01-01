---
# qou-f8bc
$schema: bean/1.0.0
title: "The Bloch class of the figure-eight's geometric tetrahedra is 2[zeta], over any ring and for the complete structure"
status: completed
type: task
priority: normal
tags:
    - bloch-group
created_at: 2027-01-01T19:08:00Z
updated_at: 2027-01-01T19:08:00Z
---

Owner, 2027-01-01: "work - theorem that the Bloch class of those tetrahedra is 2[ζ]". Follows qou-f8cp, which proves that the complement is two regular ideal tetrahedra.

Claimed by thread "Prove the figure-eight's geometric tetrahedra", branch claude/fig8-bloch-class-2027-01-01 (no PR before the owner's yes on a card).

## Done when

- Over any commutative ring: the edge equation and the cusp equation of `figGluing` hold exactly when both shapes are one root of z^2 - z + 1, and the class is 2[z] in the Bloch group (`complete_iff`, `shapeClass_figGluing`).
- Over the complex numbers: any complete structure with this gluing has two tetrahedra of shape e^(i pi/3), the class is 2[zeta], and its regulator is the volume (`figureEight_blochClass`).
- One page, `cor:figure-eight-bloch-class`, and no comment that still calls the geometric step cited.

## Related

The universal gluing ring and the extended class: thread "Build Rogers dilogarithm over any ring". The Whitehead link's four tetrahedra are still cited.

## Pull request (2027-01-01)

https://github.com/litlfred/qou/pull/22585, opened on Carl's tap. Ready for review, preflight green. It now also proves that every complete hyperbolic structure with this gluing has two regular tetrahedra (`regular_of_complete`). Close this bean when it merges.

Merged 2027-01-01 20:11Z.
