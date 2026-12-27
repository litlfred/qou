---
# qou-1lt2
$schema: bean/1.0.0
title: 'Prove 1-loop equals torsion for hyperbolic 2-bridge knots (Garoufalidis-Yoon Thm 1.1, with Ohtsuki-Takata Thm 1.1)'
status: in-progress
type: task
priority: normal
tags:
    - lean
    - cited-proof
created_at: 2026-12-23T06:45:00Z
updated_at: 2026-12-23T22:20:08Z
parent: qou-vwtg
targets:
    - 'prop:two-bridge-one-loop-torsion'
---

library/arxiv-2411.03801v2#theorem:1.1 (lean_status doc-cited-in-lean-unlinked-claim). GY prove
tau(T_D) = +-omega(D) (their Thm 4.1) for an open diagram D of a hyperbolic 2-bridge knot with twist
regions, and combine it with Ohtsuki-Takata 2015 Thm 1.1 (omega^2(D) = +-T(K)/(2 sqrt(-1)), T the
adjoint twisted Reidemeister torsion; folio/references/ohtsuki-takata-2015.json). Both are needed,
so nothing stays cited.

Route: both invariants as explicit determinants (Neumann-Zagier matrices of the collapsed octahedral
triangulation; the Hessian of the diagram potential), stated for any solution of the gluing
equations where it holds, then flattening and variable reduction (GY section 4), then OT 1.1.
Claimed by thread "Complete the surreals appendix results" (2026-12-23 06:4xZ, ALLOCATION.md).

