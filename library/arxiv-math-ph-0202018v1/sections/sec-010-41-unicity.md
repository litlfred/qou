---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-010-41-unicity
section_title: "Unicity"
section_number: 4.1
pages: 7-9
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
4.1 Unicity
Theorem 4.1 There is at most one ¯∂−1 satisfying the above two properties.
Proof: We ﬁrst show that for all w, b the argument of ¯∂−1(w, b) is well deﬁned up
to additive multiples of π. To do this we conjugate ¯∂ by a diagonal unitary matrix to
make it real. This conjugation simply involves multiplying the edge weights on edges
incident to each vertex by a constant (a constant depending o n the vertex).
Fix a vertex v0 of GD. Let v be any other vertex of GD and v0, v1, . . . , v2k = v be
a path of rhombus edges from v0 to v. Each edge vjvj+1 has exactly one vertex of
Figure 3: The function ¯∂−1(w, ·) on the graph Z2 deﬁnes a perturbation of the standard
embedding (here we took the ǫ of (3) to be 3 .5).
GD (the other is a vertex of G∗
D). Direct the edge away from this vertex if it is white,
and towards this vertex if it is black. Let eiα j be the corresponding vector (which may
point contrary to the direction of the path from v0 to v). We multiply all the edges
incident to v with weight sv = ±e− i
2
∑ α j (either choice of sign will do). Note that
these multipliers are well-deﬁned up to ±1: the product of the multipliers on a path
surrounding a rhombus is ±1. Let S be the diagonal matrix of these weights (with an
arbitrary choice of signs). Then we claim that each entry of S∗ ¯∂S is real: if w, b are
adjacent in GD, and eiθ, eiφ are the edge vectors of the rhombus edge R(wb), so that
¯∂(w, b) = i(−eiθ + eiφ ), then
S∗ ¯∂S (w, b) = s∗
wsb ¯∂(w, b) = ±s∗
w(swe−i(θ+φ )/ 2)(i(−eiθ + eiφ )) ∈ R.
We now claim that S∗ ¯∂S has at most one inverse tending to zero at inﬁnity. If
F1, F2 are two such inverses, then F1 − F2 satisﬁes S∗ ¯∂S (F1 − F2) ≡ 0. Moreover by
reality of S∗ ¯∂S we can suppose F1 − F2 is real (otherwise take the real or imaginary
parts separately).
Let w0 be a ﬁxed white vertex of GD. As in section 3.2 we associate to each black
vertex b a polygon similar to the face b∗ of G∗
D. That is we associate a translate of
[S(F1 − F2)S∗(w0, b)] · b∗. These translates are chosen so that if polygons b∗
1, b∗
2 meet at
a vertex then their images meet at the the image of the same ver tex. For each white
face w∗ of G∗
D, the images of its edges all have the same direction: if b is a neighbor of
w then the dual edge ( wb)∗ = eiθ − eiφ is mapped to the vector
(eiθ − eiφ )S(F1 − F2)S∗(b, w0) = ( eiθ − eiφ )(swe−i(θ+φ )/ 2)s∗
w0,
which is s∗
w0sw times a real number. Hence up to ±1 the direction is independent of
the choice of neighbor b of w. The image of these edges is therefore a segment. Thus
we have a map from G∗
D to the plane, such that each black face is mapped to a similar
copy of itself (positively oriented) and each white face is m apped to a segment. Each
such segment has a neighborhood in R2 of its interior covered by the images of its
neighboring black faces. If ( F1 − F2)(b, w0) is non-zero at some b, the image of this
map is open, since the image extends across the boundary of ea ch black polygon. But
this is impossible if F1 − F2 tends to zero at ∞. □
