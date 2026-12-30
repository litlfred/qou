---
# qou-uw6b
$schema: bean/1.0.0
title: "Khesin short-paths theorem on manifolds with boundary (ShortPathsTheoremCompact)"
status: in-progress
type: task
priority: normal
tags:
    - cited-result
    - stabilization
created_at: 2026-12-27T18:41:59Z
updated_at: 2026-12-30T12:58:12Z
parent: qou-5vkl
---

This bean splits off from qou-uw6v, whose closed case is proved: `short_paths_closed : OnClosed (ShortPathsTheorem ∧ LimitsAgree)` in `KhesinClosed/ShortPaths/ShortPathsClosed.lean` on PR 20814.

`ShortPathsTheoremCompact` (KhesinCorrected.lean) drops the hypothesis that every point is an interior point, so it also covers compact simply connected manifolds with boundary.

What is needed: half-space versions of the chart, leg and flow lemmas. The current proof uses `h.interior` for each of these:
- `exists_good_legs`
- `fam_leg`
- `isFiniteMeasure_volume`
- `flow_pres`
- `continuous_flow_manifold`

Done when: `ShortPathsTheoremCompact` is proved sorry-free, or a precise gap is recorded.

Ordering: the coordinator relayed on 2026-12-27 that this thread drains the other slice beans first, then returns here.

## 2026-12-27 scoping (thread "Drain stability beans, slice 5 of 5")
I measured where the closed proof uses the hypothesis that every point is interior: 139 files under `KhesinClosed/` state `interior (range I)`. They cluster in ShortPaths, RandomPolygon, LinkSums, EndLoops, RandomLegs, LineIntegral, Gauge, Traces, SplitPaths and UnitLimit.

The slice beans this thread could still act on are drained:
- tkin, vrtx, vsch, w2sm and whld are claimed by "Prove cited information and knot results in Lean".
- vstf's remainder is in cat-harness-tools, which this thread cannot push to.
- v6so and qsb4 wait on owner choices.
- zqp4's stages are claimed elsewhere.
- z7oh has one producer left with no cheap speedup.
- y48h is a standing triage bean.

This thread now starts here, from the ingredients that `short_limit` calls directly.

## 2026-12-27 measured cone (thread "Drain stability beans, slice 5 of 5")
`ShortPathsClosed` imports 979 modules. 930 of them are KhesinClosed files, and 138 of those state `interior (range I)`. The list covers every layer: charts, cones, legs, gauge, Link and Link.unique, the random polygon and leg arguments, traces, and the finite measure.

The route I propose is not yet checked in Lean:
1. ∂M is ν-null.
2. ∂M is invariant under the flow, because a flow defined for all times forces ξ to be tangent to ∂M.
3. So almost every pair of orbits stays in the interior, and that suffices for the L¹ statement.

The obstacle: the interior is an open manifold without boundary, but it is NOT compact. The closed proof uses compactness for uniform bounds: the gauge length, the kernel cover, the finite measure, and the bounded paths. Two ways forward:
- (a) Redo those bounds for a compact manifold with boundary, using half-space charts.
- (b) Exhaust the interior by compact sets and control what is lost near ∂M.

Either is a long arc, comparable in size to the closed proof.

## 2026-12-27 literature check
Khesin's survey (`library/helicity03mmj`, sec 2) allows a boundary, with ξ tangent to it. For the proof it cites Arnold [1] for the short-path systems and Vogel [25] for the L¹ approach with geodesics. Neither source is in `library/`, so the boundary argument in the sources has not been read. Ingesting Vogel is the cheap first step for either route. A web search through the arXiv network policy may be needed for that.

## 2026-12-27 18:44Z owner: "try both"
The owner said to try both routes. This thread does the compact-pieces route first, then the half-space charts.

## 2026-12-27 progress: three boundary lemmas proved, and the compact-pieces route reduces to half-space charts

Proved, lean-direct exit 0, sorry-free, on branch claude/project-thread-ggi35j (PR 20814), in `KhesinClosed/Boundary/`:
- `isInteriorPoint_of_chart` (InteriorChart.lean): interior points do not depend on the chart (inverse function theorem on the coordinate change).
- `measure_boundary_eq_zero` (NullBoundary.lean): the boundary of a compact manifold is null for the volume measure (a convex frontier is Lebesgue-null).
- `isFiniteMeasure_volume'` (FiniteVolume.lean): finite volume without the interior hypothesis.