- 2026-12-23 08:03Z owner card: "Also build 3-manifold topology" (no cited triangulation fact). Proved so far on claude/one-loop-torsion-two-bridge (local, bundle in project files): Pivot, Reduction (GY L4.6), LogDeriv (L4.8 change of variables), Hessian. Next: combinatorial ideal triangulations (T1).
- 2026-12-23: octahedral decomposition as a well-formed face pairing for every diagram, C/R/O/U edge walks (head a064247650, bundle). Open: collapse, glued space, homeomorphism with the knot complement.
- 2026-12-23: collapse proved well-formed (head 2cd2eaad54, bundle): crushing in any gluing, applied to a cut diagram; figure-eight collapsible at every segment. Next: Collapsible for 2-bridge diagrams, edge classes of the collapse, glued space.
- 2026-12-23: every 2-bridge diagram (word in two letters, >= 3 crossings) proved alternating, reduced and collapsible; its collapsed gluing is well-formed (head a924b1f78b, bundle). Next: edge classes and gluing equations, glued space.
- 2026-12-23: algebra files restated over endomorphisms (no Matrix); the corners kept by the 2-bridge collapse found and counted (TwoBridgeCorners, 3n-7 for crossings 0..n, n >= 3), head 8049054484. Next: explicit gluing table, edge classes.
- 2026-12-23: every face pairing of the 2-bridge collapse proved (TwoBridgeTable), head 283eeb6b70. Next: edge classes, gluing equations.
- 2026-12-23: edges of the collapse: two edges are glued exactly when they have the same label; 3n-7 edges, as many as tetrahedra (TwoBridgeEdgeClasses, TwoBridgeEdgeCount), for words that are not constant on crossings 1..n-1. Head 881db0e6c0, bundle. Next: gluing equations as monomials.
- 2026-12-23: gluing equations: products over edge classes crossing by crossing, closed form for C- and R-edges (TwoBridgeGluingEquations). Head 705e9b6c77, bundle. Next: closed form for the arc edges, then the variable reduction of GY 4.3.
- 2026-12-23: GY 4.3 variable reduction proved (TwoBridgeSegmentVariables) and the arc equations written as quotients of segment equations (TwoBridgeArcEquations). Head 50fedd7017, bundle. Next: segment equations = critical point equations of the Yokota potential; unimodular change for knots; Lemma 4.8.
- 2026-12-23: GY Lemma 4.8 proved for 2-bridge knots in logarithmic form (TwoBridgePotential, TwoBridgeKnot): Jacobian of the arc equations = Hessian of the Yokota potential up to sign, over any commutative ring. Head fbe2dd2c15, bundle. Next: the elimination from the full Jacobian (eqn t2), flattening, Lemma 4.9.
- 2026-12-23: closed-form flattening (TwoBridgeFlattening) and the 1-loop invariant of the collapse for 2-bridge knots: det(G diag zeta + ...) = +- prod(x_i/x_(i-1) - 1) det(Hessian) zeta^f, any commutative ring (QOU/Transcendental/BraidsAndKnots/OneLoopTorsion/OneLoopInvariant). Head 7e16a107e6 (main merged in), bundle. Next: independence of the flattening, Lemma 4.9 with the Omega_1, Omega_2 of Ohtsuki-Takata, Theorem 4.1; then the glued space.
- 2026-12-23: independence of the flattening proved for every 2-bridge knot, from closed-form Ptolemy coordinates (TwoBridgePtolemy, BraidKnotOctonion/Topology/OneLoop/FlatteningIndependence). Head ba133774f2, bundle. Next: Omega_1, Omega_2 and GY Lemma 4.9, Theorem 4.1; then the glued space.
- 2026-12-23: GY Theorem 4.1 proved for every 2-bridge knot, any commutative ring, any flattening (OhtsukiTakata.exists_det_oneLoop_eq_omega), for the strand entering at the bottom; Omega_2 as drawn in GY depends on the orientation (5_2, numerically). Head dcf130c717, bundle; 14 ratchets clean at ba133774f2. Next: glued space = knot complement; Ohtsuki-Takata Theorem 1.1 (PDF needed).
- 2026-12-23: the knot group in Dehn's presentation is the (combinatorial) fundamental group of the collapsed triangulation, and the cusp curve of the completeness equation is a meridian (TwoBridgeKnotGroup.exists_universal), every mixed 2-bridge word. Head 96f4eedc82, bundle; 14 ratchets clean at 324e123db7. Next: the glued space as a topological space, homeomorphism with the knot complement; Ohtsuki-Takata Theorem 1.1 (PDF needed).
- 2026-12-23: issue #18274, draft PR #18275 (branch claude/project-thread-dj3ne9, head 5436a036bd); owner tapped 'Open the draft'.
- 2026-12-23: the glued space as a topological space (QOU/Transcendental/SimplexGluing: Glue.Space, simplices of any dimension with vertices removed): Hausdorff, path connected, and its Mathlib FundamentalGroup is Dehn's group of the diagram, for every mixed 2-bridge word (Word.fundamentalGroup_equiv_dehnGroup). General theorem for any gluing: Glue.exists_universal_cocycle. Figure-eight collapse = RileyIdealTriangulations.figGluing up to relabelling (Word.figureEight_table). Head 96991bd9ec in draft PR #18275. Next: homeomorphism of the glued space with the knot complement (related: qou-hvnl); Ohtsuki-Takata Theorem 1.1 (PDF needed).
- 2026-12-23: route to the knot complement fixed (PLAN.md, K1..K6): each middle crossing is a ball glued on along a disc of three faces (computer check, all words of 5..8 crossings); proved so far: a tetrahedron is a pinched layer over a square (QOU/Core/TetrahedronLayer), a collar absorbs a pinched layer (SimplexGluing/Collar). Local, bundle. Next: K3, the collar of a disc of glued faces.
- 2026-12-23: route changed (K1..K6 dropped): the glued space of every mixed 2-bridge word is (sphere minus 4 points) x [0,1] with only the bottom and the top folded (Word.exists_thick, QOU/Transcendental/SimplexGluing/WordThick). Head fc0b3e1b40, pushed to draft PR #18275; 14 ratchets clean at that head. Next (PLAN.md S1..S3 in the bundle folder): one folded end = ball minus two arcs; one crossing = half twist; assembly into the knot complement. Ohtsuki-Takata Theorem 1.1 (PDF needed).
- 2026-12-23: the glued space of every mixed 2-bridge word is the unit sphere of R^4 without a link: four strands over the corners of the pillowcase, closed along curves of slope (1,-1) and of the slope computed from the word (Word.exists_complement, QOU/Transcendental/SimplexGluing/WordComplement; WordBridge, BallMap, ConeEnd, BridgeSphere, LinkCircle). One closed curve when m + n (the determinant) is odd. Head eff21b694c (main ed748bebe6 merged in), pushed to draft PR #18275; 14 ratchets clean at that head. Not stated: isotopy from this link to the planar diagram of the word. Next: Ohtsuki-Takata Theorem 1.1 (PDF needed).
- 2026-12-23: PR #18275 merged (4654ff1326). Open copy of Ohtsuki-Takata found (RIMS-1785). Torsion definition over any commutative ring and a shorter route for Theorem 1.1 in /mnt/project-files/one-loop-torsion/PLAN.md; numerical check reproduces their tau(5_2), tau(6_1). Next: Hessian determinant and torsion as derivatives of the last segment equation.
- 2026-12-23: Ohtsuki-Takata Theorem 1.1 proved in Lean over every commutative ring, and with it 1-loop invariant = +-(2/tau) prod zeta^f for every flattening (Word.exists_hasInvTorsion_omega, Word.exists_hasInvTorsion_oneLoop, BraidKnotOctonion/Topology/OneLoop/Torsion). PR #18521, head a2aa6e7110, handed to the merge steward; 14 ratchets clean. Hypotheses that stay: a letter change among the middle crossings, the strand enters at the bottom. Not proved: isotopy from the glued link to the planar diagram; that the representation is the holonomy of the glued tetrahedra. Next: those two, then the library lean_status and paper text (owner card).
- 2026-12-23: the representation is the holonomy of the glued tetrahedra, over every commutative ring (Word.exists_developingMap, BraidKnotOctonion/Topology/OneLoop/DevelopingMap): points of the projective line at the ideal vertices, cross ratio = shape parameter, and the flat cocycle carries each face to the glued one. Local commit 435de6e529 on top of a2aa6e7110 (bundle in /mnt/project-files/one-loop-torsion); 14 ratchets clean. PR after #18521 is merged. Left: isotopy from the pillowcase link to the planar diagram; library lean_status and paper text (owner card).
- 2026-12-23: PR #18521 merged (592e844b39). Holonomy step is PR #18540, head 60932f1fb9, handed to the merge steward; all gates pass. Next: isotopy from the pillowcase link to the drawn diagram (design in PLAN.md).
- 2026-12-23: the glued space is the complement of the link drawn by Word.diagram: one half twist per crossing, with the cap and cup of the diagram (Word.exists_drawn_complement, Word.half_twist_crossing, SimplexGluing/WordDrawing). Local commit 38068bfe6e on 60932f1fb9 (bundle in /mnt/project-files/one-loop-torsion); 14 ratchets clean. PR after #18540 is merged. Left: library lean_status and paper text (owner card).
- 2026-12-24: PR #18540 merged. The drawn-diagram step is in PR #18586, head 89c0bc89b1, handed to the merge steward; all gates pass.
- 2026-12-24: PR #18586 merged (1053ddeab7): every step of issue #18274 is proved. Words with constant middle letters, which Mixed excludes, are (2,n) torus diagrams (by hand, from the continued fraction). Left: paper text (owner card posted) and the library lean_status.
- 2026-12-24: the theorem for any solution of the gluing equations, without functions and derivatives in the hypotheses (Word.exists_hasInvTorsion_solution). PR #18660, head 09d438eeff. Draft of a proposition and its proof for the paper in /mnt/project-files/one-loop-torsion/paper-draft; waits for the owner's card.
- 2026-12-24: PR #18660 merged (0fa066b897). Paper proposition prop:two-bridge-one-loop-torsion with proof is draft PR #18798 (owner card 07:15Z); needs the owner's yes before merge. Then the library lean_status of Garoufalidis–Yoon Theorem 1.1.
- 2026-12-26: PR #18798 merged 2026-12-24 15:06Z (9a7a37c8c5): prop:two-bridge-one-loop-torsion with proof is in the paper. The library row for Theorem 1.1 of Garoufalidis–Yoon (arXiv:2411.03801) stays doc-cited and is NOT set to proved-here: Theorem 1.1 is about the invariant of the knot, defined from any essential ideal triangulation, and our Lean theorem is about the collapsed octahedral triangulation of the alternating diagram. The full statement also needs invariance under the 2-3 and 0-2 Pachner moves and the connectedness of the essential triangulations, neither of which is in Lean.

