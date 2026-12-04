---
doc_id: arxiv-math-0305113v3
doc_title: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-6
source_pdf: arxiv-math-0305113v3.pdf
source_sha256: 7b42bc025aa8212e
toc_source: outline
doc_brief: "6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA — W e relate the semiclassical asymptotics of the 6 j symbols for the quantized enveloping algebra Uq(sl2) at q a root of unity (resp."
---
Let r > 2 be an integer, q = exp(πi/r) and Uq(sl2) the quantized enveloping
algebra for the Lie algebra sl2. The category of ﬁnite dimensional representa-
tions of Uq(sl2) has a semisimple subquotient F (Uq(sl2)) called the fusion cat-
egory [4, Section 3.3]. The isomorphism classes of simple objects in F (Uq(sl2))
have canonical representatives Vj labelled by half-integers j ∈ [0, (r − 2)/2]. Given
j1, j2 ∈ [0, (r − 2)/2] ∩ Z/2, the tensor product Vj1 ⊗ Vj2 is isomorphic to the direct
sum of objects Vj3 where the sum is over j3 satisfying the quantum Clebsch-Gordan
inequalities
(1) max( j1 − j2, j2 − j1) ≤ j3 ≤ min(j1 + j2, r − 2 − j1 − j2)
and the parity condition j1 + j2 + j3 ∈ Z. Geometrically, the condition (1) means
that there exists a triangle in the unit sphere with edge lengths ja(r − 2)/2π, a =
1, 2, 3. Generalizations of these inequalities to Lie algebras of higher rank are de-
scribed in [1],[7],[6],[37].
This paper concerns a generalization of this relationship in a diﬀerent direc-
tion, namely from triangles to tetrahedra. The quantum 6j symbol is a function of
a 6-tuple jab, 1 ≤ a ≤ b ≤ 4, deﬁned as follows: Since the tensor product of simple
modules is multiplicity-free there is a projective basis for Hom Uq(sl2)(Vj14 , Vj12 ⊗
Vj23 ⊗Vj34 ) associated to each way of parenthesizing, parameterized by half -integers
j13 resp. j24. The 6 j symbols
{ j12 j23 j13
j34 j14 j24
}
are the coeﬃcients in the change
of basis matrix. 6 j symbols for q = 1 were introduced as a tool in atomic spec-
troscopy by Racah [33], and then studied mathematically by Wigner [42 ]. 6 j sym-
bols for Uq(sl2) were introduced by Kirillov and Reshetikhin [22], who used them
to generalize the Jones knot invariant. Turaev and Viro used them t o deﬁne three-
manifold invariants [39], or what physicists call quantum gravity with c osmological
Partially supported by NSF grant DMS0093647 .
1
2 YUKA U. TAYLOR AND CHRISTOPHER T. WOODW ARD
constant [5]. Roughly speaking these invariants are obtained by com binatorial in-
tegration of a product of 6 j symbols: for the Turaev-Viro invariant, a 6 j symbol
is attached to each tetrahedron in a triangulation, while in the Jones invariant a
6j symbol is attached to each crossing. Various outstanding conjec tures concern
the asymptotics of these invariants: The Witten conjecture relat es the asymptotics
of the Turaev-Viro invariant (the norm-square of the Reshetikhin -Turaev invari-
ant) with Chern-Simons invariants of ﬂat SO(4) bundles [14] while the volume
conjecture of Murakami-Murakami relates the asymptotics of th e colored Jones
polynomial with the hyperbolic volume of the knot complement [30]. A na tural
approach to these conjectures is to show that non-Euclidean geo metry appears in
the asymptotics of the 6 j symbol; we will show that this is indeed the case.
The connection of the 6 j symbols to geometry arises as follows. By a theorem
of Finkelberg [13], F (Uq(sl2)) is isomorphic to the tensor category of level r − 2
representations of the aﬃne Lie algebra ˆsl2. The product for the latter category
uses as its deﬁnition the space of genus zero conformal blocks for Wess-Zumino-
Witten (WZW) conformal ﬁeld theory. A picture is perhaps the best way of getting
across the idea of the role the quantum 6 j symbols play in WZW:
(2)
j12 j23 j34
j24
j14
=
∑
j13
{ j12 j23 j13
j34 j14 j24
}
j12 j23 j34
j13
j14
.
The vector space of conformal blocks is isomorphic to the space of holomorphic
sections of the determinant line bundle on the moduli space of ﬂat SU (2)-bundles,
see Pauly [31]. The 6 j symbol is equal to the Hermitian pairing between two
holomorphic sections. According to geometric quantization, the se ctions should be
interpreted as quantum 1-mechanical states, and one should try to show that in the
semiclassical limit the states concentrate to Lagrangian submanifo lds. Assuming
this holds, the leading term in the asymptotics of the pairing is a sum ov er intersec-
tion points of the Lagrangians, involving Poisson brackets of the fu nctions deﬁning
the Lagrangians and the pairing between the sections in the ﬁber of the determi-
nant line bundle, see Borthwick-Paul-Uribe [9]. The particular case of interest is the
moduli space of ﬂat SU (2) bundles on the four-holed two-sphere, with holonomies
around the four boundary components ﬁxed by the labels j12, j23, j34, j14. The
Lagrangians consists of ﬂat bundles for which the holonomy around the interme-
diate circle correspond to j13, j24 respectively, as in (2). Using the diﬀeomorphism
SU (2) → S3, the intersection points correspond to spherical tetrahedra wit h edge
lengths lab := πjab/(r − 2). The Poisson bracket turns out to be the determinant
1In this subject the term quantum is used rather confusingly in two senses: q ⁄= 1 and ℏ ⁄= 0.
From our point of view, − ln(q)2 describes the curvature or, in physics language, the cosmol ogical
constant. The true quantum parameter is ℏ, which appears in the guise of 1 /k where quantum
states are sections of the k-th tensor power of the determinant bundle.
6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA 3
l12
l23
l34l14
l13
l24
Figure 1. The spherical tetrahedon τ
of the Gram matrix of the tetrahedron, and the phase shift is the a rea of a holo-
morphic disk in the moduli space which can be computed using Schl¨ aﬂi’s formula.
These ideas lead to the conjecture that if τ is non-degenerate then
(3)
{
kj12 kj23 kj13
kj34 kj14 kj24
}
q=exp(πi/r(k))
∼ 2π cos(φ(k) + π/4)
r(k)3/2 det(cos(lab))1/4
as k → ∞ where r(k) = k(r − 2) + 2,
φ(k) = r(k)
2π
(∑
a<b
θab(k)lab(k) − 2 Vol(τ (k))
)
τ (k) is the spherical tetrahedron with edge lengths
lab(k) = 2 π kjab + 1
2
r(k) ,
and θab(k) are its exterior dihedral angles. The formula (3) generalizes one f or
the case q = 1 given by the physicists Wigner [42], Ponzano and Regge [32], and
proved by J. Roberts [34], see also [11],[41]. The numerator of the for mula was
conjectured by Mizoguchi and Tada [27]. See also Roberts’ discuss ion [35].
Our proof of (3) is not based on the above ideas. Instead, we show (following
Schulten-Gordon [36] and [27]) that both sides satisfy a second ord er diﬀerence
equation as one label is varied. It follows that each side is a linear comb ination of
the two linearly independent solutions to the equation. Taking the Eu clidean limit
and applying Roberts’ theorem [34] shows equality of the coeﬃcient s. This method,
while less geometric, has the advantage that it works for non-integ ral r and gives
a formula for degenerate tetrahedra with non-degenerate face s. In fact there are
seven diﬀerent cases depending on the type of degeneracy of the tetrahedron τ ;
these are pictured in Figure 2. The second column, titled Maslov diagr am, shows
the geometry of the relevant Lagrangian submanifolds (or, for th e more degenerate
cases, isotropic submanifolds). The possible degenerations in the t able are
(a) → (b) → (c) → ((d) or ( e)) → (f ) → (g).
We refer to case (a) as the non-degenerate case, and case (b) a s the tangent case.
There is an overlap between cases (d) and (e), when the vertices a re colinear but
4 YUKA U. TAYLOR AND CHRISTOPHER T. WOODW ARD
Tetrahedron Maslov Diagram
−3/2
−5/4?
−4/3
−1
−1/2
0
−1
Power of kCase
(a)
(b)
(c)
(d)
(e)
(f)
(g)
Figure 2. Seven types of tetrahedra and the corresponding Lagrangians
l23 = 0; perhaps cases (d) and (e) should not really be considered sepa rate. We
managed to cover them almost completely. The exception is the case (c) that
exactly one face is degenerate: although one can compute the asy mptotics, we
did not ﬁnd a simple formula or manage to construct non-trivial case s where the
conﬁguration occurs. We also failed to cover the eighth “classically f orbidden”
case that the tetrahedron does not exist, where one expects (a nd numerically
experiments show) exponential decay of the 6 j symbols. The main theorem (case
(c) is intentionally missing) follows:
Theorem 1.0.1. Let r > 2, j12, . . . , j34 ∈ [0, (r − 2)/2] ∩ Z/2 and
s(k) :=
{
kj12 kj23 kj13
kj34 kj14 kj24
}
q=exp(πi/r(k))
.
(a) If τ exists and is non-degenerate, then
s(k) ∼ 2π cos(φ(k) + π/4)
r(k)3/2 det(cos(lab))1/4 .
6j SYMBOLS FOR Uq(sl2) AND NON-EUCLIDEAN TETRAHEDRA 5
(b) If τ exists, is degenerate and all faces are non-degenerate then
s(k) ∼ r(k)− 4
3 2
2
3 3− 1
3 π4/3Γ
(2
3
)−1 cos(k∑ θabjab)
(A1A2A3A4)1/6
where Aa = det(cos( lbc)b,c⁄=a)1/2 and cos(k∑ θabjab) = ±1 is a sign de-
pending on the sum of the jab’s for which θab = π.
(d) If τ exists and has exactly one edge length, say lab vanishing, then
s(k) ∼ (−1)k(jbc+jcd+jbd)πr(k)−1(sin(lac) sin(lbd))−1/2.
Note that τ need not have any non-degenerate faces.
(e) If τ exists, all faces are degenerate, the vertices lie on a geode sic of length
at most π in order a, b, c, d and the edge lengths lac, lbd are non-vanishing,
then
s(k) ∼ (−1)2kjad πr(k)−1(sin(lac) sin(lbd))−1/2.
Note the edge length lbc may vanish.
(f) If τ exists, all faces are degenerate, either
(i) all non-zero edge lengths are equal and less than π, or
(ii) one edge length is zero and the opposite edge length is π
and lab ∈ (0, π) then
s(k) ∼ (−1)2kjab π1/2r(k)−1/2 sin(lab)−1/2.
(g) If τ exists, but all edge lengths are 0 or π then s(k) = 1 .
Some of these formulas hold for slightly more general sequences of labels,
see Theorems 4.5.2,5.0.4 below. Most of the results were checked num erically. In
Figure 3 we show a numerical comparison generated by Maple betwee n the 6 j
symbols and the asymptotic formula Theorem 1.0.1 (a) for the seque nce of 6 j
symbols
{
40 48 50
52 54 j
}
as j varies from 0 to 108, with r = 200. 2 The phase
function φ was computed by numerical integration, using Schl¨ aﬂi’s formula 2.4.1
(m). The amplitudes ±2πr(k)− 3
2 det(cos(lab))− 1
4 are also shown , as well as the
functions from case (b) of the main theorem governing the degene rate limits .
An outline of the paper is as follows. Section 2 contains background. The
conjecture on the geometry of conformal blocks in the semiclassic al limit is ex-
plained in Section 3. Sections 4 to 7 contain a proof of the main theore m. Section
8 contains a short discussion of the classically forbidden case. The r esults for the
hyperbolic case, that is, the case q real and positive, are stated without proof in
Section 9. Various questions we were not able to resolve are listed in S ection 10.
Acknowledgements The project was suggested by J. Roberts at the end of
[34], and we thank him for his encouragement. Discussions with L. Roz ansky, F.
Luo, I. Korepanov, M. Leingang, M. McDuﬀee and I. Rivin were also h elpful. The
reference [36] and the idea of using recursion to prove the formula s were pointed
out to us by N. Reshetikhin. Related work on the asymptotics of Tur aev-Viro
2For the purposes of Maple, dominant weights were labelled by non-negative integers.
6 YUKA U. TAYLOR AND CHRISTOPHER T. WOODW ARD
0.02
100
0.01
80
0
-0.01
60
-0.02
40200
Figure 3. Quantum 6 j symbols versus the asymptotic formulas
has been carried out by Frohman and Kania-Bartoszynska [15] and J. Murakami,
unpublished.
