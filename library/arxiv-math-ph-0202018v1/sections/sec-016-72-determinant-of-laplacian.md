---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-016-72-determinant-of-laplacian
section_title: "Determinant of Laplacian"
section_number: 7.2
pages: 20-21
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
Using Lemma 6.1 we can compute the determinant of ∆ in terms of the determinant
of ¯∂. However it is as simple to compute it directly.
We deﬁne the normalized determinant det 1 ∆ to be the function of the conductances
satisfying, for w adjacent to v,
∂(log det1 ∆)
∂(∆( v, w)) = 1
|G1| (G(v, v) − G(v, w) − G(w, v) + G(w, w)) = − 2G(v, w)
|G1| ,
and for a graph with zero conductances, det 1 ∆ := 1.
Let GT be a periodic planar graph, periodic under Λ with fundamenta l domain
GT /Λ = G1.
Proof of Theorem 1.1 The method of proof is the same as that of Theorem 1.2. Take
a chain of rhombi and all its translates under Λ, and change th eir common parallel,
decreasing the smallest angle to zero. If an edge has angle wh ich goes to zero, its
conductance goes to 0 as well and so it can be removed from GT . Similarly if any
rhombus angle increases to π/2, the corresponding conductance becomes inﬁnite and
one can remove the corresponding edge, gluing the two vertic es together. In this way
we can simplify the graph until no edges remain.
However there is a problem which is that the determinant blow s up when a con-
ductance goes to ∞. So instead we compute the change in the diﬀerence
E := log det1∆ − 1
|G1|
∑
e∈G1
2θ
π log tan θ
as we reduce the graph in this manner. (The quantity E is the entropy of the underlying
spanning tree model.)
To compute the change under the perturbations we can treat ea ch rhombus inde-
pendently. For a rhombus R(vw) of angle 2 θ, with edges from v given by eiα and
ei(α +2θ), a short calculation yields
G(v, w) = − θ
π tan θ ,
so that the part of ∂E/∂θ involving the rhombus R is 1 /|G1| times
−2G(v, w) ∂(∆( v, w))
∂θ − ∂
∂θ
( 2θ
π log tan θ
)
= 2θ
π tan θ · ∂ tan θ
∂θ −
( 2 log tan θ
π + 2θ
π tan θ cos2 θ
)
= − 2 log tan θ
π .
The integral from 0 to φ is
− 2
π
∫ φ
0
log tan φdφ = 2
π (L(φ) + L(π/2 − φ)),
where we used L(π/2) = 0. Similarly the integral from π/2 down to φ is
2
π (L(φ) + L(π/2 − φ)),
using L(0) = L(π/2) = 0. □
