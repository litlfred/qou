---
doc_id: arxiv-0912.3701v1
doc_title: "Representations of A-type Hecke algebras 1 Introduction"
section_id: sec-003-4-coloured-young-graph-and-explicit-construction
section_title: "Coloured Young graph and explicit construction of idempotents eα"
section_number: 4
pages: 5-9
source_pdf: 0912.3701v1.pdf
source_sha256: 1328dea896226d71
toc_source: inferred
doc_brief: "Representations of A-type Hecke algebras 1 Introduction — We review some facts about the representation theory of the Hecke algebra."
---
Coloured Young graph and explicit construction of
idempotents eα
The above results can be visualized in a diﬀerent form, in terms of a Young graph. By
deﬁnition, a Young graph is a graph whose vertices are Young diagrams and edges indicate
inclusions of diagrams. We put the eigenvalues ai (colours) of the Jucys-Murphy elements
yi on the edges in such a way that the string (a1, a2, . . . , an) along the path from the top ∅
of the Young graph to the diagram λ with n nodes gives the content string of the tableau
of shape λ. For example, the coloured Young graph for H4 is:
5
❙
❙
❙❙✇
❄
✡
✡
✡✢
❇
❇
❇❇◆
✁
✁
✁✁☛
❏
❏❏❫
✁
✁✁☛
❆
❆
❆❯
✡
✡
✡✢
❆
❆❆❯
✓
✓
✓✴
❄
r
rr
✄
✄✄✎
q−2
q4
q−4
q−4
q−6
q6
q4
1
= y1
= y2
= y3
= y4
q2
q−2
q2
q−2
q2
1
❙
❙
❙✇r
∅
r
r
r
rrr
rrr
rr
rr
r
r
r
rrrr
rrrr
rrrr
rr
The path {∅
1→•
q2
→• •
q−2
→• •
•
1→• •
• • } corresponds to the tableau [ν]4 :=
1 1 2 q2
3 q−2 4 1 with
content string (1, q2, q−2, 1): the shape of the tableau is given by the shape of the last
vertex of the path while the labels of nodes of the tableau shows in which sequence the
points • appear in the vertices along the path. The edge indices of the path are eigenvalues
of the Jucys-Murphy elements: (1, q2, q−2, 1) ∈Spec(y1, y2, y3, y4) corresponding to the
values of yi on the primitive idempotent e ([ν]4). Thus, we associate a standard Young
tableau with n nodes (related to a string in Spec(y1, . . . , yn) and, correspondingly, to the
primitive orthogonal idempotent of Hn) with a path which starts from the vertex ∅and
goes down to the vertex with Young diagram with n nodes (the path with n edges in the
coloured Young graph). Denote by X(n) the set of all such paths and by Str(n) the set of
the strings Λ = (a1, . . . , an) of numbers ai = q2mi satisfying conditions (3.4). We collect
the above construction in the following statement.
Proposition 6. There is a bijection between the set T(n) of the standard Young tableaux
with n nodes, the set Spec(y1, . . . , yn),the set Str(n) and the set X(n) of the paths of length
n in the Young graph: T(n) ↔Spec(y1, . . . , yn) ↔Str(n) ↔X(n).
The dimension of the irreducible representation of Hn(q) (corresponding to the Young
diagram λ with n nodes) is equal to the number of standard tableaux [ν]n of shape λ or,
as we saw, to the number of paths which lead to this Young diagram from the top vertex
∅. This number is given by a Frobenius formula dλ = n!(h1! . . . hk!)−1 Q
i<j(hi −hj), where
k is the number of rows in λ and hi are hook lengths of the nodes in the ﬁrst column of
λ (see, e.g., [7]).
Since the coloured Young graph for HM+1 contains the whole information about the
spectrum of yk, we can deduce the expressions (in terms of the elements yk) of all orthog-
onal primitive idempotents for the Hecke algebra using the inductive procedure proposed
in [7]. This special set of primitive orthogonal idempotents has also been described in [4].
Let λ be a Young diagram with n = nk rows: λ1 ≥λ2 ≥. . . ≥λn and |λ| := Pn
i=1 λi
be the number of its nodes. Consider the case when λ1 = . . . = λn1 = λ(1) > λn1+1 =
λn1+2 = . . . = λn2 = λ(2) > . . . > λnk−nk−1+1 = . . . = λ|λ| = λ(nk):
6
λ =
. . .
λ(1)
n1
n2−n1
nk−nk−1
n1,λ(1)
n2,λ(2)
n3,λ(3)
nk,λ(k)
(4.1)
Here (ni, λ(i)) are coordinates of the nodes corresponding to the corners of the diagram
λ. Consider any standard Young tableau [ν]|λ| of shape (4.1). Let e([ν]|λ|) ∈H|λ| be a
primitive idempotent corresponding to the tableau [ν]|λ|. Taking into account the branch-
ing rule implied by the coloured Young graph for H|λ|+1 we conclude that the following
identity holds
e([ν]|λ|)
k+1
Y
r=1

