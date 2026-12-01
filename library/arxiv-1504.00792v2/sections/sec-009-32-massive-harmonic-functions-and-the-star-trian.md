---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-009-32-massive-harmonic-functions-and-the-star-trian
section_title: "Massive harmonic functions and the star-triangle transformation"
section_number: 3.2
pages: 14-17
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
Proposition 8 below proves that the equation ∆ m(k)f = 0 satisﬁes 3 -dimensional consis-
tency [BS08], meaning that massive harmonic functions are compatible under star-triangle
transformations of the underlying graph deﬁned in Section 2.1.3.
Let us denote by GY a ﬁnite or inﬁnite isoradial graph containing a star, and by G∆ the
isoradial graph obtained from GY by performing a star-triangle transformation. The vertex
set of GY is the vertex set of G∆ plus x0, see Figure 6.
Proposition 8. • Let f be a function on GY. If f is massive harmonic at x0, then for
all vertices x of G∆, (∆m(k)
GY
f)(x) = (∆m(k)
G∆
f)(x).
14
• Conversely, let f be a function on G∆. Then there is a unique way of extending it
to the vertex x0 in such a way that f is massive harmonic at x0 and (∆m(k)
GY
f)(x) =
(∆m(k)
G∆
f)(x) for all vertices x of G∆.
ρ(θ1)
ρ(θ2)
ρ(K−θ1)
ρ(K−θ3)
m2(x0)
ρ(K−θ2)¯θ3
¯θ1
¯θ2
ρ(θ3)
π
2− ¯θ2
π
2− ¯θ1
π
2− ¯θ3
x1
x3
x1
x0
x3
x2 x2
m′ 2(x1) m′2(x2)
m′ 2(x3)m2(x3)
m2(x1) m2(x2)
Figure 6: Star-triangle transformation and notation. If an isoradial graph GY has a star (left),
i.e., a vertex x0 of degree 3, it can be transformed into a new isoradial graph G∆ having a
triangle (right) connecting the three neighbors x1,x 2,x 3 ofx0, by performing a cubic-ﬂip on
the underlying diamond graph G⋄, and vice-versa.
Proof. Refer to Figure 6 for notation of vertices and weights of the star/triangle. Consider
a function f on GY, and also denote by f its restriction to G∆. Every vertex x which is not
one of x1,x 2,x 3,x 0 has the same neighbors in GY and G∆, so that:
(∆m
GYf)(x) = (∆m
G∆f)(x).
Therefore, we only need to consider what happens at vertices x1,x 2,x 3,x 0. Suppose that we
have proved the following:
∀i∈{ 1, 2, 3}, ρ (θj)ρ(θk)(∆m
G∆f− ∆m
GYf)(xi) = ∆m
GYf(x0), (14)
where{i,j,k} ={1, 2, 3}. Then, the ﬁrst part of Proposition 8 immediately follows.
For the second part, consider a function f on G∆. Asking that its extension to GY is massive
harmonic at x0 requires that
∆m
GYf(x0) =
[
m2(x0) +
3∑
𝓁=1
ρ(θ𝓁)
]
f(x0)−
3∑
𝓁=1
ρ(θ𝓁)f(x𝓁) = 0,
which determines the value of f at x0. But then, by Equation (14), the Laplacian on GY of
f coincides with the one of f on G∆ at the vertices x1,x 2,x 3, which concludes the proof of
the second part.
15
We are thus left with proving Equation (14). Fix i∈{ 1, 2, 3}, and let Oi be the contribution
to the massive Laplacian evaluated at xi, coming from vertices outside of the triangle/star.
It is common to both graphs, and returning to Expression (10), we have
(∆m
GYf)(xi) = [m2(xi) +ρ(θi)]f(xi)−ρ(θi)f(x0) + Oi,
(∆m
G∆f)(xi) = [m′2(xi) +
∑
𝓁⁄=i
ρ(K−θ𝓁)]f(xi)−ρ(K−θj)f(xk)−ρ(K−θk)f(xj) + Oi.
Using Equation (72) of Appendix A,
m′2(xi)−m2(xi) =ρ(θi)−
∑
𝓁⁄=i
ρ(K−θ𝓁)−k′ρ(K−θj)ρ(K−θk)ρ(θi),
and taking the diﬀerence yields that (∆ m
G∆f)(xi)− ∆m
GYf is equal to
−ρ(K−θj)f(xk)−ρ(K−θk)f(xj)−k′ρ(K−θj)ρ(K−θk)ρ(θi)f(xi) +ρ(θi)f(x0).
Multiplying this equation by k′ρ(θj)ρ(θk), using the fact that k′ρ(K−θ𝓁)ρ(θ𝓁) = 1 (see
Identity (51)), and k′∏3
𝓁=1ρ(θ𝓁) =m2(x0) +∑3
𝓁=1ρ(θ𝓁) (see Equation (71)), we conclude:
k′ρ(θj)ρ(θk)(∆m
G∆f− ∆m
GYf)(xi) = [m2(x0) +
3∑
𝓁=1
ρ(θ𝓁)]f(x0)−
3∑
𝓁=1
ρ(θ𝓁)f(x𝓁) = (∆GYf)(x0).
When extendingf from G∆ to GY, we have four equations which could individually determine
the value off(x0): the massive harmonicity condition atx0, and the three equations from (14).
The remarkable fact, proved in Proposition 8, is that all these conditions give the same result;
this is also known as 3 -dimensional consistency of the equation ∆ m(k)f = 0, because of
the geometric interpretation of the star-triangle transformation on quasicrystalline isoradial
graphs seen as monotone surfaces in Z𝓁 [BS08]. This condition is then suﬃcient to ensure
𝓁-dimensional consistency, in the following sense: let ( Gn)n be a sequence of isoradial graphs
where two successive graphs diﬀer by a star-triangle transformation, representing a discrete
sequence of monotone surfaces in Z𝓁. Then, by Proposition 8, from a massive harmonic
function f0 on G0 one can construct, in a consistent way, a harmonic function fn on Gn,
for every n. In particular, if the sequence ( Gn)n spans the whole 𝓁-dimensional lattice Z𝓁
(namely, for every vertex of Z𝓁, there exists an n such that this vertex is in the monotone
surface Gn), then a massive harmonic function on G0 can uniquely be extended to Z𝓁, and its
restriction to any monotone surface, viewed as an isoradial graph, is again massive harmonic.
This property is in the spirit of integrable equations on quad-graphs discussed in [ABS03,
BS08]. Our massive Laplacian satisﬁes a so-called three-leg equation, using the terminology
of [ABS03], as shown in the forthcoming Equation (17), but it does not ﬁt in their classiﬁcation
of three-leg integrable equations, because it does not satisfy their symmetry requirement and
does not allow to deﬁne values on G∗.
16
