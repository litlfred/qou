---
doc_id: arxiv-0809.5123v1
doc_title: "ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES"
section_id: sec-003-4-the-lattice-cn
section_title: "The Lattice Cn"
section_number: 4
pages: 10-11
source_pdf: arxiv-0809.5123v1.pdf
source_sha256: 4a54220a85288493
toc_source: outline
doc_brief: "ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES — The convex hull of the roots of a classical root lattice is called a root polytope."
---
The root lattice Cn⊂ Rn is deﬁned by Cn :={x∈ Zn :∑
ixi is even}.
Proposition 14. The root lattice Cn is a rank n lattice generated as a monoid by the set
MCn ={±2ei : 1≤i≤n ;±ei± ej : 1≤i⁄=j≤n}.
Proof. Consider any x∈ Cn. By subtracting from it the appropriate nonnegative multiples
of 2 ei or−2ei, we obtain a vector y∈ Cn where each yi equals 0 or 1. The number of
coordinates of y equal to 1 is even, so y is a sum of vectors of the form ei +ej withi⁄=j. □
As in the earlier section, we deﬁne PCn = conv(MCn). The root polytope PCn is the cross
polytope (which we will deﬁne next) dilated by a factor of two, PCn = 2♦n.
Deﬁnition 4. The crosspolytope ♦n in Rn is given by the facet and vertex descriptions
♦n :=
{
x∈ Rn :
n∑
i=1
|xi|≤ 1
}
= conv({e1,−e1,..., en,−en}).
Remark. In the rest of this section we will compute the growth series of LMCn essentially by
considering lattice points in the integer dilates ofPCn. However, when we say “lattice points”
or “unimodular triangulation,” we mean these words with respect to the lattice LMCn. For
instance, in this sense, the only interior lattice point of PCn is the origin.
In Section 5.4 we will derive a unimodular triangulation of PCn from a triangulation of the
root polytopePDn, and use it to give a proof of Theorem 2 in theCn case. Such a triangulation
is obtained from a triangulation of the facets of PDn by forming the cone of this boundary
triangulation from the origin. One can also construct a speciﬁc pulling triangulation where
the origin is pulled ﬁrst; for the details we refer the reader to Section 5.2 in [13]. Here we give
a diﬀerent proof; we start by giving a simple description of the lattice points on the faces of
the root polytope PCn.
Proposition 15. The set of lattice points on any (k− 1)-face of PCn for k = 0,...,n is
aﬃnely isomorphic to the set of lattice points in the simplex
V (2,k ) :=
{
u∈ Zk
≥0 : u1 +u2 +··· +uk = 2
}
.
Proof. This is immediate from the fact that crosspolytopes are regular and simplicial. □
The Hilbert series of K[V (2,k )] is given in [11, Corollary 2.6] as
H(K[V (2,k )],x ) = hk(x)
(1−x)k =
∑k
i=0
(k
2i
)
xi
(1−x)k .
ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES 11
Now we can compute the growth series of Cn as an inclusion-exclusion count of Hilbert series
of above kind for all dimensions, namely
n∑
j=0
(−1)n−jfj−1
hj(x)
(1−x)j
where fj−1 is the number of ( j− 1)-dimensional faces of the cross polytope ♦n. Using the
duality between the cross polytope and the n-dimensional hypercube we know that fj−1 =(n
j
)
2j. Substituting this in the above series and writing with a common denominator we get
1
(1−x)n
n∑
j=0
(−1)n−j(1−x)n−j
( n
n−j
)
2j
j∑
i=0
(j
2i
)
xi.
The numerator of this series is the coordinator polynomial we are after, and note that this
polynomial consists of the whole power terms of
n∑
j=0
(−1)n−j(1−x)n−j
( n
n−j
)
2j(1 +√x)j.
Using the binomial theorem, the above polynomial is equal to (( x− 1) + (2 + 2√x))n =
(1 +√x)2n. This leads us to our main theorem in this section.
Theorem 16. The coordinator polynomial for the lattice Cn generated as a monoid by the
standard generatorsMCn ={±ei± ej : 1≤i,j ≤n} is given by
hCn(x) =
n∑
k=0
(2n
2k
)
xk.
From this, we use the method of Theorem 13 to extract the corresponding f-polynomial
fCn(x) =
n∑
m=0
n 22m
n +m
(n +m
2m
)
xn−m
proving the statement in Theorem 1.
