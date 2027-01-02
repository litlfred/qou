# PL ambient isotopy gives Δ-equivalence: plan and step 1

**Date:** 2026-12-27 · Bean `qou-bxeb` (GitHub #8902, owner decision 2026-11-21: build knot theory down to PL topology with no cited topological theorem) · Lean infrastructure; no paper content, no numbers.

## What is open

`AmbientIsotopic.deltaEquiv_of_moiseBing` (`QOU/Transcendental/BraidKnotOctonion/PLMoiseGap.lean`) takes two hypotheses: `MoiseBing E` (cited, Moise 1952 / Bing 1954) and `hPL`, the converse of `DeltaEquiv.plAmbientIsotopic`:

    ∀ L L', PLAmbientIsotopic L L' → DeltaEquiv L L'.

This plan is for `hPL`. It is the classical reduction in Burde–Zieschang, *Knots*, §1.A, and Rolfsen, *Knots and Links*, ch. 1.

## What the repository already has

- `PolygonalLink.deltaEquiv_of_preconnected` (`PLPerturb/DeltaEquivOfPreconnected.lean`): vertex lists of a fixed shape that vary continuously over a preconnected space, and realise a link at every point, give Δ-equivalent links.
- `AmbientIsotopy.deltaEquiv_of_inscribed` (`PLC1Bridge.lean`): the assembly from the start link to the end link through inscribed polygons, using `deltaEquiv_of_reaches_all` for subdivision at the two ends.
- `IsPL` (`BraidKnotOctonion/PLMaps.lean`): affine on finitely many polyhedra covering the space, closed under composition, products, sums, `max`, `min`.

## Steps

1. **The edge track is PL.** For an edge `[a, b]` of the link and a PL track `f`, the map `(t, s) ↦ f (t, a + s • (b - a))` is PL on the plane. **Done:** `BraidKnotOctonion/PLEdgeTrack.lean` (`IsPL.edgeTrack`, `IsPL.edgeSlice`), over any ordered field, `lean`-direct exit 0, sorry-free.
2. **Critical times.** A PL map of the plane is affine on finitely many convex polygons. Their edges lie on finitely many lines. The critical times are `0`, `1`, the `t`-coordinates of the pairwise intersections of these lines, and the vertical lines among them. Between two consecutive critical times every other line is the graph of an affine function `s = α(t)`, and these graphs do not cross. Needs a finite-arrangement lemma in Lean. This is the heaviest step.
3. **Open strips.** On an open interval between consecutive critical times, the vertex list `V t` (the images of the points `α(t)` on every edge, in order) realises `H_t(L)` exactly, because the curve is affine between them. It is simple and its components are disjoint because `H_t` is a homeomorphism. `deltaEquiv_of_preconnected` on the open interval gives Δ-equivalence across the strip.
4. **Gluing at a critical time.** At a critical time several `α` meet and vertices merge. Drop all but one vertex of each merged cluster. Near the critical time, the polygon through the shortened list is close to the limit polygon, so it is Δ-equivalent to it (`eventually_deltaEquiv_realizes`). The dropped vertices lie in small triangles disjoint from the rest of the link, so removing them is a Δ-move each. A lemma "removing a vertex whose triangle is small and disjoint from the rest is a Δ-move" is needed if it is not already on main.
5. **Assembly.** Chain the finitely many strips and critical times from `t = 0` (`H_0 = id`) to `t = 1`, and finish with `deltaEquiv_of_reaches_all` as in `deltaEquiv_of_inscribed`.

Estimate: step 2 one session, step 3 one session, step 4 one or two sessions, step 5 short.

## Why not reuse the C¹ bridge

`PLC1Bridge` proves the C¹ case through inscribed polygons with a fixed sample set. A PL track bends along lines that move with time, so no fixed sample set follows the curve, and closeness alone does not keep an inscribed polygon simple near a bend. Steps 2–4 track the moving bends exactly instead.

## Progress, 2026-12-27 19:20Z

- Step 1: `BraidKnotOctonion/PLEdgeTrack.lean` (edge track is PL).
- Step 2a: `BraidKnotOctonion/PLCrossTimes.lean` (lines keep their order between crossing times).
- Step 2b: `BraidKnotOctonion/PLBendLines.lean` (`IsPL.exists_bendLines`).
- Step 3a: `QOU/Transcendental/BraidKnotOctonion/PLSliceSegment.lean` (`IsPL.exists_bendLines_segment`:
  a continuous PL map sends each bend-free slice segment onto the straight segment between its ends).

Step 3b, next. On an open strip of times containing no crossing time of the bend lines, refine each
edge at the bend points `(r - u t)/v` that fall inside it (their number and order are constant on the
strip by 2a). The refined vertex lists `V t` are continuous in `t` (track composed with affine bend
points), and by 3a `polyOf (V t i)` traces `H_t` of component `i`, so it is simple and the components
are disjoint (`H_t` is a homeomorphism): `Realizes (V t) (H_t L)`. Then `deltaEquiv_of_preconnected`
on the strip. Points to check: coincident refined vertices (a bend point on an original vertex), and
`Polygon.IsSimple` for a polygon with collinear consecutive vertices.

## Progress, 2026-12-27 20:05Z

- Step 3b(i): `BraidKnotOctonion/PLImageStraight.lean` (`isSimple_image_of_edge`, `imageStraight`).
- Step 3b(ii): `QOU/Transcendental/BraidKnotOctonion/PLStripDeltaEquiv.lean`
  (`deltaEquiv_imageStraight_of_preconnected`).

Step 3c, next: the refined vertex lists. Fix the combinatorics on the strip (which edge each refined
vertex lies on, and its slot), and set `W t j = lineMap (v i) (v (next i)) (s_j t)` with the `s_j`
affine in `t`, in `[0, 1]` and strictly increasing within an edge. Needed lemma, generic and reusable:
*a polygon whose vertices are increasing parameter points along a simple polygon, containing all its
vertices, is simple with the same carrier* (the multi-point form of `isSimple_subdivideLast` /
`insertCollinear`). Then `g t = H_t`, and the edge condition is step 3a on each refined edge.

## Progress, 2026-12-27 21:05Z

- Step 3c: `BraidKnotOctonion/PLRefine.lean` (refinement words keep simplicity; `refineFn` continuous).
- Step 3d(i): `QOU/Transcendental/BraidKnotOctonion/PLSubsegmentImage.lean` (straight slice gives the
  edge condition on a sub-segment).
- Step 3d(ii): `BraidKnotOctonion/PLRefineStraight.lean` (`image_refine_edge`: a straight-valid word
  makes every refined edge straight).

Step 3d(iii), next: the sorted cut list. For each edge, the bend lines of its track as pairs `(m, c)`
(identical lines merge), together with the lines `s = 0` and `s = 1`; on a strip avoiding their
crossing times, the lines with `0 < m t₀ + c < 1` at one time `t₀` sorted by value stay strictly
increasing, stay inside `(0, 1)`, and include every bend point in `(0, 1)`, at every time of the
strip. That fixes the word (cut the closing edge at `lineMap a b (m t + c)` in order, then re-index)
and its validity (`openSegment` membership from strict order; straightness from 3a + 3d(i)).
