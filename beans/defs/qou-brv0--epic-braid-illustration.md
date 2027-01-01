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
