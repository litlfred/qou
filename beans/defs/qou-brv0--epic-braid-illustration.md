---
# qou-brv0
$schema: bean/1.0.0
title: 'Braid illustration: every relation, strand operator and particle as ribbons beside its diagram'
status: in-progress
type: epic
priority: normal
created_at: 2027-01-01T12:28:27Z
updated_at: 2027-01-01T12:28:27Z
parent: qou-lpep
---

Owner, 2027-01-01: "close all defintions/gaps as needed. make this part of epic on braid illustration in exposition milestone." and "want to connect this to the spinor/su2 visualiztion per youtube workitems, at least in consistent visual style and perhaps a simple knot (braid closure)" (issue #21933, credit Jason Hise).

Style rules the owner set:
- Ribbons, between a literal braid and a tube. Tubes come later.
- Each relation twice: commutative diagram beside ribbons.
- Both read bottom to top. Left path of the diagram = left side of the equation.
- Tail of an arrow shows the crossing: one dot per strand, an oriented edge from where the upper strand starts to where it ends, rows stacked for composites.
- Cards on one scale: width = strands, height = crossings of the word as written.
- Ribbon ink names the strand type, or its state where the page says so. Coframe is read as backscatter, a consistent framing of past events.

Mockups built: 27 relation panels, 24 strand and particle panels (L, V, W operators, colour, gluon, W boson, n to p e nu with all 7 strands, cards, belt trick, half/full/double turn). Nothing in the paper changed yet.

Exact checks (sympy): crossing then P2 takes d x singlet to q.(u dd) + d x W3 part, not zero; crossing then (P1,P2) takes dd x singlet to (singlet) x dd, not zero. Longest Hecke normal form: e 3, mu 2, tau 2, pi 1, p/n 2, W/Z/H 1, so the written word is the better height. Delta = s0 s1 s0 has Delta^2 = -1 and Delta^4 = 1 in SL2(Z).

## 2027-01-01: particles on Bring's surface, by the strip rule

Owner: "in strands-particples can also show the knot closure planar and pon brings smooth cubic (translucent)"; "shhouldnt leptons go around holes on brings? are you using the actual triangula tetrahedra folding ribbon twist or just guessing?"; "beta decay messed up".

The first drawing placed each closed braid on a patch chosen by eye. Replaced by the strip rule of `MathlibExt/BraidWalkOnTriangulation.lean` (PR #21338, open): each pentagon coned into 5 triangles, sigma_0 leaves left, sigma_1^-1 leaves right. Computed (notes/qou-brv0-bring-strip-walk.js, -homology.js; exact permutations, H1 by rank mod 1000003; b1 = 8 as it must be):

| word | start at centre edge | start at pentagon side |
|---|---|---|
| electron | 2 rounds, shrinks | 2 rounds, shrinks |
| muon | 5 rounds, shrinks | 12 rounds, non-zero in H1, length 6.3677 |
| tau | 2 rounds, shrinks | 10 rounds, shrinks |
| proton, neutron | 2 rounds, non-zero in H1, length 4.7957 | same |
| pion (2-strand word read on 3 strands, an extension) | shrinks | shrinks |

Proved in Lean (in #21338): muon 5, tau 2, proton 2 on Bring and open in the plane. The rest is computed. Particle names are readings of the words. Open for the owner: whether leptons should go round holes by another rule (tetrahedron folding / punctured-torus layering), which would be a different placement.

Also decided today: no coframe definition; frame coaction out, "backscatter" for the convolution action back (PR #22480). Beta-decay picture: quark ribbon now parts along its seam.

## 2027-01-01: the tetrahedron folding for leptons (owner "y" to testing it)

The paper's tetrahedra belong to the connector x e^-1 (`lepton-connector-monodromy`), one per letter: electron 0, muon RL (2), tau R^3L (4).

1. Connector letters run over the coned Bring triangles (exact; notes/qou-brv0-lepton-connector-walk.js; the identity connector = conjugate of s0^(n-3) s1^-1 checked on all 360 directed edges):
   - muon: 6 rounds from every start, 12 triangles, length 4.7957, non-zero in H1. It is the proton's strip, since (s0 s1^-1)^6 = ((s0 s1^-1)^3)^2. The start-dependence of the full muon word is gone.
   - tau: 15 rounds from every start, shrinks. So do the next three words s0^5, s0^7, s0^9 times s1^-1.
   - electron: no strip.
2. The handle. The layering needs a once-punctured torus. Bring's shortest loop does not cross itself, and 36 of its 120 images under S5 cross it exactly once (floating-point count, same under two different sideways nudges; notes/qou-brv0-systole-handle.js). Two simple loops crossing once have a one-holed torus as neighbourhood, so a systole torus is EMBEDDED in Bring. This was left open in computations/probes/bring_surface_braids/RESULTS.md ("Not shown: that T_AB embeds"). Not proved in Lean.
   There e swaps the two loops; the muon and tau connectors have traces 3 and 5, hyperbolic, so they fix no loop of the handle.

Not decided: that the lepton tetrahedra sit on this handle. The corpus builds the layering on an abstract torus and finds the handle separately; joining them is a choice. No claim about masses.

## 2027-01-01: consistency check, and the handle remark approved

Findings, owner answers and the edit list: `beans/notes/qou-brv0-bring-consistency-2027-01-01.md`. Handle remark: draft PR #22482, approved "A Approve (Recommended)", lands after the Lean proof of the embedded handle (session_01EucfRpATPmS5f9QqjhyG6t). Lines in the Bring pictures are now smoothed in the hyperbolic plane; the kinks were a drawing fault.

---

## 2027-01-01: pairing, Dirac operator and Stokes in ribbons

Owner: "can we show illustration of frobenius pairing as braid? and how things like dual work with it / also want to see twisted dirac operator as a braid operator / also can we see stokes thereom as braid diagrtam". A page of 14 cards was sent, same style as the braid relations. Sources on main: def:frobenius-pairing, def:snake-identity, exchange rule (1) of def:quantum-universe, prop:braiding-dirac-twist-defect, def:categorical-dirac-operator, prop:module-connection-twist, prop:time-difference-by-parts, discrete Stokes as "a matrix moves across the pairing as its transpose". Not on main as a statement: non-abelian Stokes in the braid group, s1 s2 s2 s1 = (s1 s1)(s1^-1 s2 s2 s1), and its reading as D^2 for X against Y tensor Z. Candidate for a small proposition.
<<<<<<< HEAD

**2027-01-01.** Diagram arrows now leave vertically from level dots; cap arrows end in an arch, cup arrows in an open cup. The pairing/Dirac/Stokes page has the full twisted Dirac operator q^-1 N + (1-q^-1)(P + iota(a)), and two cards for its source: the connection as first-order part of the frame coaction, and the one-sided Leibniz rule with its crossing.
=======
>>>>>>> 719e0927ce3 (beans: qou-frv1 drain verdicts (2szo done, qsns scrapped, fl4t done, mo1n answered, thmb settled, d8as re-scoped))
