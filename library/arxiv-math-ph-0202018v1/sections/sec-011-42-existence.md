---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-011-42-existence
section_title: "Existence"
section_number: 4.2
pages: 9-13
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
For a critical weight function ν on a bipartite graph GD we have the following explicit
description of ¯∂−1.
Let w0 be a white vertex. Deﬁne for every vertex v a rational function fv(z) as
follows. Let w0 = v0, v1, v2, . . . , vk = v be a path in the rhombus tiling from w0 to v.
Each edge vjvj+1 has exactly one vertex of GD (the other is a vertex of G∗
D). Direct the
edge away from this vertex if it is white, and towards this ver tex if it is black. Let eiα j
be the corresponding vector (which may point contrary to the direction of the path).
We deﬁne fv inductively along the path, starting from
fv0 = 1. (4)
If the edge vjvj+1 leads away from a white vertex or towards a black vertex, then
fvj+1 = fvj
(z − eiα j ) , (5)
else if it leads towards a white or away from a black, then
fvj+1 = fvj · (z − eiα j ). (6)
To see that fv(z) is well-deﬁned, it suﬃces to show that the multipliers for a path
around a rhombus come out to 1. For a rhombus R(wb) with vertices w, x, b, y such
that the vector wx is eiθ and the vector wy is eiφ , we have
fw(z) = fy(z)(z − eiφ ) = fb(z)(z − eiθ)(z − eiφ ) = fx(z)(z − eiθ).
This shows that f is well-deﬁned.
Any function fv(z) satisfying (5),(6) (but not necessarily (4)) is a discrete analytic
function for GD, see Theorem 9.1 below. We call such functions special discrete
analytic functions.
For a black vertex b the coupling function ¯∂−1(w0, b) is deﬁned roughly as the sum
over the poles of fb(z) of the residue of fb times the angle of z at the pole. However
there is an ambiguity in the choice of angle, which is only deﬁ ned up to a multiple of
2π.
To make this deﬁnition precise, we have to assign angles (in R, not in [0 , 2π)) to
the poles of fb(z). We work on the branched cover of the plane, branched over w0, so
that for each black vertex b in this cover we can assign a real angle θ0 to the complex
vector b − w0, which increases by 2 π when b winds once around w0. Each pole of fb
corresponds to a rhombus chain separating b from w0, with b being on the black side
of the chain. Because the chain is monotone we can assign an an gle to the common
parallel (recall that this points from the white side to the b lack side of the chain) which
is in ( θ0 − π, θ0 + π). This assigns a real angle to each pole of fb.
Theorem 4.2 We have
¯∂−1(w0, b) = − 1
2πi
∑
poles eiθ
θ · Resz=eiθ (fb), (7)
where the angles θ ∈ R are chosen as above for some lift of b. This can be written
1
4π2i
∫
C
fb(z) log zdz,
where C is a closed contour surrounding cclw the part of the circle {eiθ | θ ∈ [θ0 − π +
ǫ, θ0 + π − ǫ]} which contains all the poles of fb, and with the origin in its exterior.
Proof: Let F (b) denote the right-hand side of (7). Note that if we choose a di ﬀerent
lift of b, the angles all change by a constant multiple of 2 π; however the sum of all
residues of f is zero since fb(z) has a double zero at ∞. Therefore the right-hand side
is independent of the lift of b.
We need to show that ∑
b∈B ¯∂(w, b)F (b) = δw0(w), and F (b) tends to zero when
b → ∞ (see section 4.1).
Take a white vertex w, w ⁄= w0, and let b1, . . . , bk be the neighbors of w. Let
eiθj , eiφ j be the edges of R(w, bj ), so that ¯∂(w, bj ) = i(−eiθj + eiφ j ). For each pole eiθ
of some fbj , the value of the angle θ is the same for each of the bj (they are part of the
same chain for which eiθ is the common parallel). Let Cθ be a small loop around eiθ
in C. We have
∑
b∈B
¯∂(w, b)F (b) =
k∑
j=1
i(−eiθj + eiφ j )F (bj),
= − 1
2πi
k∑
j=1
i(−eiθj + eiφ j )
∑
poles eiθ
θ · Resz=eiθ (fbj )
= − 1
2π
∑
poles eiθ
θ ·
k∑
j=1
(−eiθj + eiφ j ) 1
2πi
∫
Cθ
fbj (z)dz
= − 1
2π
∑
poles eiθ
θ
2πi
∫
Cθ
fw(z)
k∑
j=1
(−eiθj + eiφ j )
(z − eiθj )(z − eiφ j ) dz
= − 1
2π
∑
poles eiθ
θ
2πi
∫
Cθ
fw(z)


k∑
j=1
1
(z − eiφ j ) − 1
(z − eiθj )

 dz
