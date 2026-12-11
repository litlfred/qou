---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-050-73-medial-strands-and-minimality
section_title: "Medial strands and minimality"
section_number: 7.3
pages: 62-63
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
Recall that two networks on T2 are topologically equivalent if one can be
obtained from the other (disregarding conductances) by electric al transfor-
mations. We say that they are electrically equivalent if their characteristic
polynomials are the same (compare this deﬁnition with the one for net works
with boundary in section 4.4.2).
Theorem 7.1. Two networks on a torus are topologically equivalent if and
only if their Newton polygons are equal.
Proof. It is not hard to show that electrical transformations do not chan ge
N. The simplest reason is because there is a bijection on the CRSFs of t he
“before” and “after” networks, and the set of CRSFs determine s N.
So it suﬃces to show that N determines a minimal network up to electrical
equivalence. Suppose N has 2n integer boundary points v0,...,v 2n−1 in cclw
order. Let ei be the edge joining vi to vi+1; it is antiparallel with en+i
because P is centrally symmetric. The proof now follows from the following
lemma.
Lemma 7.2. The strands of a minimal network are in bijection with, and
have homology classes equal to, the n edge pairs {ei,ei+n}.
Proof. Since the network is minimal we can isotope the strands on the torus
so that they are geodesics for a Euclidean structure. Then we orie nt the
strands so that their y coordinate is increasing, or if they have no y compo-
nent, the x component is increasing.
Let S1,...,S k be the strands, and let ei = (xi,yi) ∈ Z2 be the homology
class of Si. The length 2 ki of Si (that is, the number of edges of the corre-
sponding zig-zag path of G) is then determined by 2 ki =∑
j |ei ∧ej| since
exactly two strands cross at each edge of G.
Every strand gives a constraint on the homology class of a CRSF: fo r any
CRSF with homology class ω we must have
|ω ∧ei| ≤ ki, (20)
since |ω ∧ei| is the intersection number of the CRSF with the strand Si.
Suppse the Si are indexed in order of decreasing slope xi/yi. Let NS be
the convex polygon with side vectors e1,...,e k, −e1,..., −ek in cclw order.
It has vertices v1,v 2,...,v k, −v1, −v2,..., −vk where
vi = 1
2 (e1 + · · · +ei−1 −ei − · · · −ek).
62
We claim that NS is the subset of ω ∈ R2 which satisfy the constraints (20).
To see this, note that if vi,vi+1 are consecutive vertices of NS and ei is the
vector between them, then
2vi ∧ei = e1 ∧ei + · · · +ei−1 ∧ei −ei+1 ∧ei − · · · −ek ∧ei
=
∑
j
|ej ∧ei|
≤ 2ki
and similarly for vi+1. Thus vi,vi+1 satisfy the maximal possible constraint.
ThusN ⊂NS. To see that N =NS, is suﬃces to construct a CRSF with
homology class equal to each of the vertices vi of NS. To construct a set of
cycles with homology class v1 = 1
2(−e1−e2−· · ·−ek), for example, put weight
−1/2 on each edge of the zig-zag path of Si (in the orientation deﬁned above).
Each edge of G will then have weight 0 or ±1; since we assumed that the
strands were drawn geodesically, at each vertex there is exactly o ne incoming
and one outgoing edge. The oriented edges with weight 1 form a set o f vertex
disjoint cycles of the homology class ω.