y|λ|+1 −q2(λ(r)−nr−1)
= 0 ,
where λ(k+1) = n0 = 0. Thus, for a new tableau [νj]|λ|+1 which is obtained by adding to
the tableau [ν]|λ| of shape (4.1) a new node with coordinates (nj−1 + 1, λ(j) + 1) we obtain
the following primitive idempotent (after a normalization)
e([νj]|λ|+1) := e([ν]|λ|)
k+1
Y
r=1
r̸=j

y|λ|+1 −q2(λ(r)−nr−1)

q2(λ(j)−nj−1) −q2(λ(r)−nr−1) = e([ν]|λ|) Πj .
(4.2)
Using this formula and ”initial data” e

1

= 1, one can deduce step by step explicit
expressions for all primitive orthogonal idempotents for Hecke algebras.
5
q-dimensions for Young diagrams
Consider a linear map Trd(m+1): Hm+1(q) →Hm(q) from the Hecke algebra Hm+1(q) to
its subalgebra Hm(q) such that (∀X, Y ∈Hm(q), Z ∈Hm+1(q))
Trd(m+1)(X) = zd X , Trd(m+1)(X Z Y ) = X Trd(m+1)(Z) Y
,
Trd(m+1)(σ±1
m Xσ∓1
m ) = Trd(m)(X) ,
Trd(m+1)(σm) = 1 ,
Trd(m)Trd(m+1)(σmZ) = Trd(m)Trd(m+1)(Zσm) ,
(5.1)
where zd is a constant which we ﬁx as zd = 1−q−2d
q−q−1 for later convenience. Then one can
deﬁne an Ocneanu’s trace T r(m+1): Hm+1(q) →C as a sequence of maps T r(m+1) :=
Trd(1)Trd(2) · · · Trd(m+1).
Proposition 7.
Ocneanu’s traces of idempotents e([ν]|λ|), e([ν′]|λ|) corresponding to
tableaux [ν]|λ|, [ν′]|λ| of the same shape λ coincide. Thus,
qdim(λ) := T r(|λ|)e([ν]|λ|) = T r(|λ|)e([ν′]|λ|)
depends on the diagram λ only.
7
Using (5.1) we deduce an identity (see Appendix)
1 + (q −q−1)Trd(|λ|+1)
 
y|λ|+1 τ
1 −y|λ|+1 τ
!
= (1 −τ q−2d)
(1 −τ)
|λ|
Y
k=1
(1 −τ yk)2
(1 −q2τyk)(1 −q−2τyk) , (5.2)
where τ is a parameter. To calculate ”qdim” for the diagram (4.1) we need to ﬁnd the
value of the element (5.2) on the idempotent e([ν]|λ|), where [ν]|λ| is any Young tableau of
shape (4.1). We take the ”row-standard” tableau [ν]|λ| corresponding to the eigenvalues
of yk arranged along the rows from left to right and from top to bottom:
y1 = 1, y2 = q2, y3 = q4, . . . , yλ1−1 = q2(λ1−2), yλ1 = q2(λ1−1),
yλ1+1 = q−2, yλ1+1 = 1, . . . , yλ1+λ2 = q2(λ2−2),
. . . . . . . . . . . . . . . . . . ,
y|λ|−λn+1 = q−2(n−1), . . . , y|λ| = q2(λn−n) .
The result is (nk = n, n0 := 0)
Trd(|λ|+1)

