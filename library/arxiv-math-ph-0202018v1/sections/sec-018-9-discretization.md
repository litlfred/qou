---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-018-9-discretization
section_title: "Discretization"
section_number: 9
pages: 22-22
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
Recall that a special discrete analytic function is a functi on fb(z) satisfying (5) and
(6). Note that it is deﬁned by its value at any vertex. Other di scret analytic functions
can be built up from these by convolutions:
Theorem 9.1 Let fb(z) be a special discrete analytic function and µ be any measure
in the plane. Then the function F (b) =
∫
fb(z)dµ(z) is a discrete analytic function.
Proof: The proof was already given, in the proof of Theorem 4.2; we re peat it here.
Let w be a white vertex with neighbors b1, . . . , bk, so that R(wbj) has edges eiθj and
eiφ j .
We have
∑
b∈B
¯∂(w, b)F (b) =
k∑
j=1
i(−eiθj + eiφ j )F (bj)
=
k∑
j=1
i(−eiθj + eiφ j )
∫
fbj (z)dµ(z)
=
∫
fw(z)
k∑
j=1
(−eiθj + eiφ j )
(z − eiθj )(z − eiφ j ) dµ(z)
=
∫
fw(z)


k∑
j=1
1
(z − eiφ j ) − 1
(z − eiθj )

 dµ(z)
=
∫
0dµ(z) = 0 .
□
There is corresponding version for discrete harmonic funct ions, which also appear
in a diﬀerent form in [11]:
Corollary 9.2 On GT , let hv0 (z) be given and if hv(z) is deﬁned and v′ is adjacent to
v, deﬁne
hv′ (z) = hv(z) (z + eiθ)(z + eiφ )
(z − eiθ)(z − eiφ ) ,
where θ and φ are the angles of the edges of rhombus R(vv′). This deﬁnes hv(z) for
all v ∈ GT , and H(v) =
∫
hv(z)dµ(z) is discrete harmonic.