2026-12-26: branch `claude/project-thread-dj3ne9` has the invariance of the 1-loop invariant under the 2–3 move
(`OneLoopTorsion.exists_oneLoop_twoThree`) and the 0–2 move (`OneLoopTorsion.exists_oneLoop_zeroTwo`), over any
commutative ring, up to the sign. The owner card to open the pull request is open. Still cited for
Garoufalidis–Yoon Theorem 1.1: these moves connect all essential triangulations (Kalelkar–Schleimer–Segerman).

2026-12-26 (later): branch `claude/project-thread-dj3ne9`, head fa5dbb4926 (main merged in). The moves are now proved
for ideal triangulations given by their face pairings, over any commutative ring: 2–3 (`IsTwoThree`), 0–2
(`IsZeroTwo`), new numberings (`IsRelabel`), with every closed curve carried through a move in the forward direction.
Any chain of moves in either direction keeps the 1-loop invariant (`CuspedSolution.hasOneLoop_iff_of_eqvGen`,
`CuspedSolution.exists_oneLoop_eq`, files `BraidKnotOctonion/Topology/OneLoop/Triangulation*`, `TwoThree*`, `ZeroTwo*`).
In a chain the curves at the two ends of each move are part of the hypothesis. Example: figure-eight knot, two to four
tetrahedra. Still cited for Theorem 1.1: the moves connect all essential triangulations (Kalelkar–Schleimer–Segerman,
arXiv 2405.03539), and that an essential triangulation exists. The owner card to open the pull request is open.

2026-12-27: PR #20194 merged (8eb4d0c4d6): the 2–3 and 0–2 moves for ideal triangulations are on main. Left for Theorem 1.1 of
Garoufalidis–Yoon: the theorem of Kalelkar–Schleimer–Segerman and the existence of an essential triangulation.
