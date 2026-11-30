---
doc_id: arxiv-1004.1435v1
doc_title: "Lattice Green functions in all dimensions-version 9/4"
section_id: sec-005-2-lattice-green-functions-for-d-3-and-calabi-yau
section_title: "Lattice Green Functions for d > 3 and Calabi-Yau differential equations"
section_number: 2
pages: 10-12
source_pdf: arxiv-1004.1435v1.pdf
source_sha256: 64563939c4b47f4a
toc_source: outline
doc_brief: "Lattice Green functions in all dimensions-version 9/4 — We give a systematic treatment of lattice Green functions (LGF) on the d-dimensional diamond, simple cubic, body-centred cubic and face-centred"
---
diﬀerential equations
Calculating the LGF for d ≥ 4 is a simple exercise in the case of the hyper-bcc lattice,
and rather more diﬃcult in the case of the hyper-f.c.c lattice. In the case of the four-
dimensional lattices, a unifying feature is that the LGFs all satisfy a 4th order ODE
of Calabi-Yau (C-Y) type. The deﬁnition of C-Y ODEs and their prope rties is given
in Appendix B.
Calabi-Yau equations are ODEs that have the formal properties of operators that
appear as Picard-Fuchs operators. More formally, consider a fam ily of n-dimensional
CY manifolds 4 X(z) parameterized by z ∈ C, where C is an open set on a compact
Riemann surface. By deﬁnition, X(z) has a unique holomorphic n-form ω(z) that
vanishes nowhere. The periods Ω i(z) =
∫
Γ i
ω(z) are the integrals of ω(z) over the
n-cycles Γ i that form a basis for the n-th homology of X(z). As we vary z on C, each
period Ω i(z) will vary in such a way that it satisﬁes an ODE in z. This is the Picard-
Fuchs equation for the period Ω i(z) of X(z). For further details, see for example [39].
CY ODEs comprise a class of ODEs that are pivotal in string theory.
Here we consider only 4 th order ODEs, (corresponding to the case of Calabi-Yau
threefolds)5. In [6, 21] the authors deﬁne C-Y ODE’s as (4th order) ODEs satisf ying
ﬁve conditions. The list of known equations is given in [4], and in an upda ted form at
http://enriques.mathematik.uni-mainz.de/CYequations/
Consider ODE’s of the form
y(s) + as−1(z)y(s−1) + · · ·+ a1(z)y′ + a0(z)y(z) = 0 ,
where {ai} are meromorphic fns. of z. If z = 0 is a regular singular point, we can write
as−j(z) = z−j ˜as−j(z) j = 1, . . . , s,
where ˜as−j(z) are analytic at z = 0. Then the roots of the indicial equation
λ(λ − 1) · · ·(λ − s + 1) + ˜as−1(0)λ(λ − 1) · · ·(λ − s + 2)+
+ · · ·+ ˜a1(0)λ + ˜a0(0) = 0
4A Calabi-Yau manifold of dimension n is usually deﬁned as a compact n-dimensional K¨ ahler manifold
satisfying certain technical conditions. A one-dimension al Calabi-Yau manifold is a complex elliptic curve,
and is algebraic.
5All ODEs considered in this article are linear. To save repet ition we delete that adjective, but it should
be understood to be implied
10
determine the exponents of the ODE at the origin.
The ﬁrst condition is that the ODE must have Maximal Unipotent Mono dromy
(MUM). An ODE has MUM if all the exponents at 0 are zero.
Consider a 4 th order ODE which is MUM:
y(4) + a3(z)y(3) + a2(z)y′′ + a1(z)y′ + a0(z)y = 0.
It has four solutions, y0, y 1, y 2, y 3.
Being MUM implies that:
y0 = 1 +
∑
n≥1
anzn; (31)
y1 = y0 log z +
∑
n≥1
bnzn;
y2 = 1
2 y0 log2 z +

∑
n≥1
bnzn

 log z +
∑
n≥1
cnzn;
y3 = 1
6 y0 log3 z + 1
2

∑
n≥1
bnzn

 log2 z +

∑
n≥1
cnzn

 log z +
∑
n≥1
dnzn;
The second condition is
a1 = 1
2 a2a3 − 1
8 a3
3 + a′
2 − 3
4 a3a′
3 − 1
2 a
′′
3 . (32)
The third condition is that the roots of the indicial equation at z = ∞ , λ 1 ≤ λ2 ≤
λ3 ≤ λ4 are positive rational numbers satisfying λ1 + λ4 = λ2 + λ3.
The fourth condition is that the power series solution y0 has integral coeﬃcients.
The ﬁfth condition is that the genus zero instanton numbers (deﬁn ed below) are
integral, up to a multiple of a ﬁxed positive integer.
Deﬁne q = exp(y1/y0) =∑
n≥1 tnzn; the inverse function z = z(q) =∑ unqn is the
mirror map in C-Y language. Then the Yukawa coupling K(q) is given by
K(q) =
(
q d
dq
) 2( y2
y0
)
= 1 +
∞∑
k=1
k3Nkqk
1 − qk .
Nk are called instanton numbers, and two C-Y equations are considered equivalent if
they have the same instanton numbers.
The combinatorial or probabilistic signiﬁcance of the coeﬃcients of K(q) or of the
instanton numbers is not known, except insofar as they are of “ge ometric origin”, as
discussed in Appendix B.
Almkvist et al. [4] have catalogued a large number of 4 th order ODEs. They, and
we, use the operator
θ = z d
dz ,
and write the 4 th order ODE as
Df (z) = 0 ,
11
where
D = θ4 + zP1(θ) + z2P2(θ) . . . + zkPk(θ)
where Pl, l = 1 . . . k are polynomials of degree 4 in θ.
Thus ODEs of 1st degree take the form
[θ4 + zP1(θ)]f (z) = 0 .
They are ODEs of generalised hypergeometric functions. Almkvist e t al [4] found
exactly 14 such ODEs. All can be solved. Their solutions have coeﬃcie nts expressed
as ﬁnite sums of products of binomial coeﬃcients. We now consider t he C-Y ODEs
that arise in the 4-dimensional generalisations of the four common la ttices discussed
above.
