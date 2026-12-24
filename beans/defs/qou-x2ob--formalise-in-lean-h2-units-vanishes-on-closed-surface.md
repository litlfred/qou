---
# qou-x2ob
$schema: bean/1.0.0
title: 'Formalise in Lean the vanishing of H^2(M, O_M^x) on a closed surface (prop:yekutieli-lifting)'
status: completed
type: task
priority: normal
tags:
    - result-completeness
    - lean-formalisation
created_at: 2026-12-22T16:45:00Z
updated_at: 2026-12-24T13:18:09Z
parent: qou-pcit
---

Proved in prose in `prf:yekutieli-lifting` from the exponential sequence, not in Lean. The lifting criterion itself is `QOU.LiftingDescent.yekutieli_gerbe_tower_lift_iff`.

## Done when

A Lean statement over a site derives H²(M, O^×) = 0 from the exponential sequence with H²(M, O) = 0 and H³(M, Z) = 0, and those two inputs are proved or cited with a locator.

2026-12-22: claimed by thread "Complete the lifting and climax-volume results".

2026-12-22 (thread "Complete the lifting and climax-volume results"): the exact-sequence step is proved over any site: `MathlibExt.sheaf_H_subsingleton_of_shortExact` (H^n of the middle and H^(n+1) of the left sheaf zero give H^n of the quotient zero). File `SheafCohomologyVanishing.lean` in /mnt/project-files/milestone-drain-2026-12-22/round5/R5-F2-followon-lean/, waiting for the owner card. Open: exactness of the exponential sequence, H^2(M, O) = 0 and H^3(M, Z) = 0 on a closed surface, or a citation with a locator for each.

2026-12-22 (thread "Complete the lifting and climax-volume results"): proved in Lean in the Čech form the tower uses, for the band of nowhere-zero continuous functions. On branch `claude/project-thread-r08moh`, waiting for the owner card; axioms propext, Classical.choice, Quot.sound only.

- `QOU.Transcendental.LiftingDescent.CechBand.class_eq_one` (QOU/Transcendental/LiftingDescent/CechH2ContinuousBand.lean): on a cover with no four distinct members meeting, with continuous logarithms on triple intersections, the Čech H^2 with this band is trivial. No H^3(M, Z) input is needed.
- `QOU.Transcendental.LiftingDescent.star_band_unobstructed`: for the open-star cover of any finite complex of dimension at most two (so any triangulated closed surface) both hypotheses hold, the class is trivial, and every level of the gerbe tower lifts.

Open: the bands of smooth and of holomorphic functions; Radó's theorem (every closed surface can be triangulated); the comparison of this Čech group with derived-functor cohomology.

2026-12-22 (thread "Complete the lifting and climax-volume results"): merged to main in PR #17497 (merge commit c761bac6b5). Released. Open: the smooth and holomorphic bands, triangulability of closed surfaces, and the comparison with derived-functor cohomology.

## 2026-12-22 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

The smooth band is proved in Lean, waiting for an owner card (issue #17720; patch `open-conjectures-lane/branch-frame-cech.patch` in the project files).

- `CentralExtension.Cech.exists_primitive` and `class_eq_one` (lean/MathlibExt/CechGermClass.lean, CechGermBand.lean): the vanishing for any class of functions given by a condition on germs, with a partition of unity preserving it.
- `CechBand.smooth_class_eq_one` (QOU/Transcendental/LiftingDescent/CechH2SmoothBand.lean): nowhere-zero C^n functions, n <= infinity, on a sigma-compact Hausdorff smooth manifold, with the topological hypothesis on logarithms.

Open: the holomorphic band, triangulability of closed surfaces, and the comparison with derived-functor cohomology.

## 2026-12-23 (drain lane B1, https://claude.ai/code/session_01Qmmkt7ncJ28xZtYxXPmZax)

On main through PR #17790 (merged 2026-12-23 00:20 UTC, merge commit c57bf30b20, issue #17720, DR-1917): `CechBand.smooth_class_eq_one` for nowhere-zero smooth functions. The open items listed above stay open.

2026-12-24 07:30Z: thread "Clear stalled milestone items, part 2" CLAIMS the holomorphic band: a Cech 2-cocycle of nowhere-zero holomorphic functions on a Riemann surface becomes trivial after shrinking the cover, from the inhomogeneous Cauchy-Riemann equation with compact support (Cauchy-Pompeiu) and the smooth band.

2026-12-24: the holomorphic band is PROVED in Lean, PR 18823 (issue 18789), with the merge steward: `CechBand.holomorphic_pull_class_eq_one` and `holomorphic_cechClass_eq_one` (compact curve, trivial in the colimit over all covers), from `MathlibExt.Dbar.exists_dbar_eq` (Cauchy-Pompeiu). Paper text for rem:yekutieli-archimedean-band is on branch claude/holomorphic-band-text-2026-12-24, waiting for an owner card. OPEN: triangulability of closed surfaces (Rado) with stars inside charts; the comparison with derived-functor cohomology, which the text no longer needs.

2026-12-24: PROVED without any hypothesis on the cover, PR 18840 (issue 18832), on top of PR 18823: `CechBand.holomorphic_cechClass_eq_one`, every holomorphic 2-cocycle on every open cover of a compact Riemann surface is trivial in the colimit. No triangulation (Rado) and no comparison with derived functors is needed: the covering dimension of a compact surface is at most two (`MathlibExt.SurfaceCover.exists_shrinking_order_three`). The paper text is in the same PR; the separate text branch is dropped. Close this bean when both PRs are merged.

## Closed 2026-12-24T13:18:09Z (post-merge bean hygiene, qou-bstl)

Completed via merged PR #18840 (`58b4cdf8e1`, merged 2026-12-24T12:52:33Z): stacked on PR #18823 and landed all 20 files of #18823 (`CechH2HolomorphicBand.lean`, `Compact.lean`, `Dbar/Solve.lean`, etc.) plus `SurfaceCover/OrderThree.lean` and paper text `lifting-and-descent/yekutieli-archimedean-band.{md,ts,jsonld}` onto `origin/main` (PR #18823 is fully subsumed).
