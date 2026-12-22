---
# qou-fu3g
$schema: bean/1.0.0
title: Formalise mi-sw-abelianisation beyond the discrete Cartan step
status: in-progress
type: task
priority: low
tags:
    - lean
    - brings-surface
created_at: 2026-12-11T21:23:02Z
updated_at: 2026-12-14T23:39:27Z
parent: qou-rtxm
---

Owner ruling 2026-12-11 (Formalise now). QOU/BringsSurface/MISWAbelianisationCartan.lean proves Step 2 discretely: ordered products of Cartan factors are order-free and equal D(prod z); EF != FE; Killing K(cH,cH)=8c^2. Remaining: the limit from ordered products to the Yekutieli multiplicative integral (archimedean; exp), the residue theorem for the period over gamma, and the jet prolongation step. The Cartan hypothesis itself is an assumption of the block. Block: brings-surface/mi-sw-abelianisation.

2026-12-22: claimed by thread "Complete the lifting and climax-volume results".

2026-12-22 (thread "Complete the lifting and climax-volume results"): two of the three remaining steps are proved, axioms propext, Classical.choice, Quot.sound only. Files in /mnt/project-files/milestone-drain-2026-12-22/round5/R5-F2-followon-lean/, waiting for an owner card.

- Limit: `QOU.Transcendental.BringsSurface.tendsto_orderedProd_cartan`: the ordered products of a(t) H converge to exp((integral of a) H), a continuous on [0,1], H in a complex Banach algebra.
- Residues: `circleIntegral_principal_parts`, and the two combined, `tendsto_orderedProd_circle`: around a circle the limit is exp((2 pi i times the sum of enclosed residues) H). Circles only, not a general cycle.
- Open: the jet prolongation step, the Killing-norm identity, and the reduction of the surface-ordered integral to the path-ordered one. The Cartan hypothesis stays an assumption. mi-sw-abelianisation stays a conjecture.
- MISWAbelianisationCartan.lean, named above, was not found in this thread's checkout or in the fetched history of main.

2026-12-22 (thread "Complete the lifting and climax-volume results"): the Cartan limit files are now on branch `claude/project-thread-r08moh`.
