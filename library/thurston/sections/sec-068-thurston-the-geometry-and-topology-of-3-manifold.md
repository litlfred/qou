---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-068-thurston-the-geometry-and-topology-of-3-manifold
section_title: "Thurston — The Geometry and Topology of 3-Manifolds (page 77)"
section_number: null
pages: 77-77
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
4. HYPERBOLIC DEHN SURGERY
where d( , ) denotes the hyperbolic distance in H2. In this case, take the geodesic
in H2 from D(g1(y)) to D(g2(y)) and look at its horizontal lift at g2(y). Suppose
its other endpoint e where g1(y). Then the length of the lifted path would be equal
to the length of the geodesic in H2, which is less than I. Since g1g−1
2
takes g2(y) to
g1(y), the path represents a nontrivial element of π1M and we have a contradiction.
Now if we choose a trivialization of H2 × R, we can decide whether or not g1(x) is
greater than e. If it is greater than e we say that g1 is greater than g2, and write
4.30
g1 > g2, otherwise we write g1 < g2. To see that this local ordering does not depend
on our choice of y, we need to note that
U(g1, g2) = {x | d
H(g1(x)), H(g2(x))

< I}
is a connected (in fact convex) set. This follows from the following lemma, the proof
of which we defer.
Lemma 4.9.1. fg1,g2(x) = d(g1x, g2x) is a a convex function on H2.
One useful property of the ordering is that it is invariant under left and right
multiplication. In other words g1 < g2 if and only if, for all g3, we have g3g1 < g3g2
and g1g3 < g2g3. To see that the property of comparability is equivalent for these
three pairs, note that since H(π1H3) acts as isometries on H2,
d(Dg1y, Dg2y) < I
implies that
d(Dg3g1y, Dg3g2y) < I.
Also, if d(Dg1y, Dg2y) then d(Dg3g1(g−1
3 y), Dg3g2(g−1
3 y)) < I, so that g1g3 and g2g3
are comparable. The invariance of the ordering easily follows (using the fact that
π1M preserves orientation of the R factors).
For a ﬁxed x ∈H2 we let Gǫ(X) ⊂π1M be those elements whose holonomy
acts on x in a way C1 −ǫ-close to the identity.
In other words, for g ∈Gǫ(x),
d(x, Hg(x)) < ǫ and the derivative of Hg(x) parallel translated back to x, is ǫ-close
to the identity.
Proposition 4.9.2. There is an ǫ0 so that for all ǫ < ǫ0 [Gǫ, Gǫ] ⊂Gǫ.
Proof. For any Lie group the map [∗, ∗] : G × G →G has derivative zero at
(id, id). Since for any g ∈G, (g, id) 7→id and (id, g) 7→1. The tangent spaces of
G × id and id ×G span the tangent space to G × G at (id, id). Apply this to the
group of isometries of H2.
□
From now on we choose ǫ < I/8 so that any two words of length four or less in Gǫ
are comparable. We claim that there is some β ∈Gǫ which is the “smallest” element
in Gǫ which is > id. In other words, if id < α ∈Gǫ, a̸ = β, then α > β. This can be
seen as follows. Take an ǫ-ball B of x ∈H2 and look at its inverse image ˜B under D.
Choose a point y in ˜B and consider y and α(y), where α ∈Gǫ. We can truncate ˜B
66
Thurston — The Geometry and Topology of 3-Manifolds
