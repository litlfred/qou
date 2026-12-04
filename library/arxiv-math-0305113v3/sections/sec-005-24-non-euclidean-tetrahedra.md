---
doc_id: arxiv-math-0305113v3
doc_title: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA"
section_id: sec-005-24-non-euclidean-tetrahedra
section_title: "Non-Euclidean tetrahedra"
section_number: 2.4
pages: 11-14
source_pdf: arxiv-math-0305113v3.pdf
source_sha256: 7b42bc025aa8212e
toc_source: outline
doc_brief: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA — W e relate the semiclassical asymptotics of the 6 j symbols for the quantized enveloping algebra Uq(sl2) at q a root of unity (resp."
---
justiﬁcation by Geronimo, Bruno and Assche [18, Theorem 3.8]. The r emaining
cases (c)-(f) can be handled using Stirling’s formula applied to (6), s ee also Sec-
tions 6 and 7 below.
2.4. Non-Euclidean tetrahedra. Let En, Sn, Hn denote Euclidean, spherical,
or hyperbolic n-space respectively. Let σ be an n-simplex in En, Sn or H n. Let
lab, 0 ≤ a, b ≤ n denote the lengths of the edges, and l the matrix with coeﬃcients
lab. The study of which edge lengths occur is called distance geometry in Blumen-
thal [8]. Let G0(l) (also denoted G0(σ) denote the Cayley-Menger (n + 2)× (n + 2)-
matrix (actually a slight modiﬁcation) written in block-diagonal form
(9) G0(l) =


0 1 1 1 . . . 1
1 0 − 1
2 l2
01 − 1
2 l2
02 . . . − 1
2 l2
0n
1 − 1
2 l2
01 0 − 1
2 l2
12 . . . − 1
2 l2
1n
... ... ... ...
1 − 1
2 l2
0n − 1
2 l2
1n . . . 0


.
For a spherical or hyperbolic simplex σ we deﬁne the Gram matrices G±(l) (also
denoted G±(σ)) by
G+(l)ab = cos(lab), G −(l)ab = − cosh(lab)
and |G±(l)| its determinant. We will need later the following facts:
Proposition 2.4.1. (a) If an n-simplex σ with edge lengths lab exists in En,
then σ has volume given by (n! Vol(σ))2 = −|G0(l)|.
(b) An n-simplex σ with edge lengths lab exists in En if and only if all principal
minors in G0(l) containing the 11-entry are non-positive. In this case, σ
is non-degenerate if and only if |G0(l)| < 0.
(c) An n-simplex with edge lengths lab exists in Sn if and only if G+(l) is
positive semideﬁnite. In this case, the simplex is non-dege nerate if and
only if |G+(l)| > 0.
(d) An n-simplex with edge lengths lab exists in H n if and only if all prin-
cipal minors of G−(l) are non-positive. In this case, the simplex is non-
degenerate if and only if |G−(l)| < 0.
(e) If a tetrahedron τ with edge lengths lab exists, it is unique up to isometry
(not necessarily orientation-preserving) in En resp. Sn, Hn. If τ is non-
degenerate, there are two equivalence classes of tetrahedra up to orientation-
preserving isometry, called mirror tetrahedra .
(f) In the case n = 1 we have
|G0(l)| = −l2
12, |G+(l)| = sin 2(l12), |G−(l)| = − sinh2(l12).
(g) In the case n = 2, there are factorizations,
|G0(l)| = −4s(s − l12)(s − l23)(s − l13)
|G+(l)| = 4 sin(s) sin(s − l12) sin(s − l23) sin(s − l13)
|G−(l)| = −4 sinh(s) sinh(s − l12) sinh(s − l23) sinh(s − l13)
12 YUKA U. TAYLOR AND CHRISTOPHER T. WOODW ARD
where s = (l12 + l23 + l13)/2 is the semiperimeter. (These quantities appear
in the numerators of the Heron area formulas.)
(h) A Euclidean, resp. spherical, resp. hyperbolic triangle ex ists if and only if
(10), resp. (11) and (10), resp. (10) hold:
(10) lac ≤ lab + lbc, l ab ≤ lac + lbc, l bc ≤ lab + lac.
(11) lab + lbc + lac ≤ 2π.
(i) In the case n = 3 , a tetrahedron τ with edge lengths lab exists in E3 resp.
S3, H3 if and only if lab satisfy the triangle inequalities for each face and
det G0(l) ≤ 0, resp. det G+(l) ≥ 0, resp. det G−(l) ≤ 0.
(j) In the limit of small lengths, the determinants of G± approach the deter-
minant of the Cayley-Menger matrix, that is,
lim
ǫ→0
det G±(ǫl)
ǫ2n = ∓ det G0(l).
(k) A spherical, resp. hyperbolic n-simplex with edge lengths l exists if and only
if 0 ≤ l ≤ arccos(−1/n), resp 0 ≤ l.
(l) The volumes of non-degenerate n-simplices σ in En, Sn or H n satisfy an
identity due to Schl¨ aﬂi
(n − 1)κd Vol(σ) =
∑
Area(F )dθF
where the sum is over (n − 2)-dimensional faces F of the simplex σ, θF is
the exterior dihedral angle, and κ = 0, 1, −1 resp. is the curvature.
(m) For non-degenerate tetrahedra τ in S3, H3, orE3,
2κd Vol(τ (s)) =
∑
a<b
labdθab.
(n) The derivative of dihedral angle with respect to opposite ed ge length is
(∂θab
∂lcd
)−1
=



−||G0(l)||−1/2lcdlab in the Euclidean case
−|G+(l)|−1/2sin(lcd) sin(lab) in the spherical case
−||G−(l)||−1/2sinh(lcd) sinh(lab) in the hyperbolic case



Proof. (a-d) are all discussed in [8]. Note that the non-degenerate cases of (c,d) can
be treated uniformly using a theorem of Jacobi [17, p.303], as was po inted out to
us by F. Luo. The case of degenerate hyperbolic simplices is slightly pr oblematic,
and we do not know a reference; it can be proved by induction on n. We will not
use this case in the paper. (e-j) are all straight-forward. (k) fo llows from the fact
that for all edge lengths equal to l we have
|G+(l)| = (1 − cos(l))n−1(1 +n cos(l)), |G−(l)| = −(cosh(l) − 1)n−1(n cosh(l) + 1).
For (l),(m) see [26, p. 281]. We remark that a formula for the volume o f a hyperbolic
tetrahedron in terms of its edge lengths is given in Murakami-Ushijima [24], see
also Mohanty [29]. (n) ||G0(l)|| refers to the absolute value of the determinant. The
6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA 13
Euclidean case is a computation of Wigner. We prove the claim for the s pherical
case. Let V1, . . . , V4 be matrices in SU (2) ∼= S3, and Eij = ViV −1
j . We may assume
Va =
[
1 0
0 1
]
, V b =
[
eilab 0
0 e−ilab
]
.
Let Dθ = diag(exp( iθ/2), exp(−iθ/2)). Rotation around Eab by angle θ corre-
sponds to conjugation by Dθ. We compute
d
dθ |θ=0 Tr(DθVcD−1
θ V −1
d ) = −2 det
[ V 3
c V 3
d
V 4
c V 4
d
]
where V j
i , i, j = 1 , 2, 3, 4 are the components of Vi as a vector in R4, using the
diﬀeomorphism SU (2) → S3. Let V be the matrix with coeﬃcients V j
i . Since
(V T V )ij = Vi · Vj = cos(lij) = G+(l)ij
we have det( V )2 = det(G+(l)). Since V is in block-diagonal form,
det(V ) = det
[
V 1
a V 1
b
V 2
a V 2
b
]
det
[
V 3
c V 3
d
V 4
c V 4
d
]
(12)
= −
[ 1 cos( lab)
0 sin( lab)
] 1
2
d Tr(Ecd))
dθ(13)
= − sin(lab) sin(lcd)
(∂θab
∂lcd
)−1
(14)
which proves the spherical part of the lemma. The hyperbolic case is similar, using
singular values instead of eigenvalues. □
The following gives a particularly useful formula for the dihedral ang le of a
spherical tetrahedron. Let v0, . . . , vn in Rn. For any {i1, . . . , ik} ⊂ { 1, . . . , n} we
denote by σ(i1, i2, . . . , ik) the n − k simplex spanned by vj for j ⁄= i1, . . . , ik.
Lemma 2.4.2. For a, b ∈ {1, . . . , n} distinct, let θab be the exterior dihedral angle
between σ(a), σ(b). n Vol(σ) Vol(σ(a, b)) = ( n − 1) Vol(σ(a)) Vol(σ(b)) sin(θab).
Proof. Let ha denote the orthogonal projection of va to onto the orthogonal com-
plement of the span of σ(a, b) for i = a, b.
n(n − 1) Vol(σ) = ‖ha‖‖hb‖ sin θ Vol(σ(a, b)).
Using (n − 1) Vol(σ(a)) = ‖hb‖ Vol(σ(a, b)) and similarly for σ(b) proves the claim.
□
Corollary 2.4.3. Let τ be a spherical tetrahedron with vertices va, vb, vc, vd ∈ S3.
(15) |G+(τ )|
1
2 sin lab = |G+(τ (d))|
1
2 |G+(τ (c))|
1
2 sin θab,
where G+(τ ) denotes the Gram matrix with vertices τ etc. Furthermore,
(16) 2 |G+(τ (d))|1/2|G+(τ (c))|1/2 cos θab = d|G+(τ )|
d cos lcd
.
14 YUKA U. TAYLOR AND CHRISTOPHER T. WOODW ARD
Proof. (15) is a special case of Lemma 2.4.2. (16) is the derivative of (15) wit h
respect to cos lcd. We start with squaring (15):
(17) |G+(τ )| sin2 lab = |G+(τ (d))||G+(τ (c))| sin2 θab.
Taking the derivative of the left hand side gives
d|G+(τ )|
d cos lcd
sin2 lab.
The derivative of the right hand side is
|G+(τ (d))||G+(τ (c))|2 sin θab cos θab
dθab
d cos lcd
.
Substituting (15) in (17), one obtains
(18) |G+(τ (d))|1/2|G+(τ (c))|1/22 cos θab|G+(τ )|1/2 sin lab
dθab
d cos lcd
.
We compute
dθab
d cos lcd
= dθab
dlcd
dlcd
d cos lcd
= −
(sin lab sin lcd
|G+(τ )|1/2
)( −1
sin lcd
)
.
Substitute this derivative in the equation (18), we get
2π|G+(τ (d))|1/2|G+(τ (c))|1/2 cos θab sin2 lab.
Thus, the derivative of the whole equation is
d|G+(τ )|
d cos lcd
= 2|G+(τ (d))|1/2|G+(τ (c))|1/2 cos θab,
as required. □
We remark that
d|G+(τ )|
d cos lcd
= −2
⏐⏐⏐⏐⏐⏐
1 cos( lab) cos( lad)
cos(lab) 1 cos( lbd)
cos(lac) cos( lbc) cos( lcd)
⏐⏐⏐⏐⏐⏐
.
