---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-025-54-further-properties
section_title: "Further properties"
section_number: 5.4
pages: 40-42
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
Since the spectral curve Ck has geometric genus 1, the space of holomorphic diﬀerential 1-
forms onCk has dimension 1. It turns out that we can explicitly compute one of these forms
from the matrix ∆ m(k)(z,w ). Before doing this, we need two lemmas about the dimension
of the kernel of the matrix ∆ m(k)(z,w ) and the structure of the adjugate matrix, denoted
Qk(z,w ).
Lemma 29. For every (z,w )∈C k, the dimension of the kernel of the matrix ∆m(k)(z,w ) is:
dim
[
ker ∆m(k)(z(u),w (u))
]
{
= 1 if (z,w ) is a simple point of Ck,
> 2 if (z,w ) is a solitary node of Ck.
Moreover, when (z,w ) is a simple point, every (z,w )-quasiperiodic massive harmonic function
is proportional to e(·,x0)(u), where u∈ T(k) is such that (z(u),w (u)) = (z,w ).
Proof. Letu∈ T(k). We have seen in the proof of Proposition 21 that the function e(·,x0)(u)
is a non-zero ( z(u),w (u))-quasiperiodic and massive harmonic function. Therefore, it is in
the kernel of ∆m(z(u),w (u)).
Suppose that (z,w ) is a simple point ofC. The fact that the kernel ofP∆m(z,w ) has dimension
1 for a simple point (z,w ) follows from [CT79]. Let us quickly recall the argument here. The
following identity holds for every z′ and w′):
Q(z′,w′)∆m(z′,w′) =P∆m(z′,w′)· Id. (35)
40
Since the point (z,w ) is simple, (∂P
∂z (z,w ), ∂P
∂w (z,w ))⁄= (0, 0). Suppose we have ∂P
∂z (z,w )⁄= 0.
Diﬀerentiating (35) with respect to z′, and evaluating at (z′,w′) = (z,w ), we get:
∂Q(z,w )
∂z ∆m(z,w ) +Q(z,w )∂∆m(z,w )
∂z = ∂P∆m(z,w )
∂z Id.
If ker ∆m(z,w ) had dimension strictly greater than 1, the matrixQ(z,w ) would be identically
zero. But ∂Q(z,w)
∂z ∆m(z,w ) cannot be equal to a non-zero multiple of the identity, because
(z,w ) is on the curveCk and thus ∆m(z,w ) is non-invertible. Therefore dim ker ∆m(z,w ) = 1,
and if u∈ T(k) is such that ( z(u),w (u)) = (z,w ), then by the remark above, the function
e(·,x0)(u) spans the kernel of ∆ m(z,w ).
Suppose now that ( z,w ) is a solitary node of the curve. This point has two 2 distinct con-
jugated preimages u⁄= u by ψ on T(k). The two functions exp (·,x0)(u) and exp (·,x0)(u) are
in the kernel of ∆ m(z,w ), but are not proportional. The kernel of ∆ m(z,w ) is thus at least
two-dimensional.
Lemma 30. There exists a meromorphic function gk on T(k) such that:
∀u∈ T(k), ∀x,y vertices of G1, Q k
x,y(z(u),w (u)) =gk(u) e(x,y)(u).
In particular, gk(u) is the diagonal coeﬃcient Qk
x,x(u) for every vertex x of G1. When u is
such that (z(u),w (u)) is a solitary node, we have gk(u) = 0.
Proof. Let u ∈ T(k). Suppose that ( z(u),w (u)) is not a solitary node of Ck. Then, by
Lemma 29, dim ker ∆m(z(u),w (u)) = 1, implying that Q(z(u),w (u)) has rank 1, and can be
written
Q(z(u),w (u)) =V·WT,
with V ∈ ker ∆m(z(u),w (u)) and W ∈ coker ∆m(z(u),w (u)) = ker ∆(z(u)−1,w (u)−1) =
ker ∆m(z(u+2K),w (u+2K)). So V andW are (non-zero) multiples ofe(·,x0)(u) and e(·,x0)(u+
2K) = e(x0,·)(u) respectively. Therefore there exists a non-zero coeﬃcient g(u) such that for
any vertices x and y of G1,
Qx,y(z(u),w (u)) =VxWy =g(u) e(x,x0)(u) e(x0,y)(u) =g(u) e(x,y)(u).
For x = y, we get g(u) = Qx,x(z(u),w (u)), which is meromorphic as the composition of
a polynomial with meromorphic functions. In particular, Qx,x(z(u),w (u)) does not depend
on x. If u corresponds to a solitary node, Q(z(u),w (u)) vanishes because the kernel of
dim ker ∆m(z,w )> 2. Therefore, g extends analytically to u, and g(u) = 0.
Since the spectral curve has geometric genus 1, the space of holomorphic diﬀerential 1-forms
onCk has dimension 1. The next proposition states that we can explicitly compute one of
these forms using the matrices ∆ m(k)(z,w ) and Qk(z,w ). Any other holomorphic 1-form is
a multiple of this one.
2Since the spectral curve is Harnack, u and u are the only two points of T(k) giving the value (z,w ).
41
Proposition 31. The diﬀerential form Qk
x,x(z,w )
∂P∆m(k)
∂w (z,w )wz
dz is a holomorphic 1-form onCk.
Proof. According to classical theory of algebraic curves [ACGH85], all holomorphic diﬀeren-
tial forms onCk are of the form
R(z,w )
∂P∆m
∂w (z,w )
dz,
withR a polynomial of degree not greater than deg P∆m− 3 and vanishing on solitary nodes
of the curveCk.
Let us prove that the polynomialR(z,w ) =Qx,x(z,w )/zw satisﬁes these two properties. The
fact that R vanishes on nodes is a consequence of Lemma 30.
To control the degree of Qx,x, we apply the argument of the proof of Lemma 19 to Qx,x,
for paths (γx,γ ) as in Corollary 20. Recall that Qx,x(z,w ) is computed as the determinant
of the matrix ∆m(z,w ) from which the row and the column indexed by x are removed, and
recall that any choice for the vertex x yields the same result. If x is a vertex of G1 visited
byγ, then the degree counting argument in the variable z (along γ) in the expansion of the
determinant of the minor of ∆m(z,w ) shows that the maximal degree of Qx,x(z,w ) is strictly
less than that of P∆m(z,w ). When dividing by zw, we get a polynomial of degree not higher
than degP∆m− 3.