Finding (measured on the closed proof, not a refutation):
- The closed proof rests on `SmoothChart`: an `OpenPartialHomeomorph M R3` with `target = univ`. Such a chart cannot contain a boundary point. 342 of the 940 KhesinClosed files use these charts.
- The uniform chart radius `exists_inChart_ball` (a Lebesgue number for the chart cover) is what makes every error bound uniform. Near the boundary no chart radius exists.
- Compact pieces do not avoid this. The interior and the boundary are flow-invariant, but an orbit in the interior can come arbitrarily close to the boundary. So no compact piece of the interior is invariant, and the error bounds lose uniformity there. Controlling that loss needs charts at boundary points, which is the half-space route.
- Scope (a): this says the existing closed lemmas cannot be reused unchanged. It does not exclude the theorem.

## 2026-12-27 18:54Z owner: "orbits away" first, then half-space charts. What the first route reduces (measured)

- Read literally, the uniform version is vacuous. If every orbit stays in a compact K inside the interior, then x = g 0 x lies in K, so the boundary is empty. The non-vacuous version is per orbit: W_ε = {x : the orbit of x stays at distance ≥ ε from ∂M}. It is flow-invariant, and its orbits live in the compact set K_ε = {dist(·, ∂M) ≥ ε} inside the interior. The theorem is then about ν restricted to W_ε. The union over ε leaves out exactly the orbits that accumulate on ∂M.
- Uses of the global interior hypothesis `hI`: 133 KhesinClosed files. Of these, 105 also use `CompactSpace M`; 156 files use `CompactSpace M` in all. Running the closed proof on the open interior with ν|W_ε means replacing compactness by "the measure lives on the compact set K_ε" in those files. That is smaller than the half-space rewrite (342 files), but still large.
- Shared prerequisite for both routes: the flow group law g(s+t) = g s ∘ g t. The present `flow_add_manifold` takes `IsFieldOn`, which includes `hI`. A boundary version needs ODE uniqueness inside a half-space chart.
- Also needed for the interior route: the interior of a simply connected manifold with boundary is simply connected (a collar argument; not in Mathlib).
- Next step: the flow group law with boundary.

## 2026-12-27 ~23Z: boundary building blocks so far, and where the interior hypothesis enters the closed proof

Proved (lean-direct exit 0, sorry-free, PR 20814, `KhesinClosed/Boundary/`): InteriorChart, NullBoundary, FiniteVolume, CurveUnique (`curve_eq_of_smooth`, `flow_add_of_smooth`), OrbitsAway (`orbitsIn`, `orbitsIn_invariant`), InteriorOpen (`isOpen_interiorPoints`), ChartBallOn (`exists_inChart_ball_on`).

The global hypothesis `hI` is consumed directly by these leaf lemmas. Each one needs an "on K" version for the orbits-away route:
- Chart radius and net lemmas: `exists_chart_radius`, `exists_chart_ball`, `exists_net_chart`, `exists_inChart_ball` (done as `_on`).
- Linking-number theory: `exists_link_disc`, `exists_wind`, `link_small_symm`, `link_err`, `exists_cells`, `cell_dom`. Discs that span loops must stay in the interior, which needs the interior to be simply connected (a collar argument, not in Mathlib).
- Legs: `Legs.exists_moves` (moves between any two points of an open set W).
- Crossings: `ae_mcross_bent`, `exists_smoothChart` at disc points (FiniteCrossings), `target_mem_nhds (hI x₀)` in the Gauge files.
- Downstream, `split_one`, `split_oneP`, `scatter_cone_orbit` and `mean_dbl` only pass `hI` along.

Plan, in order: the "on K" versions of the chart-radius and net lemmas; then Legs restricted to the interior; then the linking-number theory, which is the hard part (it needs the interior simply connected).

## 2026-12-27 ~23:30Z: design simplification for the orbits-away route

- `interiorOpens I M` (InteriorSubmanifold.lean) is the interior as an open submanifold. Every point of it is interior in its own chart, so the closed proof's `hI` holds there for free. Running the machinery on that type removes the need for any of the "on K" variants of the 133 `hI` files. The `_on` lemmas already proved (ChartBallOn, ChartRadiusOn) stay useful for the compactness replacement.
- What remains for the route:
  (1) replace `CompactSpace` by "ν is finite and lives on a compact set" in the 156 files that use it;
  (2) the interior of a simply connected manifold with boundary is simply connected (collar);
  (3) linking numbers computed in the interior agree with those in M (push spanning discs off the boundary).
- Also proved: `exists_chart_radius_on`, `exists_chart_ball_on`, `exists_net_chart_on` (ChartRadiusOn.lean).

## 2026-12-27 23:10Z: split
Items 2 (the interior is simply connected) and 3 (linking numbers in the interior agree with those in M) were handed to thread "Drain stability beans, slice 4 of 5", working on branch claude/project-thread-ggi35j in separate files under Boundary/. Slice 5 keeps item 1 (compactness replaced by a compactly supported measure).

