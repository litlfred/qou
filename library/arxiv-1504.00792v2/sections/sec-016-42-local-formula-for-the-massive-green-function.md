---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-016-42-local-formula-for-the-massive-green-function
section_title: "Local formula for the massive Green function"
section_number: 4.2
pages: 20-24
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
Theorem 12 proves an explicit formula for the massive Green functionGm(k). Notable features
of this theorem are explained in the introduction and brieﬂy recalled in Remark 13.
Theorem 12. Let G be an inﬁnite isoradial graph. Then, for every pair of vertices x, y of
G, the massive Green function Gm(k)(x,y ) has the following explicit expression:
Gm(k)(x,y ) = k′
4iπ
∫
Cx,y
e(x,y)(u|k)du, (18)
where the contour of integration Cx,y is the vertical closed path ϕx,y + [0, 4iK′(k)] on T(k),
winding once vertically and directed upwards, and ϕx,y = π
2Kϕx,y is the angle of the ray R− →xy,
see Figure 8.
Alternatively, the massive Green function Gm(k)(x,y ) can be expressed as
Gm(k)(x,y ) = k′
4iπ
∮
γx,y
H(u|k) e(x,y)(u|k)du, (19)
where the function H is deﬁned in Equation (9), γx,y is a trivial contour on the torus, not
crossing Cx,y and containing in its interior all the poles of e(x,y)(·|k) and the pole of H(·|k),
see Figure 8.
20
6
6
6
6
••
•
•
■
■•
•
•
−2K
−2K− 2iK′ u0
u0
•
•
ϕx,y
ϕx,y−2K + 2iK′ 2K + 2iK′
2K− 2iK′−2iK′
M

Cx,y γx,y
□ □ □ □ □ □

