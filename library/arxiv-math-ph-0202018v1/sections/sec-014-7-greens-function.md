---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-014-7-greens-function
section_title: "Green’s function"
section_number: 7
pages: 17-18
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
As we did for ¯∂−1 we can give an explicit expression for the Green’s function o n a
critical graph.
The Green’s function G(v, w) is deﬁned to be the function satisfying
1. ∆ G(v, w) = δv(w) (the Laplacian is taken with respect to the second variable ),
2. G(v, w) = O(log(|v − w|)), and
3. G(v, v) = 0.
We deﬁne for each vertex v of GT and G∗
T a rational function gv(z) of z as follows.
We deﬁne gv inductively starting from gv0 = 1
z and if v, v′ are adjacent vertices of a
rhombus then
gv′ = gv · z + eiθ
z − eiθ , (13)
where eiθ is the complex vector from v to v′. Now gv is well-deﬁned since the product
of the multipliers around a rhombus is 1.
Theorem 7.1
G(v0, v1) = 1
4πi
∑
poles eiθ ⁄=0
θ · Resz=eiθ (gv1 (z)) = − 1
8π2i
∫
C
gv1(z) log zdz,
where the angles θ and curve C are chosen as in Theorem 4.2. For v0 ∈ G T and v1 ∈ G ∗
T
this formula deﬁnes i times the harmonic conjugate of G.
Proof: The proof is similar to the proof of Theorem 4.2. Clearly G(v, v) = 0 by
deﬁnition. To show that ∆ G(v, w) = δv(w), we show that for each edge the discrete
Cauchy-Riemann equations are satisﬁed ([10]), that is, we s how that for an edge vv′
with half-angle θ and with dual edge ww′, we have
(G(v0, v′) − G(v0, v))i tan θ = G(v0, w′) − G(v0, w),
assuming ww′ is obtained by turning cclw from vv′. It suﬃces that for each pole eiφ
we have
(gv′ (z) − gv(z))i tan θ = gw′(z) − gw(z). (14)
By (13), we have
gw′(z) = gv(z) z + eiα
z − eiα , g w(z) = gv(z) z + eiβ
z − eiβ , g v′ (z) = gv(z) (z + eiα )(z + eiβ )
(z − eiα )(z − eiβ ) ,
so that (14) is
gv(z)
( z + eiα
z − eiα
z + eiβ
z − eiβ − 1
)
i tan α − β
2 = gv(z)
( z + eiα
z − eiα − z + eiβ
z − eiβ
)
.
This identity holds, therefore G(v0, w) is harmonic for w ⁄= v0. Moreover for a dual
vertex v∗ adjacent to v0 we have
gv∗ (z) = z + eiα
z(z − eiα ) ,
whose residue at eiα is 2. Thus the value of G(v0, v) is −αi/2π. In particular for one
cclw turn around the vertex v0, the dual function increases by −i, which implies that
the Laplacian at v0 is 1. Finally to show that G(v, w) = O(log(|v − w|)), see Theorem
7.3 below. □
From Lemma 6.1 there is a relation between G and ¯D−1:
Corollary 7.2 When edge b1b′
1 of GT corresponds to vertex w1 of GD, we have
1
¯D∗(w1, b1)
¯D−1(w1, b2) = G(b1, b2) − G(b′
1, b2), (15)
Proof: By Lemma 6.1, taking the Laplacian of ¯D−1(w1, v) with respect to v gives
∆ GT
¯D−1(w1, v) = ¯D∗ ¯D ¯D−1(w1, v)
= ¯D∗δw1(v) = ¯D∗(w1, b1)
(
δb1(v) − δb′
1
(v) + i
tan θ (δf1 (v) − iδf2(v))
)
,
where f1, f2 are the two faces adjacent to e1. In particular ¯D−1(w1, b) is harmonic as a
function of b ∈ G T except at b1 and b′
1, where its Laplacian is ± ¯D∗(w1, b1) respectively.
Since ¯D−1(w1, b2) → 0 as b2 → ∞ this proves (15). □