## 2026-12-27 23:35Z: items 2 and 3 landed (slice-4 drafts, committed by slice 5)
- InwardDeformation.lean: the interior is simply connected, given an inward deformation. The deformation's existence (collar, Brown 1962, ref brown1962-collar) is a hypothesis D, still open in Lean.
- InteriorLink.lean: link_val, a linking number in an open U carries over to M. The converse (a spanning disc avoiding the boundary) is OPEN.
- Next: item 1 (compactness replaced by a compactly supported measure), and assembly.

## 2026-12-27 23:40Z: item 1 measured
Of the 155 KhesinClosed files (outside Boundary/) that mention CompactSpace, only 23 USE compactness directly (isCompact_univ x15, Metric.isCompact_of_isClosed_isBounded x6, isClosedMap_snd_of_compactSpace, HasCompactSupport.of_compactSpace, isCompact_iff_compactSpace). The other 132 only pass the instance on. So the replacement is 23 local proofs (compact set K in place of univ) plus threading a hypothesis; the _on lemmas already proved (ChartBallOn, ChartRadiusOn) cover ExistsChartRadius, ExistsNetChart and ExistsInChartBall. The 23 files:
- Legs.lean
- Families.lean
- GeodesicUniform.lean
- LinkLe.lean
- TwoFamilies.lean
- SmoothApproximation.lean
- MeanHelicity.lean
- BrokenChords/IsClosedMeet.lean
- Gauge/IsGaugeChart.lean
- Gauge/IsGaugeField.lean
- Gauge/IsGaugeOnBall.lean
- EdgePieces/ExistsChartRadius.lean
- GeodesicUniform/ExistsGaugeLeLen.lean
- CircleMap/EventuallyFar.lean
- Cones/IsCompactNrmLe.lean
- LinkLe/ExistsNetChart.lean
- Punctures/ExistsFill.lean
- KernelSpread/ExistsDensityLe.lean
- ManifoldLiouville/ExistsUniformBox.lean
- MeanHelicity/ExistsInChartBall.lean
- ShortPaths/KernelCover.lean
- WindingBound/IntegrableOnInBall.lean
- DiscExists/ExistsDiscMap.lean
Slice 4 is on the converse of link_val (a disc pushed off the boundary).

## 2026-12-27 23:45Z: converse landed modulo a push-off
InteriorLinkRestrict.lean (link_restrict) and InteriorLinkPushOff.lean (link_iff_of_pushOff, hypothesis: a C1 injective push-off into the interior fixing one loop, identity near the other). Items 2 and 3 now rest on ONE open geometric fact: a collar push into the interior (Brown 1962 plus a cut-off near the loops). OPEN.

## 2026-12-27 23:50Z: item 3 closed for half-space models
HalfSpacePush, HalfSpacePushBump, PushOnCompose, ChartPush, ChartCover (slice-4 drafts). link_interiorOpens_iff_of_halfSpace: linking in the interior iff in M, hypothesis only range I = {x2 >= 0}. Still open: item 2's InwardDeformation hypothesis D (a homotopy, not just a push on compacts); item 1 (compactness, 23 files); assembly.

## 2026-12-27 23:55Z: item 2 closed for half-space models
InteriorSimplyConnected.lean: simplyConnectedSpace_interiorOpens_of_halfSpace, no deformation hypothesis. Items 2 and 3 done (half-space models). Remaining: item 1 (compactness, 23 files) and assembly; general models with corners.

## 2026-12-28 ~00:05Z: item 1 progress and the real blocker
- Done: KernelCoverOn (exists_kernel_cover_on), UniformBoxOn (exists_uniform_box_on). IsClosedMeet and ExistsDensityLe need no change (compactness only in R3).
- Split: slice 4 has Gauge x3, GeodesicUniform x2, CircleMap/EventuallyFar, Cones/IsCompactNrmLe, Punctures/ExistsFill, DiscExists/ExistsDiscMap, WindingBound/IntegrableOnInBall.
- BLOCKER (design, not math): Legs, Families, TwoFamilies, LinkLe, SmoothApproximation and MeanHelicity feed the Fam structure, whose fields quantify over EVERY point (rho x 0 = x, rho x 1 in W, ...). An on-K lemma cannot produce a Fam. The fix is to make Fam (and exists_legs / exists_moves) quantify over a set S, then instantiate S = orbitsIn g K with nu restricted to S. That touches the Fam chain; it is a refactor, not new mathematics. Next step: measure how many files consume Fam fields.
- Measured: 21 KhesinClosed files mention Fam.

