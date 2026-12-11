---
doc_id: arxiv-0809.5123v1
doc_title: "ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES"
section_id: sec-002-3-the-lattice-an
section_title: "The Lattice An"
section_number: 3
pages: 4-10
source_pdf: arxiv-0809.5123v1.pdf
source_sha256: 4a54220a85288493
toc_source: outline
doc_brief: "ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES — The convex hull of the roots of a classical root lattice is called a root polytope."
---
We now take a closer look at the root lattice An; it is the subgroup of Zn+1 given by
An =
{
x∈ Zn+1|∑n
i=0xi = 0
}
.
Proposition 7. The lattice An is generated as a monoid by the root system of the Coxeter
groupAn; that is, the set of vectors MAn ={ei− ej : 0≤i⁄=j≤n + 1}.
Proof. Deﬁne|x| =∑|xi|. Any x∈ An with|x| > 0 must have a positive entry xi and a
negative entryxj. Subtracting ei−ej from x gives the vector y = x− (ei−ej), which is also
in An and satisﬁes|y|<|x|. Iterating this process yields a way to write x as a non-negative
integer combination ofMAn. □
ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES 5
The polytopePMAn is the root polytope of the lattice An, and we will denote this polytope
byPAn. Each root ei−ej is a vertex ofPAn since it uniquely maximizes the functionalxi−xj.
It will be convenient to let vij = ei− ej and organize these vectors in the ( n + 1)× (n + 1)
matrixVn whose entries are vij for i⁄=j and 0 if i =j.
Example 1. The root polytopePA3 can be written as conv(V3), the convex hull of the entries
of
V3 =


0 v01 v02 v03
v10 0 v12 v13
v20 v21 0 v23
v30 v31 v32 0

