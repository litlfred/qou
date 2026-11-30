---
doc_id: arxiv-0809.5123v1
doc_title: "ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES"
section_id: sec-006-52-triangulating-the-hypersimplex-facets
section_title: "Triangulating the hypersimplex facets"
section_number: 5.2
pages: 13-15
source_pdf: arxiv-0809.5123v1.pdf
source_sha256: 4a54220a85288493
toc_source: outline
doc_brief: "ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES — The convex hull of the roots of a classical root lattice is called a root polytope."
---
fk(Dn, total ∆2,n) of k-dimensional faces of a unimodular triangulation of the hypersimplex
facets ofPDn.
The unimodular triangulation of the hypersimplex ∆ 2,n that we will use has an interesting
history. Two such triangulations were constructed independently by Stanley [14] in 1977
and by Sturmfels [16] in 1996. However, in 2006, Lam and Postnikov [12] showed that these
triangulations are in fact the same, and gave two more independent descriptions.
Let f (n)
k count the number of k-faces of this “standard” triangulation of the ( n− 1)-
dimensional hypersimplex ∆ 2,n. These numbers were calculated by Lam and Postnikov, and
are given implicitly in [12, Remark 5.4] via the generating function
F∆(z,x ) =
∑
n≥2
zn
n−1∑
k=0
f (n)
k xk
= z2
1−z· 1 + (1 +x)z(z +x− 2)
(xz +z− 1)2(
(1 +x)z(z− 2) + 1
)(1)
= z2 + (3 + 3x +x2)z3 + (6 + 13x + 12x2 + 4x3)z4 +O(z5).
Some remarks are in order here: First, we have removed a factor ‘ x’ from the formula
in [12, Remark 5.4], because Lam and Postnikov’s normalization of the f-vector is diﬀerent
from ours. Secondly, in this subsection we do not include a count for the empty face in our
generating functions, because we want to combine triangulations into larger ones, but prefer
not to be bothered by the fact that each triangulation has aunique empty face; we will remedy
this starting from Section 5.3. And ﬁnally, note that the z2 term in the formula corresponds
to the unique 0-dimensional face of ∆(2 , 2).
These remarks out of the way, we count the number of ( k ≥ 0)-dimensional faces of
triangPDn,total ∆2,n by an inclusion-exclusion argument, making use of the following two facts:
Fork⁄= 1, each k-dimensional face of a hypersimplex is again a hypersimplex; and for n≥ 3
14 FEDERICO ARDILA, MATTHIAS BECK, SERKAN HOS ¸TEN, JULIAN PFEIFLE, AND KIM SEASHORE
each hypersimplex facet of PDn is adjacent to exactly n other hypersimplex facets. (There
is an additional oddity for n = 3, in that it remains true that each of the 8 triangles ∆(3 , 2)
inPD3 is adjacent to exactly 3 other ones, but the adjacency happens via vertices, not codi-
mension 1 faces.)
The count must start out 2 nf (n)
k , but then we have overcounted the k-faces in the inter-
sections of two hypersimplex facets. For each such intersection, we must subtract f (n−1)
k ,
so it remains to calculate the number of such adjacencies of hypersimplex facets. Without
loss of generality, we can assume one of the hypersimplex facets to lie in the hyperplane∑n
i=1xi =⟨a,x⟩ = 2, where a = (1,..., 1) is the all-1 vector. This facet F is adjacent
to n other hypersimplex facets F1,...,F n, namely the ones deﬁned by the normal vectors
obtained from a by changing exactly one 1 to −1. A normal vector that selects the ( n− 2)-
dimensional hypersimplex F∩Fj is obtained from a by setting the j-th entry to 0.
Fori with 1≤i≤n− 2, any (n−i)-dimensional hypersimplex that is the intersection of i
hypersimplex facets ofPDn lies in the hyperplane ⟨a′,x⟩ = 2, where a′ is a vector with i− 1
entries ‘0’ and the remaining n−i + 1 entries either ‘+1’ or ‘−1’. Since there are
( n
i−1
)
2n−i+1
such vectors, we obtain
fk(Dn, total ∆2,n) =
n−2∑
i=1
(−1)i−1
( n
i− 1
)
2n−i+1f (n−i+1)
k(2)
=
∑
j≥0
(−1)j
(n
j
)
2n−jf (n−j)
k .
Note that the last sum only runs up to n−k because f (l)
k = 0 for k>l .
Let’s discuss some special cases: The sum (2) is also valid for n = 3; for i≥ n because
f (l)
k = 0 for l≤ 1 and all k; and for i =n− 1 (the case of edges) because f (2)
0 = 1 is the only
nonzero value of f (2), so that f0(Dn, total ∆2,n) is the only aﬀected term; but the number of
vertices works out correctly. This comes about because f0(∆2,n) =
(n
2
)
, so that
f0(Dn, total ∆2,n) =
∑
j≥0
(−1)j
(n
j
)
2n−2
(n−j
2
)
= 2 n(n− 1),
the correct number of vertices.
We proceed to calculate the corresponding generating functions:
fDn,total ∆2,n(x) =
n−1∑
k=0
fk(Dn, total ∆2,n)xk
=
n−1∑
i=0
(−1)i
(n
i
)
2n−i
n−i∑
k=0
f (n−i)
k xk
=
n−1∑
i=0
(−1)i
(n
i
)
2n−if (n−i)(x)
= ( −1)n
n∑
i=1
(−2)i
(n
i
)
f (i)(x),
ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES 15
and
FDn,total ∆2,n(z,x ) =
∑
n≥2
fDn,total ∆2,n(x)zn
=
∑
i≥1
(−2)if (i)(x)
∑
n≥i
(−z)n
(n
i
)
=
∑
i≥1
(2z)i
(1 +z)i+1f (i)(x)
= 1
1 +z
∑
i≥1
( 2z
1 +z
)i
f (i)(x)
= 1
1 +zF∆
( 2z
1 +z,x
)
= 4z2
(z− 1)2− 4xz
( 2xz(x + 1)
(2xz +z− 1)2− 1
z− 1
)
,
where F∆(z,x ) =∑
i≥0f (i)(x)zi is the generating function of the f-vectors of triangulations
of the second hypersimplex from (1); note that f (0)(x) =f (1)(x) = 0.