?
?
6
6
C′
x,y
-
◦ ◦ ◦ ◦◦◦
-length < 2K
Figure 8: The fundamental rectangle [−2K, 2K] +i[−2K′, 2K′] with a representation of the
integration contours Cx,y and γx,y of the Green function in (18) and (19), the poles of the
exponential function e(x,y)(·|k) (white squares), the zeros of e(x,y)(·|k) (white bullets), the pole
of the function H(·|k) in (19) (black square), the saddle point u0 and the steepest descent
contour C′
x,y used in the proof of Theorem 14.
Remark 13.
• Formula (18) has the remarkable feature of beinglocal, meaning that the Green function
Gm(k)(x,y ) is computed using geometric information of a path from x to y only. This
feature is inherited from the massive exponential function, see Deﬁnition 3.3. Note also,
that there is no periodicity assumption on the graph G, and that explicit computations
can be performed using the residue theorem, see Formulas (20), (21) and (22). More
details and a description of the context, in particular the papers [Ken02] and [BdT11],
can be found in the introduction.
• In the limiting case k → 0, the torus becomes an inﬁnite cylinder ( K → π/2 and
K′→∞ ), the contour of integration γx,y becomes an inﬁnite (vertical) straight line,
and one has H(u)→ u/(2π) thanks to Lemma 45 of Appendix A.2. In this way, we
formally obtain the following expression for the massless Green function:
Gm(0)(x,y ) = 1
8iπ2
∫
γx,y
u e(x,y)(u|0)du.
This expression, after the change of variable z =−eiu, is exactly the one given by
Kenyon in [Ken02, Theorem 7.1]. Strictly speaking, the limit of (18) when k goes
to 0 is inﬁnite, which can be expected, since when k = 0, the mass vanishes and the
corresponding random walk is recurrent. However, if the diagonal is subtracted, one can
take the limit, make sense of the change of variable, and recover Kenyon’s expression.
• Note that we can add to H in (19) any elliptic function f on T(k) without changing
the result. Indeed, the sum of residues of f e(x,y) on T(k) is equal to zero.
21
Proof. Let us ﬁrst prove the equality between expressions (18) and (19). The function H is
multivalued because of a horizontal period. By Lemma 45 of Appendix A.2, a determination
ofH on T(k)\ Cx,y is meromorphic on this domain, it has a single pole at 2iK′, and the jump
across Cx,y is constant and equal to 1. We start from expression (19). On the torus T(k)
deprived of Cx,y and from the poles ofH e(x,y),γx,y is homologically equivalent to two vertical
contours, one on each side of Cx,y, with diﬀerent orientations. The sum of the integrals of
H e(x,y) on these two vertical contours is equal to the integral along Cx,y of the jump of
H e(x,y) across Cx,y, which is equal to e(x,y). We thus obtain expression (18).
The vertex y is considered ﬁxed. Denote by f(x) the common value of the right hand side
of (18) and (19). Using the idea of the argument of [Ken02], we now prove that f(x) is the
Green function Gm(x,y ). We ﬁrst show that (∆ mf)(x) =δy(x). The argument is separated
into two cases.
Case x⁄=y. Denote byeiα1,...,e iαn the unit vectors coding the edges of G⋄ aroundx, and
byx1,...,x n the neighbors ofx in G listed counterclockwise, such thatxj =x+eiαj +eiαj+1.
For deﬁniteness, we chose eiα1 to be the ﬁrst vector when going counterclockwise around x,
starting from the segment [y,x ], and we have αj+1 =αj + 2θj, where θj∈ (ε,π/ 2−ε) is the
the rhombus half-angle of the edge xxj.
The poles of the function e(x,y)(u) are encoded by the steps of a minimal path from x to y.
If the steps of the minimal path are {eiα𝓁}, the poles are {α𝓁 + 2K}, see Remark 10 and
Figure 8. According to [BdT11, Lemma 17], the steps are contained in a sector of angle not
larger than π, avoiding the half-line R+− →yx. As a consequence, the poles {α𝓁 + 2K} can be
chosen in an interval of length not larger than 2 K and not touching the contour Cx,y used
for the integration in (18) (see again Figure 8). The contour Cx,y can be moved to the left or
to the right as long as it does not cross any of these poles.
In the function e(xj,y)(u) = e(xj,x)(u) e(x,y)(u), we have (at most) a subset of the poles of
e(x,y)(u) (since one of the poles of e(x,y)(u) can be canceled by a zero of e(xj,x)(u)), plus those
associated to e(xj,x)(u), which are αj,αj+1. The whole set of poles {α𝓁 + 2K,αj} avoids a
sector to which we can move all the contours Cx,y and Cx1,y,..., Cxn,y, without crossing any
pole, and thus use the same contour of integration C for f(x) and f(xj). By linearity of the
integral, we thus have
(∆mf)(x) =
( k′
4iπ ∆m
∫
C
exp(·,y)(u)du
)
(x) = k′
4iπ
∫
C
[∆m exp(·,y)(u)](x)du.
By Proposition 11, the term in square brackets on the right-hand side is zero, and we conclude
that f is massive harmonic outside of y.
Case x =y. By deﬁnition of the massive Laplacian, we have
(∆mf)(x) =d(x)f(x)−
n∑
j=1
ρ(θj)f(xj).
22
The values off atx and its neighborsxj are obtained by a direct computation of the integral
deﬁning f with the residue theorem, explicited in Lemma 46 of Appendix B:
f(xj) =H(αj)−H(αj+1) +k′K′
π e(xj,x)(2iK′), f (x) = k′K′
π ,
with the convention that αn+1 =α1 + 4K. By Equation (16),
k′K′
π
(
d(x)−
n∑
j=1
ρ(θj) e(xj,x)(2iK′)
)
= 0,
so that the remaining terms are
(∆mf)(x) =
n∑
j=1
H(αj+1)−H(αj) =H(α1 + 4K)−H(α1) = 1,
where in the last equality, we used the ﬁrst point of Lemma 45.
In the forthcoming Proposition 18, we prove that f(x) decays (exponentially fast) to zero.
SinceGm(x,y ) also goes to zero when x goes to inﬁnity, and has the same massive Laplacian
as f, the diﬀerence Gm(·,y )−f tends to zero at inﬁnity and is harmonic: by the maximum
principle, f has to be equal to Gm(·,y ).
Examples. Formula (19) of Theorem 12 allows for explicit computations using the residue
theorem. We now list a few special values. Details are given in Lemma 46 of Appendix B.
• For every vertexx of G,
Gm(k)(x,x ) = k′K′
π . (20)
Note that this value does not depend on x, and is a function of k only.
• Let x,y be two adjacent vertices of G, and let θ be the rhombus half-angle of the edge
xy, then
Gm(k)(x,y ) = K′ dn(θ)
π − H(2θ)
sc(θ) . (21)
• In the limit k→ 0,
lim
k→0
(Gm(k)(x,x )−Gm(k)(x,y )) = θ
π tanθ, (22)
which is the value obtained by Kenyon [Ken02, Section 7.2] in the critical case.
23