.
The root polytope PA3 can be obtained by joining the midpoints of the edges of a cube,
as shown in Figure 1. To see this, let a1 = ( 3
2,− 1
2,− 1
2,− 1
2) and deﬁne a2, a3, a4 analogously;
these are the vertices of a regular tetrahedron centered at the origin which lies on the hy-
perplane x1 +x2 +x3 +x4 = 0 of R4. These vectors, together with their negatives, are the
vertices of a 3-cube. The midpoints of the edges of this cube are the vectors 1
2(ai− aj) = vij.
In the diagram, i,−i, and ij represent ai,−ai, and vij, respectively.
43
34
13
31
23
3214
41
42
24
12
21
1
2
3
4
-1
-2
-3
-4
Figure 1. The root polytope PA3.
For a ﬁnite set A let ∆A be the standard (|A|− 1)-dimensional simplex whose vertices are
the unit vectors in R|A|. The following proposition summarizes several useful properties of
the root polytope PAn.
Proposition 8. The polytopePAn is an n-dimensional polytope in Rn+1 which is contained
in the hyperplane H0 ={x∈ Rn+1 :∑n
i=0xi = 0}. It has (n− 1)n(n + 1) edges, which are of
6 FEDERICO ARDILA, MATTHIAS BECK, SERKAN HOS ¸TEN, JULIAN PFEIFLE, AND KIM SEASHORE
the form vijvik and vikvjk for i,j,k distinct. It has 2n+1− 2 facets, which can be labelled by
the proper subsets S of [0,n ] :={0, 1,...,n }. The facet FS is deﬁned by the hyperplane
HS :=
{
x∈ Rn+1 :
∑
i∈S
xi = 1
}
,
and it is congruent to the product of simplices ∆S× ∆T , where T = [0,n ]−S. The only
lattice points inPAn are its vertices and the origin.
Proof. The ﬁrst statement is clear. The edges vijvik and vikvjk are maximized by the func-
tionals xi−xj−xk and xi +xj−xk, respectively. To see that we cannot have an edge
whose vertices are vij and vkl with i,j,k,l distinct, note that vij + vkl = vil + vkj; so any
linear functional f satisﬁes that f(vij) +f(vkl) =f(vil) +f(vkj) and cannot be maximized
precisely at this presumed edge. Similarly, we cannot have an edge with vertices vij and vki
since vij + vki = vlj + vkl for any l distinct from i,j,k .
The vertices of PAn that lie on HS are those of the form vij for i∈ S and j /∈ T ; these
clearly form a polytope isomorphic to the product of simplices ∆ S× ∆T . Since this polytope
has codimension one inPAn, it is indeed a facet. Now consider any facet F ofPAn deﬁned by
a functional f. By the previous paragraph, every edge of F has direction of the form ei− ej
for some i⁄=j; and the fact that this edge lies on F implies that f(ei) = f(ej). Doing this
for n− 1 linearly independent edges of F, we get n− 1 independent equalities among the
f(ei), showing that there can only be two diﬀerent values among f(e0),...,f (en). SincePAn
lies onH0 we can assume that the smaller value is 0, and by rescaling we can make the larger
value 1. It follows that F is one of the facets already described.
SincePAn is contained in the sphere of radius
√
2 centered at 0, it can only contain lattice
points of the form 0,±ei, or±ei± ej. Of these, the only ones on the hyperplane H0 are the
origin and the vertices of PAn. □
Now we will construct a speciﬁc unimodular triangulation ofPAn (equivalently, of cone(M′
An)).
The combinatorial structure of this triangulation will allow us to enumerate its faces.
Proposition 9. [13] The matrix MAn is totally unimodular; i.e., every square submatrix
of MAn has determinant 0, +1, or−1. The same is true for M′
An.
Corollary 10. LetT be an arbitrary triangulation of the boundary of PAn. Coning over T
from the origin gives rise to a unimodular triangulation of PAn∪ 0.
In light of Corollary 10 we need a triangulation of the boundary ofPAn. Such a triangulation
will be obtained as a pulling triangulation, also known as a reverse lexicographic triangulation.
LetA ={a1,...,a r} be a collection of points in Rn, totally ordered by a1≺ a2≺···≺ ar,
and letPA be the convex hull of A. We deﬁne the faces of A to be the subsets of A that lie
on the faces of the polytope PA.
Deﬁnition 2. A pulling triangulation Γpull(A) is deﬁned recursively as follows:
• IfA is aﬃnely independent, then Γpull(A) ={A}.
• Otherwise,
Γpull(A) =
⋃
F
{{a1}∪G :G∈ Γpull(F)}
where the union is taken over all facets F ofA not containing a1.
ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES 7
Deﬁnition 3. The staircase triangulation Γ of PAn is the pulling triangulation of the set
MAn∪ 0 under the ordering
0≺ v01≺ v02≺···≺ v0,n≺ v10≺ v12≺···≺ v1,n≺···≺ vn,0≺ vn,n−1
Since the origin is pulled ﬁrst, Γ is the cone over a triangulation of the boundary of PAn,
and it suﬃces to understand how each facet ∆ S× ∆T ofPAn gets triangulated. Fortunately,
the restriction of Γ to this facet is the well-understood staircase triangulation of a product
of two simplices [10]. The vertices of ∆ S× ∆T correspond to the entries of the S× T
submatrix of the matrix Vn, and the maximal simplices of the staircase triangulation of this
facet correspond to the “staircase” paths that go from the top left to the bottom right corner
of this submatrix taking steps down and to the right. We will let Γ = Γ(PAn),∂ Γ = Γ(∂PAn),
and Γ(∆S× ∆T ) denote the staircase triangulation of PAn, its restriction to the boundary
∂PAn, and its restriction to the facet ∆ S× ∆T , respectively.
Example 2. The facetF046∼= ∆046× ∆1235 of the root polytope PA6 is the convex hull of
the vertices in the following submatrix of V6:


v01 v02 v03 v05
v41 v42 v43 v45
v61 v62 v63 v65

.
There are 10 maximal cells in Γ(∆ 046× ∆1235), corresponding to the
(5
2
)
= 10 staircase paths
from v01 to v65. The simplex with vertices {v01, v02, v42, v43, v45, v65} is one of these cells;
it corresponds to the staircase


v01 v02 − −
− v42 v43 v45
− − − v65