## 2026-12-28 00:25Z: Fam analysis
- GaugeOn and GeodesicUniformOn landed (slice 4). Seven of that half's files needed nothing.
- Fam (Families/AeAffine.lean) is fine for constant paths: they are smooth, spread with C = 1, have speed 0, are equicontinuous, and miss a curve a.e. So Fam itself need not change.
- The global requirement is in exists_legs: rho x 1 in W for EVERY x. Without compactness, points far from K cannot be routed into W with uniform speed. Plan: exists_legs_on, with legs from x in an open neighbourhood N of K and constant paths elsewhere, and with the Fam property taken for nu.restrict S, S = orbitsIn g K subset N. Then check each downstream consumer of 'rho x 1 in W' (21 files mention Fam) to see whether it needs all x or only nu-a.e. x in S.

## 2026-12-29 09:55Z: the Fam blocker, precisely
- Fam (Families/AeAffine.lean) uses ONE measure nu in two roles: the 'for nu-a.e. x' quantifier (misses) and the push-forward bound in spread (nu{x | a x t in A} <= C nu A).
- For orbits away, the domain measure is nu_S = nu.restrict S (S = orbitsIn g K), but legs leave S. So spread can only be bounded against the full nu: nu_S{..} <= nu{..} <= C nu A, never by C nu_S A.
- Plan (non-breaking): add Fam2 I nu0 nu m a (nu0 is the domain, nu bounds spread), with abbrev Fam = Fam2 nu nu, so existing files keep compiling. Then generalise the 28 Fam use sites (16 spread consumers) one at a time, and add exists_legs_on (cover of K by balls inside a compact neighbourhood; constant paths off the cover: constant paths have speed 0 and spread C = 1, and they miss curves a.e. by measure_image_eq_zero).
- Cost: rebuild of the Fam cone; mechanical, no new mathematics.

## 2026-12-29 10:20Z: Fam2 and exists_legs_on landed
- Fam2 (AeAffine.lean), with Fam := Fam2 nu nu. The ShortPathsClosed cone (986 modules) rebuilds, 0 errors.
- exists_legs_on (Boundary/LegsOn.lean) gives Fam2 I (nu.restrict N) nu, no CompactSpace.
- Next: generalise the Fam combinators (FamComp, FamJn, FamRev, FamOff, FamScatter, ...) from Fam to Fam2, then the consumers up to short_limit.

## 2026-12-29 10:45Z: combinators generalised
Fam2.comp/jn/rev landed (Fam.* kept as one-measure corollaries; cone rebuilds clean). Note: Scatter I nu0 nu a already has two measures, so Fam.scatter generalises directly. Remaining Fam consumers: Fam.off (Off nu m), mean_kap / mean_dbl (integrate over nu, IsFiniteMeasure, global hI; apply on interiorOpens with nu0 = nu.restrict S), fam_cone_leg, CellMean, CellDom, ClassDom, BrkEq, EdgeFam, LinkGrid, Cones, EndLoops, FixedLoop, Families, TwoFamilies. Pattern: change the statement to Fam2 I nu0 nu, keep a Fam.* wrapper theorem (an alias breaks field notation), then rebuild the cone (~8 min).

## 2026-12-29 20:00Z: two-measure consumers, kernel means need no compactness
Pushed (PR 20814): Off2 + Fam2.off, Fam2.scatter, lintegral_kap_comp_le2, lintegral_comp_off_le2, mean_kap2, mean_dbl_of2, mean_dbl2. The old names are one-measure wrappers. The full ShortPathsClosed cone rebuilds with 0 errors after each step. Finding: exists_kap_le, mean_kap and mean_dbl never used CompactSpace M (an unused section instance, now dropped), so the kernel-mean chain runs on interiorOpens as is. 153 cone files carry [CompactSpace M]; files that actually use compactness are about 17 (Legs, Families, GeodesicUniform, LinkLe, SmoothApproximation, TwoFamilies, IsGaugeField, ExistsChartRadius, ExistsGaugeLeLen, ExistsNetChart, ExistsFill, ExistsUniformBox, ExistsInChartBall, KernelCover), and most already have Boundary/*On compact-set variants. Next: route Families/TwoFamilies/Legs through the On variants with nu0 = nu.restrict S.

## 2026-12-30 repin on Lean v4.35 (PR 20814, head a50c7340c2)
Merged main; ported all 58 changed KhesinClosed modules to v4.35 (0 errors, sorry-free). MathlibContrib's ShortPathsTheorem/LimitsAgree lack the 1/r² bound, so ShortPathsClosed now states ShortPathsTheoremBound/LimitsAgreeBound locally and proves them. Upstreaming them to litlfred/mathlib4 needs the owner (out of session scope). Posted `ready:` to the merge steward. Next: orbits away via the On variants with ν₀ = ν.restrict S.
