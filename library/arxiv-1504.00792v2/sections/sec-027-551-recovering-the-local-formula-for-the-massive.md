---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-027-551-recovering-the-local-formula-for-the-massive
section_title: "Recovering the local formula for the massive Green function"
section_number: 5.5.1
pages: 43-44
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
We now give an alternative proof of the local formula (18) for the massive Green function,
starting from the double integral formula (36). We can assume that x+(m,n ) is “below” the
vertex y, i.e., that n⩽−1, after maybe having to change the boundary of the fundamental
domain, and exchanging the axes and their directions.
We ﬁrst transform the integral (36) deﬁning Gm(x + (m,n ),y ), by computing at ﬁxed z the
integral over w by residues. For a generic value of z on the unit circle S1, the function
P∆m(z,·) has 2dx distinct non-zero roots, which all have modulus diﬀerent from 1, because
(0, 0) is not in the amoeba of Ck. Since P∆m is reciprocal, if w(z) is a root, then w(z)
−1
is
also a root, meaning that dx of them are inside the unit disk: w1(z),...,w dx(z), and dx of
them outside: wdx+1(z),...,w 2dx(z). Since n⩽−1, there is no pole at 0, and by application
of the residue theorem,
∫
|w|=1
Qx,y(z,w )
P∆m(z,w )w−n−1 dw
2iπ =
dx∑
i=1
Qx,y(z,wi(z))
∂P∆m(z,w)
∂w (z,wi(z))
wi(z)−n−1.
In the remaining integral over z of Equation (36), we perform the change of variable from z
to u∈ T(k). There are on the spectral curve Ck two disjoint simple paths on which the ﬁrst
coordinate z is in the unit circle. They project onto the amoeba to two vertical segments
obtained as the intersection of the amoeba and the vertical axisx = 0, one of the two segments
is below the horizontal axis, the other one is above. The preimage by ψ :u↦→ (z(u),w (u)) of
those two segments are two “vertical” loops on T(k), denoted by Γ and Γ′, respectively. The
loops Γ and Γ′ are assumed to be oriented in such a way that when u moves in the positive
direction, z(u) winds counterclockwise around the unit circle. The map u∈ Γ↦→z(u)∈ S1
has degreedx: along Γ, there are exactly dx values ofu such thatz(u) =z, the corresponding
value of w(u) being equal to one of the wi(z), i∈{ 1,...,d x}. We can therefore rewrite
∫
|z|=1
dx∑
i=1
f(z,wi(z))dz =
∮
u∈Γ
f(z(u),w (u))z′(u)du,
for any measurable function f. In particular, for f(z,w ) =z−m−1w−n−1 Qx,y(z,w)
∂P∆m
∂w (z,w)
, one gets
the following expression for the massive Green function:
Gm(x + (m,n ),y ) =
∮
u∈Γ
z(u)−mw(u)−n Qx,y(z(u),w (u))
z(u)w(u)∂P∆m
∂w (z(u),w (u))
z′(u) du
2iπ.
But according to Lemma 30 and Equation (33),
z(u)−mw(u)−nQx,y(z(u),w (u)) = e(x+(m,n),y)(u)g(u),
and the diﬀerential form
g(u)
z(u)w(u)∂P∆m
∂w (z(u),w (u)
z′(u)du
43
is the pullback by the biholomorphic map ψ of the holomorphic 1-form deﬁned in Lemma 31.
Therefore it is a holomorphic form on T(k), and as such, equal to d u, up to a multiplicative
constantA to be determined by other means:
Gm(x + (m,n ),y ) =A×
∮
Γ
e(x+(m,n),y)(u)du.
One then checks that the position of the contour Γ with respect to the poles of the exponential
function is indeed the one described in Theorem 12. In order to determine the numerical value
of the constant A, one needs to compute the Laplacian of the Green function Gm(·,y ) at the
vertexy, as in the proof of Theorem 12.