= − 1
2π
∑
poles eiθ
θ
2πi
∫
Cθ
0dz = 0.
However when w = w0 we have
F (bj) = − 1
2πi
( θj − φj
eiθj − eiφ j
)
,
so that
k∑
j=1
i(−eiθj + eiφ j )F (bj) = 1
2π
k∑
j=1
θj − φj = 1,
since the angles increase by 2 π around w0.
Finally to show that F (b) tends to zero see Theorem 4.3 below. □
4.3 Asymptotics of ¯∂−1
Let w = v0, v1, . . . , v2k = b be a path of rhombus edges from w to b which crosses each
rhombus chain at most once. Such a path exists since two chain s cross each other at
most once. Every vertex v2j is a vertex of GD, and the edges coming to and leaving v2j
contribute a pole and a zero to fb (we are assuming fw(z) = 1). So fb(z) has the form
fb(z) = 1
(z − eiθ1)(z − eiθ2)
k−1∏
j=1
(z − eiα j )
(z − eiβ j ) .
By periodicity of GD, the angles βj are all in [ θ0 − π + ǫ, θ0 + π − ǫ] for some ﬁxed ǫ > 0
independent of w, b.
Theorem 4.3 We have
¯∂−1(w, b) = 1
2π
( 1
b − w + γ
(¯b − ¯w)
)
+ 1
2π
( ξ2
(b − w)3 +
¯ξ2
γ(¯b − ¯w)3
)
+ O
( 1
|b − w|3
)
,
where γ = fb(0) = e−i(θ1+θ2)∏ ei(−β j +α j) and ξ2 = e2iθ1 + e2iθ2 +∑ e2iβ j − e2iα j in the
above notation.
Proof: By Theorem 4.2, ¯∂−1(w, b) is given by an integral
1
(2π)2i
∫
C
fb(z) log zdz
on a simple closed curve C which surrounds in a cclw sense the set {eiθ : θ ∈
[θ0 − π + ǫ, θ0 + π − ǫ]} and has the origin in its exterior. In fact since f tends to zero
at ∞ we can homotope C to the curve from ∞ to the origin and back to ∞ along the
two sides of the ray R from the origin in direction θ0 + π. On the two sides of this ray,
log z diﬀers by 2 πi: it is 2 πi less on the cclw side, and the integral therefore becomes
1
2π
∫
R
fb(z)dz,
the integral being from ∞ to 0 along R.
We show that when |b− w| is large the only contributions to this integral come from
a neighborhood of the origin and from a neighborhood of ∞. Suppose without loss of
generality that θ0 = 0, so that R is the negative real axis. Deﬁne
N = |b − w| = |eiθ1 + eiθ2 +
k−1∑
j=1
eiβ j − eiα j |.
For small t we have
t − eiα
t − eiβ = eiα
eiβ · exp
(
(e−iβ − e−iα )t + (e−2iβ − e−2iα )t2/2 + O(t3)
)
,
giving
fb(t) = γ exp
(
(¯b − ¯w)t + ξ2
t2
2 + O(t3)
)
. (8)
Since β ∈ [−π + ǫ, π − ǫ], we have cos β > 1 − δ for some ﬁxed δ = δ(ǫ). For all
t < 0 we can use the bound
⏐⏐⏐⏐
t − eiα
t − eiβ
⏐⏐⏐⏐ =
√
t2 + 1 − 2t cos α
t2 + 1 − 2t cos β
≤
√
1 + 2t(cos β − cos α)
t2 + 1 − 2t(1 − δ)
≤ exp
( t(cos β − cos α)
t2 + 1 − 2t(1 − δ)
)
,
which gives
|fb(t)| ≤ e
t
t2+1−2t(1−δ )
∑ cos β j−cos α j
|(t − eiθ1)(t − eiθ2)| ≤ et(N −2)/ (1+t2 −2t(1−δ)). (9)
For large t we have
t − eiα
t − eiβ = 1 − eiα /t
1 − eiβ /t = exp
(
(eiβ − eiα ) 1
t + (e2iβ − e2iα ) 1
2t2 + O( 1
t3 )
)
,
which gives
fb(t) = e(b−w)/t +ξ2/ (2t2)+O(t−3). (10)
When −1/
√
N ≤ t ≤ 0, we can use the approximation (8), when −N 1/ 2 ≤ t ≤
1/
√
N we can use (9) and when t ≤ −N 1/ 2 we can use (10).
The small- |t| integral gives
γ
2π
∫ 0
−1/
√
N
et(¯b− ¯w)+ ¯ξ2t2/ 2+O(N t3)dt = γ
2π
( 1
¯b − ¯w +
¯ξ2
(¯b − ¯w)3
)
+ O( 1
N 3 ).
The intermediate integral is negligible, and the large- t integral gives
1
2π
∫ −N 1/ 2
−∞
1
t2 e(b−w)/t +ξ2/ 2t2+O(N/t 3)dt = 1
2π
( 1
b − w + ξ2
(b − w)3
)
+ O( 1
N 3 ).
□