X
j
Pj
(q −q−1) µj τ
1 −µj τ

= e([ν]|λ|)

1 −τ q−2d
1 −τq−2n
k
Y
j=1
1 −τ q2(λ(j)−nj)
1 −τ µj
−1

,
(5.3)
where we have inserted into the l.h.s.
the spectral decomposition of the idempotent
e([ν]|λ|) (see (4.2)):
e([ν]|λ|) = e([ν]|λ|)
X
j
Πj =
X
j
Pj ,
Pj y|λ|+1 = Pj q2(λ(j)−nj−1) = Pj µj .
The operator Pj projects y|λ|+1 on its eigenvalue µj := q2(λ(j)−nj−1) which appeared in the
denominator of the r.h.s. of (5.3). Comparing both sides of eq. (5.3) we deduce
Trd(|λ|+1) (Pj) = e([ν]|λ|)
lim
τ→1/µj
(1 −µj τ)
(q −q−1)
 1 −τ q−2d
1 −τq−2n
k
Y
r=1
1 −τ q2(λ(r)−nr)
1 −τ µr
!
= e([ν]|λ|) · q−d [q(λ(j)−nj−1+d)]q
Q
n,m∈λ[hn,m]q
Q
n,m∈λ(j)[hn,m]q
,
(5.4)
where hn,m are hook lengths of nodes (n, m) of the diagrams λ or λ(j) (λ(j) is a diagram
obtained by adding to the diagram λ a new node with coordinates (nj−1 + 1, λ(j) + 1)).
Applying the Ocneanu’s trace T r(|λ|) to eq. (5.4) we ﬁnd a recurrent relation:
qdim(λ(j)) = qdim(λ) q−d [λ(j) −nj−1 + d]q
Q
n,m∈λ[hn,m]q
Q
n,m∈λj[hn,m]q
,
which is solved by
qdim(λ) = q−d|λ|
Y
n,m∈λ
[d + m −n]q
[hn,m]q
.
8
Up to a normalization factor this formula has ﬁrstly been obtained in [5].
For R-matrix representations of HM+1(q) (about R-matrix representations of the Hecke
algebra see Refs. [9], [10]) which corresponds to the quantum supergroup GLq(N|M), the
parameter d equals N −M. This justiﬁes our choice of the parametrization of zd in the
ﬁrst eq. of (5.1).
Proposition 7 can be generalized. Let T be a quantum matrix satisfying
ˆR12 T1 T2 = ˆR12 T1 T2
(5.5)
in the notations of [10], where ˆR12 = ρ(σ1) is the R-matrix representation of the Hecke
algebra.
Proposition 8. The quantum traces (for the deﬁnition of the quantum trace see e.g.
[10], [11], [12]) of the matrices [T1 · · ·T|λ| ρ(e([ν]|λ|))] and [T1 · · · T|λ| ρ(e([ν′]|λ|))]
χλ(T) := TrR(1→|λ|)

T1 · · · T|λ| ρ(e([ν]|λ|))

= TrR(1→|λ|)

T1 · · ·T|λ| ρ(e([ν′]|λ|))

,
corresponding to tableaux [ν]|λ| and [ν′]|λ| of the same shape λ, coincide. Thus, χλ(T)
depends only on the diagram λ.
Consider the GLq(N) quantum group (5.5) with a standard GLq(N) Drinfeld-Jimbo
R-matrix ˆR12 [10]. It is known [9], [10] that the standard GLq(N) matrix ˆR12 deﬁnes the
representation of the Hecke algebra. We note that the GLq(N) quantum matrix T can be
realized by arbitrary numerical diagonal (N × N) matrix X. Then χλ(X) is a numerical
function of the deformation parameter q and the entries of X. In the classical limit q →1
the operator ρ(e([ν]|λ|)) tends to the Young projector and the function χλ(X) coincides
with a character of the element X (X ∈GL(N)) in the representation corresponding to
the diagram λ.
