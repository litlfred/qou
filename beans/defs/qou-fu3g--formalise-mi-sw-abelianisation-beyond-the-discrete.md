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
updated_at: 2026-12-26T22:37:37Z
parent: qou-rtxm
targets:
    - 'conj:mi-sw-abelianisation'
---

Owner ruling 2026-12-11 (Formalise now). QOU/BringsSurface/MISWAbelianisationCartan.lean proves Step 2 discretely: ordered products of Cartan factors are order-free and equal D(prod z); EF != FE; Killing K(cH,cH)=8c^2. Remaining: the limit from ordered products to the Yekutieli multiplicative integral (archimedean; exp), the residue theorem for the period over gamma, and the jet prolongation step. The Cartan hypothesis itself is an assumption of the block. Block: brings-surface/mi-sw-abelianisation.

2026-12-22: claimed by thread "Complete the lifting and climax-volume results".

2026-12-22 (thread "Complete the lifting and climax-volume results"): two of the three remaining steps are proved, axioms propext, Classical.choice, Quot.sound only. Files in /mnt/project-files/milestone-drain-2026-12-22/round5/R5-F2-followon-lean/, waiting for an owner card.

- Limit: `QOU.Transcendental.BringsSurface.tendsto_orderedProd_cartan`: the ordered products of a(t) H converge to exp((integral of a) H), a continuous on [0,1], H in a complex Banach algebra.
- Residues: `circleIntegral_principal_parts`, and the two combined, `tendsto_orderedProd_circle`: around a circle the limit is exp((2 pi i times the sum of enclosed residues) H). Circles only, not a general cycle.
- Open: the jet prolongation step, the Killing-norm identity, and the reduction of the surface-ordered integral to the path-ordered one. The Cartan hypothesis stays an assumption. mi-sw-abelianisation stays a conjecture.
- MISWAbelianisationCartan.lean, named above, was not found in this thread's checkout or in the fetched history of main.

2026-12-22 (thread "Complete the lifting and climax-volume results"): the Cartan limit files are now on branch `claude/project-thread-r08moh`.

2026-12-22 (thread "Complete the lifting and climax-volume results"): the Killing-norm identity of `eq:mi-sw-abelianisation` cannot hold as worded, even for a circle and granted the Cartan hypothesis. On branch `claude/project-thread-r08moh`, axioms propext, Classical.choice, Quot.sound only.

- `no_period_norm_of_holonomy`: the integral around a circle is exp((2 pi i c) H), c the residue sum. c = 0 and c = 1 both give the identity matrix, but the periods 0 and 2 pi i differ in absolute value, so no function of the integral returns |period|.
- Still open: the jet prolongation step and the reduction of the surface-ordered integral to the path-ordered one.

2026-12-22 (thread "Complete the lifting and climax-volume results"): `MathlibExt/GridNonabelianStokes.lean` on branch `claude/project-thread-r08moh` proves the lattice form of non-abelian Stokes in any group, with no hypothesis: the holonomy around an m x n grid is the ordered product of the cell holonomies carried to the origin (`GridStokes.boundary_eq_surface`); flat cells give trivial boundary; in a commutative group it is the plain product (`boundary_eq_prod`). The earlier grid lemmas in YekutieliIntegration.lean cover only pure-gauge edges. So the surface-ordered to path-ordered reduction holds at the finite level for Cartan values. Open: its limit on a surface, and the jet prolongation step.

2026-12-22 (thread "Complete the lifting and climax-volume results"): `conj:mi-sw-abelianisation` is restated on branch `claude/project-thread-r08moh` (owner card, "Compare the group elements"): the integral equals exp(a_D^(n) H). No norm is left in it, so the Killing-norm item of this bean is closed.

2026-12-22 (thread "Complete the lifting and climax-volume results"): merged to main in PR #17497 (merge commit c761bac6b5). Released. Open: the surface-ordered limit and the jet prolongation step.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

The non-abelian Stokes theorem for a smooth surface is proved in Lean (issue #17720; waits for an owner card; patch `open-conjectures-lane/five-general-results.patch` in the project files).

- `SurfaceStokes.stokes_surface`: a C^1 1-form on an open set of a real normed space, values in a real Banach algebra, a C^2 surface: the boundary holonomy is the parallel transport of the row integrals of the carried curvature F = d alpha + 1/2 [alpha, alpha].
- `SurfaceStokes.stokes`: the same on the unit square, derivatives only within the closed square.
- `SurfaceStokes.tendsto_orderedProd_boundary`: the holonomy is the limit of ordered products over strips.
- `SurfaceStokes.boundary_eq_one`: zero curvature gives trivial holonomy.

This is the surface-ordered limit named above as open. Open: the jet prolongation step.



## 2026-12-26 22:00Z claimed
Claimed by 'Prove so(N) and sp(N) braid relations'.



## 2026-12-26 22:38Z so(N) thread
The jet prolongation step is proved in Lean along closed paths. On any plane curve away from its branch points, every classical jet level n ≥ 1 has trivial multiplicative integral, and the prolonged connection gives exp((∮ X dz) E₀). It waits on the owner's card; the patch is /mnt/project-files/jet-abelianisation/jet-abelianisation.patch. Still open: the Cartan hypothesis, which the conjecture assumes.
