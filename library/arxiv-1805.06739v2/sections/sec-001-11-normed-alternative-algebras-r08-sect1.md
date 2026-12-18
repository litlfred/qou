---
doc_id: arxiv-1805.06739v2
doc_title: "Octonions, exceptional Jordan algebra, and the role of the group F4 in particle physics 1"
section_id: sec-001-11-normed-alternative-algebras-r08-sect1
section_title: "Normed alternative algebras (R08 Sect.1)"
section_number: 1.1
pages: 3-7
source_pdf: arxiv-1805.06739v2.pdf
source_sha256: 7201a60bfd1117dc
toc_source: outline
---
A composition (or Hurwitz) algebra A is a vector space over a ﬁeld K =
(R, C, . . . ) equipped with a bilinear (not necessarily associative) product xy
with a unit 1 (1x = x1 = x) and a nondegenarate quadratic form N(x), the
2For related attempts to provide an algebraic counterpart of the Standard Model of
particle physics see [D04, D10, D14, CGKK, F16, S18, F18] and references therein.
2
norm, satisfying
N(xy) = N(x)N(y),
N(λx) = λ2N(x) for x ∈A, λ ∈K.
(1.1)
The norm allows to deﬁne by polarization a symmetric bilinear form < x, y >
setting:
2 < x, y >= N(x + y) −N(x) −N(y)(= 2 < y, x >).
(1.2)
(Nondegeneracy of N means that if < x, y >= 0 for all y ∈A then x = 0.)
By repeated polarization of the identity < xy, xy >=< x, x >< y, y > one
obtains
< ab, ac >= N(a) < b, c >=< ba, ca >
(1.3)
< ac, bd > + < ad, bc >= 2 < a, b >< c, d > .
(1.4)
Setting in (1.4) a = c = x, b = 1, d = y and using (1.3) we ﬁnd:
< x2 + N(x)1 −t(x)x, y >= 0,
where t(x) := 2 < x, 1 > is by deﬁnition the trace, or, using the non-
degeneracy of the form <, >,
x2 −t(x)x + N(x)1 = 0,
t(x) = 2 < x, 1 > .
(1.5)
Thus every x ∈A satisﬁes a quadratic relation with coeﬃcients the trace
t(x) and the norm N(x) (a linear and a quadratic scalar functions) taking
values in K.
The trace functional (1.5) allows to introduce Cayley conjugation,
x →x∗= t(x) −x,
t(x) = t(x)1 ∈A
(1.6)
an important tool in the study of composition algebras. It is an (orthogonal)
reﬂection (< x∗, y∗>=< x, y >) that leaves the scalars K1 invariant (in fact,
t(λ1) = 2λ implying (λ1)∗= λ1 for λ ∈K). It is also an involution and an
antihomomorphism:
(x∗)∗= x,
(xy)∗= y∗x∗.
(1.7)
3
Furthermore Eqs.(1.5) and (1.6 ) allow to express the trace and the norm as
a sum and a product of x and x∗:
t(x) = x + x∗,
N(x) = xx∗= x∗x = N(x∗).
The relation (1.4) allows to deduce
< ax, y >=< x, a∗y >,
< xa, y >=< x, ya∗> .
(1.8)
From these identities it follows < ab, 1 >=< a, b∗>=< ba, 1 >, hence, the
trace is commutative:
t(ab) =< b, a∗>=< a, b∗>= t(ba).
(1.9)
Similarly, one proves that t is associative and symmetric under cyclic permu-
tations.
t((ab)c) = t(a(bc)) =: t(abc) = t(cab) = t(bca).
(1.10)
Moreover, using the quadratic relation (1.5) and the above properties of the
trace one proves the identities that deﬁne an alternative algebra:
x2y = x(xy),
yx2 = (yx)x
(1.11)
(see Sect.1 of [R08] for details). The conditions (1.11) guarantee that the
associator
[x, y, z] = (xy)z −x(yz)
(1.12)
changes sign under odd permutations (and is hence preserved by even, cyclic,
permutations). This implies, in particular, the ﬂexibility conditions.
(xy)x = x(yx).
(1.13)
An unital alternative algebra with an involution x →x∗satisfying (1.7)
is a composition algebra if the norm N and the trace t deﬁned by (1.9) are
scalars (i.e. belong to K(= K1)) and the norm is non-degenerate.
Given a ﬁnite dimensional composition algebra A Cayley and Dickson
have proposed a procedure to construct another composition algebra A′ with
twice the dimension of A. Each element x of A′ is written in the form
x = a + eb, a, b ∈A
(1.14)
4
where e is a new "imaginary unit" such that
e2 = −µ, µ ∈{1, −1} (µ2 = 1).
(1.15)
Thus A appears as a subalgebra of A′. The product of two elements x =
a + eb, y = c + ed of A′ is deﬁned as
xy = ac −µdb + e(ad + cb)
(1.16)
where a →a is the Cayley congugation in A. (The order of the factors
becomes important, when the product in A is noncommutative.) The Cayley
conjugation x →x∗and the norm N(x) in A′ are deﬁned by:
x∗= (a + eb)∗= a + be∗= a −be = a −eb
N(x) = xx∗= aa + µbb = x∗x.
(1.17)
Let us illustrate the meaning of (1.16) and (1.17) in the ﬁrst simplest
cases.
For A = R , a = a, Eq.(1.16) coincides with the deﬁnition of complex
numbers for µ = 1 (e = i) and deﬁnes the split complex numbers for µ = −1.
Taking next A = C and µ = 1 we can identify A′ with a 2 × 2 matrix
representations setting
a = a0 + e1a1 = a0 + iσ3a1 =
 a
0
0
a

(a = a0 + ia1)
(1.18)
x = a + eb, e =
 0
−1
1
0

⇒x =

a
−b
b
a

, b = b0 + e1b1.
Anticipating Baez Fano plane [B] notation for the octonion imaginary units
(see Appendix A) we shall set e = e4,
e4e1 = e2 (= iσ1).
It is then easily checked that the multiplication law (1.16) reproduces the
standard matrix multiplication, the Cayley conjugation x →x∗coincides
with the hermitian conjugation of matrices, while the norm N(x) in A′ is
given by the determinant:
H = {x ∈C[2]; xx∗= det x(≥0)}.
(1.19)
5
Similarly, starting with the split complex numbers, we can write
as = a0 + ˜e1a1, ˜e1 = σ3 ⇆as =
 as
0
0
as

(as = a0 + a1, as = a0 −a1).
and choosing the same e as above we can identify the split quaternions Hs
with real 2 × 2 matrices:
Hs = {x =

as
−bs
bs
as

∈R[2], x∗=

as
bs
−bs
as

, xx∗= det x} (1.20)
its norm having signature (2, 2).
The next step in Cayley-Dickson construction gives the octonions, which
have a nonassociative (but alternative) multiplication and thus do not have
matrix realization.
