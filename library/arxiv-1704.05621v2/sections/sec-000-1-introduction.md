---
doc_id: arxiv-1704.05621v2
doc_title: "PROOF OF CHAPOTON’S CONJECTURE ON NEWTON POLYGONS OF q-EHRHART POLYNOMIALS"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-4
source_pdf: arxiv-1704.05621v2.pdf
source_sha256: 22311cc263e08d51
toc_source: outline
doc_brief: "PROOF OF CHAPOTON’S CONJECTURE ON NEWTON POLYGONS OF q-EHRHART POLYNOMIALS — Recently, Chapoton found a q-analog of Ehrhart polynomials, which are polynomials in x whose coeﬃcients are rational"
---
In 1962, Ehrhart [5] discovered certain polynomials associated to la ttice poly-
topes. These polynomials are now widely known and called Ehrhart poly nomials.
They contain important information of lattice polytopes such as the number of
lattice points in the polytope, the number of lattice points in the relat ive interior
and the relative volume of the polytope.
Recently, Chapoton [4] found a q-analog of Ehrhart polynomials and general-
ized some properties of them. A q-Ehrhart polynomial is a polynomial in variable
x whose coeﬃcients are rational functions in q. Thus we can write a q-Ehrhart
polynomial as a rational function in q and x whose numerator is a polynomial in q
and x, and whose denominator is a polynomial in q. In the same paper, Chapoton
conjectured the shape of the Newton polygon of the numerator o f the q-Ehrhart
polynomial associated to an order polytope. The goal of this paper is to prove
Chapoton’s conjecture.
First, we brieﬂy review basic properties of Ehrhart polynomials and t heir q-
analogs. See [1, 3, 2] for more details in Ehrhart polynomials.
A point in Rm is called a lattice point if all the coordinates are integers. A lattice
polytope is a polytope whose vertices are lattice points. All polytopes conside red
in this paper are lattice polytopes.
For a polytope M and an integer n, we denote by nM the dilation of M by a
scale factor of n, i.e.,
nM = {nx : x ∈ M }.
For a lattice polytope M in Rm, there exists a polynomial E(x), called the Ehrhart
polynomial of M , satisfying the following interesting properties:
• E(n) = |nM ∩ Zm| for all integers n ≥ 0.
• (−1)dim M E(−n) = |nM ◦ ∩ Zm| for all integers n ≥ 0, where dim M is the
dimension of M and M ◦ is the relative interior of M .
• The degree of E(x) is equal to the dimension of M .
Date: September 21, 2018.
2010 Mathematics Subject Classiﬁcation. Primary: 06A07; Secondary: 52B20, 05A30.
Key words and phrases. q-Ehrhart polynomial, Newton polygon, order polytope, P -partition.
This work was supported by NRF grants #2016R1D1A1A09917506 and #2016R1A5A1008055.
1
2 JANG SOO KIM AND U-KEUN SONG
• The leading coeﬃcient of E(x) is equal to the relative volume of M .
For a polytope M in Rm, let
W (M, q) =
∑
x∈M∩Zm
q|x|,
where for x = (x1, . . . , xm) we denote
|x| = x1 + · · · + xm.
We use the standard notation for q-integers: for n ∈ Z,
[n]q := 1 − qn
1 − q ,
and, for integers n ≥ k ≥ 0,
[n]q! := [1] q[2]q . . . [n]q,
[ n
k
]
q
:= [n]q!
[k]q![n − k]q! .
Note that for n ≥ 0 and a, b ∈ Z, we have
[n]q = 1 + q + q2 + · · · + qn−1,
[−n]q = −q−n[n]q,
[a + b]q = [a]q + qa[b]q.
Chapoton [4, Theorem 3.1] found a q-analog of Ehrhart polynomials as follows.
Theorem 1.1 (Chapoton). Let M be a polytope satisfying the following conditions:
• For every vertex x of M , we have |x| ≥ 0.
• For every edge between two vertices x and y of M , we have |x| ⁄= |y|.
Then there is a polynomial E(x) ∈ Q(q)[x] such that for every integer n ≥ 0,
E([n]q) = W (nM, q).
The polynomial E(x) in Theorem 1.1 is called the q-Ehrhart polynomial of the
polytope M . We note that in [4], more generally, Chapoton considers a linear
form λ(x) on Rm in place of |x|. In this setting with a linear form, Chapoton [4,
Theorem 3.5] also shows a nice q-analog of the Ehrhart-Macdonald reciprocity:
E([−n]q) = ( −1)dim M W (nM ◦, 1/q).
We note that Kim and Stanton [6, Theorem 9.3] showed that the leadin g coef-
ﬁcient of the q-Ehrhart polynomial of an order polytope is equal to the q-volume
of the order polytope, which is deﬁned as a Jackson’s q-integral over the order
polytope.
In order to state Chapoton’s conjecture we need some notation a nd terminology.
For a polynomial f (x1, . . . , xk) in x1, . . . , xk, we denote by [xi1
1 . . . xik
k ]f (x1, . . . , xk)
the coeﬃcient of xi1
1 . . . xik
k in f (x1, . . . , xk). For a polynomial f (x1, . . . , xk) in
x1, . . . , xk, the Newton polytope of f (x1, . . . , xk), denoted by Newton(f (x1, . . . , xk)),
is the convex hull of the points ( i1, . . . , ik) such that [ xi1
1 . . . xik
k ]f (x1, . . . , xk) ⁄= 0.
In this paper, we consider Newton polygons , which are Newton polytopes of two-
variable functions.
For a poset P on {1, 2, . . . , m}, the order polytope O(P ) of P is deﬁned by
O(P ) = {(x1, . . . , xm) ∈ [0, 1]m : xi ≤ xj if i ≤P j}.
PROOF OF CHAPOTON’S CONJECTURE ON NEWTON POLYGONS 3
1 2 3 4 5 6 7 8 9 10
1
2
3
4
q
x
0
Figure 1. The polygon C(1, 2, 2, 3; 10) in the ( q, x)-coordinate system.
As mentioned in [4], using the properties of vertices and edges of an o rder poly-
tope in [7] one can check that every order polytope satisﬁes the co nditions in Theo-
rem 1.1. Therefore, we can consider the q-Ehrhart polynomial of an order polytope.
Let EP (x) be the q-Ehrhart polynomial of O(P ). We denote by NP (q, x) be the
numerator of EP (x). More precisely, NP (q, x) is the unique polynomial in Z[q, x]
with positive leading coeﬃcient such that
EP (x) = NP (q, x)
D(q) ,
for some polynomial D(q) ∈ Z[q] with gcd( NP (q, x), D(q)) = 1.
For integers 1 ≤ a1 ≤ a2 ≤ · · · ≤ am and h ≥ a1 + · · · + am, we deﬁne
C(a1, . . . , am; h) to be the convex hull of the points (0 , 0), ( a1 + · · · + ai, i) for
1 ≤ i ≤ m, ( h, m) and ( h − m, 0). See Figure 1 for an example.
Let P be a poset and x ∈ P . A chain ending at x (resp. starting at x) is a
subset {t1 <P · · · <P tk} of P with tk = x (resp. t1 = x). The size of a chain
is the number of elements in the chain. We denote by mc P (x) the maximum size
of a chain ending at x. We also denote by mcP (x) the maximum size of a chain
starting at x. When there is no possible confusion, we will simply write as mc( x)
and mc(x) instead of mc P (x) and mcP (x).
In [4, Conjecture 5.3], Chapoton proposed the following conjectur e on the shape
of the Newton polygon of NP (q, x).
Conjecture 1.2. Let P be a poset on {1, 2, . . . , m}. Suppose that a1 ≤ a2 ≤
· · · ≤ am is the increasing rearrangement of mc(1), . . . ,mc(m). Then the Newton
polygon of the numerator of the q-Ehrhart polynomial of O(P ) is given by
Newton(NP (q, x)) = C(a1, . . . , am; h),
for some integer h ≥ a1 + · · · + am.
The goal of this paper is to prove Conjecture 1.2. As Chapoton poin ts out in [4],
the q-Ehrhart polynomial EP (x) of O(P ) can be understood as a generating func-
tion for P -partitions of P , the dual poset of P . It is well-known that the generating
function for P -partitions can be expressed in terms of linear extensions of the po set.
One of the main ingredients of our proof of Conjecture 1.2 is Corollar y 3.5, which
gives a description of the minimum of maj( π) − k des(π) over all linear extensions
π of P .
The rest of this paper is organized as follows. In Section 2, we recall necessary
deﬁnitions and state our main result (Theorem 2.5), which describes the precise
shape of the Newton polygon of [ m]q!EP (x). Then we show that Theorem 2.5
4 JANG SOO KIM AND U-KEUN SONG
implies Conjecture 1.2. In Section 3 we ﬁnd some property of the linea r extensions
of a poset. In Section 4 we prove Theorem 2.5.