.
The facet ∆S× ∆T is subdivided into
(|S|+|T|−2
|S|−1
)
simplices. It follows that the number of
full-dimensional simplices of Γ is
fn(Γ) =fn−1(∂Γ) =
n∑
k=1
(n + 1
k
)(n− 1
k− 1
)
=
(2n
n
)
.
The following gives a characterization of all faces of ∂Γ.
Proposition 11. The (m− 1)-dimensional faces of the staircase triangulation ∂Γ are given
by subsets{vi1j1,...,v imjm} of the set of vertices such that:
(1) 0≤i1≤i2≤... ≤im≤n and 0≤j1≤j2≤... ≤jm≤n,
(2) (is,js)⁄= (it,jt) for s⁄=t, and
(3) is⁄=jt, 1≤s,t≤m.
Proof. This is straightforward from the deﬁnitions. The third condition guarantees that
vi1j1,..., vimjm are vertices of some (not necessarily unique) facet ∆ S× ∆T , while the ﬁrst
two conditions guarantee that they form a subset of some staircase path in the corresponding
S×T submatrix ofVn. □
In the matrix Vn, we can see a face as a sequence of positions that (1) moves weakly
southeast, (2) never stagnates, and (3) never uses a row and a column of the same label. This
is illustrated in Figure 2.
8 FEDERICO ARDILA, MATTHIAS BECK, SERKAN HOS ¸TEN, JULIAN PFEIFLE, AND KIM SEASHORE
1 2 3 4
1
2
3
4
1 2 3 4
1
2
3
4
x
xx
x xx
43
34
13
31
23
14
41
42
24
12
21
32
Figure 2. The staircase triangulation of the root polytope PA3.
Theorem 12. The f-vector of the reverse lexicographic triangulation ∂Γ of the boundary of
PAn is given by
fm−1(∂Γ) =fm(Γ) =
( n +m
m,m,n −m
)
for 0≤m≤n.
Proof. The problem of counting the m-faces of Γ( PAn) has been reduced to counting the
possible choices for indices ( i1,j 1),..., (im,jm) that meet the conditions in Proposition 11.
We ﬁnd it convenient to view these as m positions in the matrix Vn.
Consider the choices that occupy exactly a columns and b rows. There are
( n+1
a,b,n+1−a−b
)
choices of rows and columns satisfying condition (3). Once we have chosen these, let us focus
our attention on the a×b submatrix that remains; condition (3) guarantees that there are
no zero entries in this matrix. Inside this submatrix, the vertices ( i1,j 1),..., (im,jm) form a
path that never moves up or to the left and touches every row and column. This path must
go from the top left to the bottom right corner of the submatrix using the steps (1, 0), (0,−1),
and (1,−1). The total number of steps is m− 1 and the distances covered by the path in the
horizontal and vertical directions are b− 1 and a− 1, respectively. Therefore, the number
of steps of the form (1 , 0), (0,−1), and (1,−1) must be m−a,m−b, and a +b−m− 1,
respectively. There are
( m−1
m−a,m−b,a+b−m−1
)
paths of this form.
Figure 3 shows how to convert a partial staircase into a path from the top left to the bottom
right corner of a rectangle, using steps of the form (1 , 0), (0,−1) and (1,−1). First we select
ROOT POLYTOPES AND GROWTH SERIES OF ROOT LATTICES 9
x
xx
xx
Figure 3. Going from the label of a cell of ∂Γ to a path in a rectangle with
steps (1, 0), (0,−1) and (1,−1).
the rows and columns used by the partial staircase, and delete all the other ones. The cells
of the staircase form a path in the resulting rectangle.
It follows that
fm−1(∂Γ) =
∑
a,b
( n + 1
a,b,n + 1−a−b
)( m− 1
m−a,m−b,a +b−m− 1
)
(n +m
n + 1
)
fm−1(∂Γ) =
∑
a,b
(n +m
n + 1
)( n + 1
a,b,n + 1−a−b
)( m− 1
m−a,m−b,a +b−m− 1
)
=
∑
a,b
( n +m
a,b,n + 1−a−b,m−a,m−b,a +b−m− 1
)
=
∑
a,b
( n +m
m,m,n −m
)(m
a
)(m
b
)( n−m
n + 1−a−b
)
=
( n +m
m,m,n −m
)(n +m
n + 1
)
as desired. □
Theorem 13. The coordinator polynomial for the growth series of the lattice An generated
as a monoid by MAn ={ei− ej, : 0≤i,j ≤n + 1 with i⁄=j} is
hAn(x) =
n∑
k=0
(n
k
)2
xk.
10 FEDERICO ARDILA, MATTHIAS BECK, SERKAN HOS ¸TEN, JULIAN PFEIFLE, AND KIM SEASHORE
Proof. We ﬁrst compute h∂Γ(x). By deﬁnition h∂Γ(x + 1) =f∂Γ(x), which is
n∑
m=0
( n +m
m,m,n −m
)
xn−m =
n∑
l=0
(n
l
)(2n−l
n
)
xl =
n∑
l=0
n∑
k=l
(n
l
)(n
k
)(n−l
n−k
)
xl =
n∑
l=0
n∑
k=l
(n
k
)2(k
l
)
xl =
n∑
k=0
k∑
l=0
(n
k
)2(k
l
)
xl =
n∑
k=0
(n
k
)2
(x + 1)k.
This shows that h∂Γ(x) = ∑n
k=0
(n
k
)2xk, and since this polynomial is palindromic we get
hAn(x) =xnh∂Γ(x−1) =h∂Γ(x). □
