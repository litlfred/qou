---
doc_id: arxiv-1706.08520
doc_title: "Operator bases, S-matrices, and their partition functions"
section_id: sec-018-pages-91-95
section_title: "pages 91-95"
pages: 91-95
source_file: JHEP102017199.pdf.txt
source_sha256: ac22c2d0e3ec11f1
toc_source: none (split by page, agent manual ingest)
text_source: supplied-text
doc_brief: "Operator bases, S-matrices, and their partition functions — 19 sections: pages 1-5; pages 6-10; pages 11-15"
---
= V (x1 + x
−1
1
, . . . , xr + x
−1
r
), (A.8)
where V (y1, . . . , yr) is the Vandermonde determinant
V (y1, . . . , yr) = Y
1≤i<j≤r
(yi − yj ). (A.9)
Using yi − yj = xi

1 − x
−1
i
xj


1 − x
−1
i
x
−1
j

, one gets
A
SO(2r)
ρ = x
r−1
1
x
r−2
2
. . . xr−1
Y
1≤i<j≤r

1 − x
−1
i
x
−1
j
1 − x
−1
i
xj

, (A.10)
which manifestly agrees with eq. (A.4). Putting it all together, the character for an irreducible representation of SO(2r) labeled by l is given by
χ
(2r)
l
(x) =
1
2

detx
λj
i + x
−λj
i

+ detx
λj
i − x
−λj
i


V (x1 + x
−1
1
, . . . , xr + x
−1
r )
, (A.11)
with λj = ρj + lj = r − j + lj .
– 76 –

JHEP10(2017)199
For odd dimensions, d = 2r + 1, the Weyl group consists of permutations together
with any number of sign flips: WSO(2r+1) = Sr n Z
r
2
. The half-sum on positive roots is
ρ = (r −
1
2
, r −
3
2
, . . . ,
1
2
). Following a similar procedure to the above, we get [91]
A
SO(2r+1)
ρ+l = det
x
λj
i − x
−λj
i

, (A.12)
where λ = ρ + l so that λj = r − j +
1
2 + lj . When specifying to l = (0, · · · , 0), we get
A
SO(2r+1)
ρ = V (x1 + x
−1
1
, . . . , xr + x
−1
r
)

x
1
2
1 − x
− 1
2
1

. . . x
1
2
r − x
− 1
2
r

(A.13)
Combining it all together, the character is given by
χ
(2r+1)
l
(x) = det
x
λj
i − x
−λj
i

V (x1 + x
−1
1
, . . . , xr + x
−1
r )
Qr
i=1 
x
1
2
i − x
− 1
2
i
, (A.14)
with λj = r − j +
1
2 + lj .
Explicit formulas for certain representations. For reference, here we record the
specific characters of SO(d) irreps that are either utilized frequently in this work or may
be useful for Hilbert series calculations.
The character of the vector representation, l = (1, 0, . . . , 0), in even and odd dimensions is
χ
(2r)
(1,0,...,0)(x) = Xr
i=1

xi +
1
xi

, (A.15a)
χ
(2r+1)
(1,0,...,0)(x) = 1 +Xr
i=1

xi +
1
xi

. (A.15b)
The properties of spinors depends on d mod 8. In odd dimensions, spinors are either
real or pseudo-real; therefore, the characters of spinors in odd dimensions are always selfconjugate. The d = 3, 5, 7, and 9 spin 1/2 characters are
d = 3 : χ
(3)
(
1
2
)
=
√
x + c.c.,
d = 5 : χ
(5)
(
1
2
,
1
2
)
=
√
x1x2 +
rx1
x2
+ c.c.,
d = 7 : χ
(7)
(
1
2
,
1
2
,
1
2
)
=
√
x1x2x3 +
rx1x2
x3
+
rx1x3
x2
+
rx2x3
x1
+ c.c.,
d = 9 : χ
(9)
(
1
2
,
1
2
,
1
2
,
1
2
)
=
√
x1x2x3x4 +
rx1x2x3
x4
+
rx1x2x4
x3
+
rx1x3x4
x2
+
rx2x3x4
x1
+
rx1x2
x3x4
+
rx1x3
x2x4
+
rx1x4
x2x3
+ c.c.,
(A.16)
where + c.c. means + complex conjugate, x
∗
i = x
−1
i
. In even dimensions, spinors are chiral.
These spinors may be real, pseudo-real, or complex. They are complex in d = 2 mod 8
– 77 –

JHEP10(2017)199
and d = 6 mod 8 (i.e. d = 2 mod 4); in this case the characters for the chiral spinors are
conjugate: χ
(4k+2)
(l1,...,−l2k+1) =

χ
(4k+2)
(l1,...,l2k+1)
∗
. In d = 4 mod 8 spinors are pseudo-real, while
they are real in d = 8 mod 8; in both cases, the characters for the chiral representations
are self-conjugate: χ
(4k+4)
(l1,...,±l2k+2) =

χ
(4k+4)
(l1,...,±l2k+2)
∗
. One readily sees these properties in
the equation below, which gives the characters for spinors in d = 2, 4, 6, and 8:
d = 2 :
χ
(2)
(
1
2
)
=
√
x
χ
(2)
(− 1
2
)
=
1
√
x
d = 4 :
χ
(4)
(
1
2
,
1
2
)
=
√
x1x2 + c.c.
χ
(4)
(
1
2
,− 1
2
)
=
rx1
x2
+ c.c.
d = 6 :
χ
(6)
(
1
2
,
1
2
,
1
2
)
=
√
x1x2x3 +
r x1
x2x3
+
r x2
x1x3
+
r x3
x1x2
χ
(6)
(
1
2
,
1
2
,− 1
2
)
=
1
√
x1x2x3
+
rx2x3
x1
+
rx1x3
x2
+
rx1x2
x3
d = 8 :
χ
(8)
(
1
2
,
1
2
,
1
2
,
1
2
)
=
√
x1x2x3x4 +
rx1x2
x3x4
+
rx1x3
x2x4
+
rx1x4
x2x3
+ c.c.
χ
(8)
(
1
2
,
1
2
,
1
2
,− 1
2
)
=
r x1
x2x3x4
+
r x2
x1x3x4
+
r x3
x1x2x4
+
r x4
x1x2x3
+ c.c.
(A.17)
As a side comment we remind the reader that if we include fermions we are actually working
with the covering group Spin(d) of SO(d). Computations in this paper frequently involve
integrating over the group using contour integrals; as discussed at the end of section 3.3,
we need to make sure to do this properly for the covering group. In practice, this is simply
achieved by sending xi → x
2
i
, so that all the square roots in the above characters disappear.
Finally, we mention that the fundamental weights in the orthonormal basis have
highest weight vectors l = (1, 0, . . . , 0), (1, 1, 0, . . . , 0), (1, 1, 1, 0, . . . , 0), etc. They correspond to the vector and anti-symmetric representations. For even d, the d
2
-forms have
l = (1, 1, 1, . . . , ±1).
Character formulae for SU(r+1) and Sp(2r). We reproduce results found in e.g. [91]
for character formulae in the orthogonal basis for the remaining classical groups.
The character for the representation of SU(r + 1) with highest weight vector
l = (l1, . . . , lr) can be written as a ratio determinants of (r + 1) × (r + 1) matrices,
χ
SU(r+1)
l
(x) =
det hx
li+r+1−i
j
i
det hx
r+1−i
j
i , (A.18)
where l = (l1, . . . , lr, 0), and xr+1 =
Qr
i=1 x
−1
i
. Leaving xr+1 independent, this is the
character formula for U(r + 1) and is a Schur polynomial.
– 78 –

JHEP10(2017)199
The character for a representation of Sp(2r) with highest weight vector l = (l1, . . . , lr)
can be written as a ratio of determinants of r × r matrices,
χ
Sp(2r)
l
(x) =
det hx
(li+r+1−i)
j − x
−(li+r+1−i)
j
i
det hx
(r+1−i)
j − x
−(r+1−i)
j
i . (A.19)
B Weyl integration formula
In this appendix we explain the Weyl integration formula, focusing especially on how the
factor |W|
−1 Q
α∈rt(G)
(1 − x
α) in eq. (3.26) appears. The Weyl integration formula is
covered in many group theory texts; chapter IV of [92] gives a very thorough explanation.
We hope to summarize and pseudo-derive some of the main features in a way that is more
easily read by physicists. After doing this, we then explain how, for the cases that interest
us, the usual Weyl integration formula essentially calculates the same thing |W| times; we
can remove this redundancy, which can significantly ease computations. Finally, we record
the Haar measures, when restricted to the torus, for the classical groups SU(N), SO(N),
and Sp(2N).
Let G be a compact, connected Lie group with dim(G) = n and rank(G) = r. It is a
fact, which we will not prove, that every element g ∈ G can be conjugated into a maximal
torus T ⊂ G, i.e. g can be diagonalized by another group element: h
−1
gh ∈ T.
In fact, g is conjugate to multiple elements in T. The different elements are basically
related by permutations of the eigenvalues of g. The discrete subgroup in G which carries
out these permutations is called the Weyl group W.
45 Thus, g is conjugate to |W| elements
in T, where |W| is the order of the Weyl group (the number of elements in W). For example,
for G = SU(N) the Weyl group is the permutation group SN with |SN | = N!.
Let f be a function on the group. We consider averaging over this function,
Z
G
dµ(g) f(g),
where dµ is the Haar measure on G normalized as R
G
dµ = 1. We will elaborate on this
measure below. Since every g ∈ G can be written as g = hth−1, for t ∈ T and h ∈ G/T,
we can rewrite the above integral to be over T and G/T,
Z
G
dµ(g) f(g) ∝
Z
T
dµ(t)
Z
G/T
dµ(h) (Jacobian)f(hth−1), (B.1)
where there is a Jacobian factor from using g = hth−1 and switching domains of integration
from G to G/T × T. The proportionality constant is fixed by noting that the mapping
45Precisely, let N(T) be the normalizer of T in G,
N(T) = {g ∈ G | gT g−1 ∈ T},
i.e. N(T) consists of all group elements which, acting by conjugation, leave elements of the torus within the
torus. Obviously, N(T) contains T since the torus acts trivially on itself (as all elements of T commute).
The elements which act non-trivially make up the Weyl group, i.e. W = N(T)/T. As is obvious by the
definition, the elements of W belong to G/T.
– 79 –

JHEP10(2017)199
G/T × T → G, (h, t) 7→ hth−1 ∈ G covers G |W| times. Below we will explicitly compute
the Jacobian. Upon doing so, we arrive at the Weyl integration formula,
Z
G
dµ(g) f(g) = 1
|W|
Z
T
dµ(t) det(1 − Adt)|g/t
Z
G/T
dµ(h) f(hth−1). (B.2)
In the Jacobian Ad is the adjoint map, which acts on the Lie algebra g by Adt(g)=tgt
−1
.
Note that the determinant is restricted to the g/t subspace, where t is the Cartan
subalgebra.46
The Weyl integration formula is particularly useful when f is a class function, so that
f(hth−1) = f(t). In this case, the integral over G/H is trivial and we have
Z
G
dµ(g) f(g) = 1
|W|
Z
T
dµ(t) det(1 − Adt)|
g/t
f(t). (B.3)
As T = U(1)r, the measure of the torus is simply
Z
T
dµ(t) = Z 2π
0
Yr
i=1
dθi =
I
|xi|=1
Yr
i=1
dxi
2πixi
. (B.4)
The determinant is equal to the product over the roots of G, det(1 − Adt)|g/t =
Πα∈rt(G)(1−x
α), so that the above coincides with the expression given in eq. (3.26).
Let us now compute the Jacobian from the change of variables g = hth−1. First, it
is helpful to recall some facts about the Haar measure, which is the unique left and right
invariant measure on G. It can be constructed from the Maurer-Cartan forms
iω ≡ g
−1
dg ≡ δg .
Note that ω = ω
AtA is valued in the Lie algebra g, where tA are the generators of g.
The metric
ds2 = Trδg δg−1

,
where δg−1 = dg−1g, is invariant under left and right multiplication and therefore provides
an invariant measure on the group.47 From 0 = d(g
−1
g) we have δg−1 = −δg, so that the
metric is
ds2 = −Trδg δg= δ
ABωAωB, (B.5)
where we have normalized the generators as Tr(t
AtB) = δAB. Just as the invariant volume
on a metric space ds2 = ηµνdxµdxνis p|det η|d
nx, we have the invariant volume on
the group
dµG = d
nω = ω1 ∧ · · · ∧ ωn =
1
n!
A1...An ω
A1 ∧ · · · ∧ ωAn
.
With the explicit parameterization of the measure on G by δg it is straightforward to
find the induced measure on G/T × T when we change variables to g = hth−1. We rewrite
the measure as
ds2 = Trδg δg−1

= Trdg dg−1

= Trh
−1
dgh h−1dg−1h

.
46In plainer language, this is the determinant in the adjoint representation with zero’s omitted.
47δg is invariant under left multiplication, g → g0
g: δg → δg, while it is conjugated under right multiplication, g → gg0
: δg → g
0−1
δgg0. The trace ensures invariance under both left and right multiplication.
– 80 –

JHEP10(2017)199
Inserting g = hth−1 we have
h
−1
dg h = h
−1

dh t h−1 + h dt h−1 + h t dh−1

h
= δh t + t δh−1 + dt
= [δh, t] + dt,
where we defined δh ≡ h
−1dh and used δh−1 = −δh in the last line. Similarly,
h
−1
δg−1 h = [δh, t−1] + dt−1,
so that
ds2 = Tr[δh, t][δh, t−1]

+ Trdt dt−1

+ Tr[δh, t]dt−1

+ Trdt[δh, t−1]

. (B.6)
Consider the commutator
[δh, t] = δh − t δh t−1

t .
While δh ∈ g, the subtraction δh − t δh t−1is valued in g/t. This means the third trace
in (B.6) vanishes since t dt−1 ∈ t. Similarly, Tr[δh, t−1]dt= 0.
We write
δh − t δh t−1 = [1 − Adt](δh),
where Adt(δh) = t δh t−1is the adjoint action on the Lie algebra. Then the metric is
given by
ds2 = Trh[1 − Adt](δh) [1 − Adt](δh−1)
i
+ Trhδt δt−1
i
, (B.7)
where δt ≡ t
−1dt. Since δt ∈ t while [1 − Adt
](δh) ∈ g/t, we have achieved a parameterization of the algebra as the direct sum g = t ⊕ g/t. In matrix form the metric reads,
ηAB =
 
[1 − Adt]
2
1
!
,
and hence
p
|det η| = det(1 − Adt)|g/t, (B.8)
where the determinant is restricted to the g/t subspace.
With this Jacobian factor, we arrive at the Weyl integration formula
Z
G
dµ(g) f(g) = 1
|W|
Z
T
dµ(t) det(1 − Adt)|g/t
Z
G/T
dµ(h) f(hth−1),
where we recall that the |W|
−1
factor arises because the map G/T × T → G: (h, t) 7→ hth−1
is a |W|-fold covering of G. The Jacobian factor is the determinant in the adjoint representation, restricted to the g/t subspace. This means it is picking up the roots of G,
so that
det(1 − Adt)|g/t =
Y
α∈rt(G)
(1 − x
α
), (B.9)
where the product is over the roots of G. Upon inserting this for the Weyl integration
formula when f(g) is a class function, eq. (B.3), we arrive at the formula quoted in the
main text.
– 81 –

JHEP10(2017)199
B.1 A simplification when f(g) is Weyl invariant
Let us assume that the function we integrate over is Weyl invariant: f(h
−1
gh) = f(g) for
h ∈ W ⊂ G/T. In this case the Weyl integration formula is, in some sense, redundant:
since the G/T × T → G map is a |W|-fold covering of G, with each covering related by a
Weyl transformation, we are picking up the same contribution |W| times. To only pick up
the contribution once, we can replace
1
|W|
Y
α∈rt(G)
(1 − x
α
) →
Y
α∈rt+(G)
(1 − x
α
) (B.10)
in the Weyl integration formula. Note that the product on the right hand side is over only
the positive roots.
The key to proving the above replacement is to take the Jacobian factor,
Q
α∈rt(G)
(1 − x
α) = Q
α∈rt+(G)
(1 − x
α)(1 − x−α), and show that it is equal to a sum over
Weyl transformations of Q
α∈rt+(G)
(1 − x
α),48
Y
α∈rt+(G)
(1 − x
α
)(1 − x
−α
) = X
w∈W
Y
α∈rt+(G)
(1 − x
w(α)
).
If f(g) is Weyl invariant, then for each term in the sum above we can perform the inverse
Weyl transformation so that we end up with |W| copies of Q
α∈rt+(G)
(1 − x
α).
Note that all class-functions are Weyl invariant; in particular, characters obey this
property. Therefore, for all computations described in the main text we can do this replacement. Explicitly, if the function we integrate over is Weyl invariant, we can take the
Haar measures to be
Z
dµG =
I
|xi|=1 "Yr
i=1
dxi
2πixi
# Y
α∈rt+(G)

1 − x
α

. (B.11)
This simplification can significantly ease computations, especially for large rank groups
(on a computer, it essentially reduces computation time by a factor of |W|, which grows
factorially with the rank of the group).
48To show this, use the Weyl denominator formula (see appendix A) for the Q
α∈rt+(G)
(1 − x
−α
) factor:
Y
α∈rt+(G)
(1 − x
α
)(1 − x
−α
) = X
w∈W
x
−ρ
(−1)wx
w(ρ) Y
α∈rt+(G)
(1 − x
α
)
=
X
w∈W
x
w(ρ)
h
(−1)w Y
α∈rt+

x
− 1
2
α − x
1
2
α

i
=
X
w∈W
x
w(ρ) Y
α∈rt+(G)

x
− 1
2 w(α) − x
1
2 w(α)

=
X
w∈W
Y
α∈rt+(G)
(1 − x
w(α)
).
In the first line we used the Weyl denominator formula; in the second line we used the definition eq. (A.1)
that ρ is the half-sum of positive roots to bring x
−ρ
into the product; the third line follows from the action
of the Weyl group on the root system (algebraically, the Weyl group is generated by reflections of the simple
roots and it maps the root system into itself); to arrive at the fourth line we again used the definition of ρ
to bring a factor of x
−w(ρ)
out of the product.
– 82 –

JHEP10(2017)199
B.2 The measures for the classical Lie groups
The root systems for classical Lie groups are contained in any group theory textbook, so it
is very simple to write down the Haar measures when restricted to the torus. For reference,
we record these measures here. First we record them as the product over all roots (with
an overall |W|
−1
factor), and then as a product only over the positive roots (without the
|W|
−1
factor). We use that the measure on the torus, dµT , is as in eq. (B.4); we omit the
measure dµG/T below since it is never necessary for our analyses (since we only ever deal
with class functions).
When restricted to the torus, the group measure is given as the measure on the torus
times a product of the roots of the group.
Z
dµG =
1
|W|
I
|xi|=1
Yr
i=1
dxi
2πixi
Y
α∈rt(G)

1 − x
α

(B.12)
SU(r + 1). The Weyl group is Sr+1 and the measure is
dµSU(r+1) =
1
(r + 1)!
Yr
i=1
dxi
2πixi
Y
1≤i<j≤r+1

1 −
xi
xj
1 −
xj
xi

(B.13)
where xr+1 ≡
Yr
i=1
1
xi
.
SO(2r + 1). The Weyl group is Sr n Z
r
2
and the measure is
dµSO(2r+1) =
1
r!2r
Yr
i=1
dxi
2πixi
Yr
i=1

1 − xi

1 −
1
xi

×
Y
1≤i<j≤r

1 − xixj

1 −
xi
xj
1 −
1
xixj
1 −
xj
xi

(B.14)
Sp(2r). The Weyl group is Sr n Z
r
2
and the measure is
dµSp(2r) =
1
r!2r
Yr
i=1
dxi
2πixi
Yr
i=1

1 − x
2
i

1 −
1
x
2
i

×
Y
1≤i<j≤r

1 − xixj

1 −
xi
xj
1 −
1
xixj
1 −
xj
xi

(B.15)
SO(2r). The Weyl group is Sr n (Z
r
2
/Z2) and the measure is
dµSO(2r) =
1
r!2r−1
Yr
i=1
dxi
2πixi
×
Y
1≤i<j≤r

1 − xixj

1 −
xi
xj
1 −
1
xixj
1 −
xj
xi

(B.16)
– 83 –

JHEP10(2017)199
Restricting only to the positive roots, as in eq. (B.11), the measures for the classical
groups are
dµSU(r+1) =
Yr
i=1
dxi
2πixi
Y
1≤i<j≤r+1

1 −
xi
xj

, (B.17a)
dµSO(2r+1) =
Yr
i=1
dxi
2πixi
Yr
i=1

1 − xi
 Y
1≤i<j≤r

1 − xixj

1 −
xi
xj

, (B.17b)
dµSp(2r) =
Yr
i=1
dxi
2πixi
Yr
i=1

1 − x
2
i
 Y
1≤i<j≤r

1 − xixj

1 −
xi
xj

, (B.17c)
dµSO(2r) =
Yr
i=1
dxi
2πixi
Y
1≤i<j≤r

1 − xixj

1 −
xi
xj

, (B.17d)
where, as above, for SU(r + 1) we define xr+1 ≡
Qr
i=1 x
−1
i
.
C Parity
In this appendix, we show how to address parity in even dimensions d = 2r.
49 We start
in section C.1 by discussing the general irreducible representations (irreps) and characters
of O(2r) [47]. Parity acts as an outer automorphism of the Lie algebra so2r; we show in
section C.2 how the parity odd characters arise by folding so2r by the outer automorphism.
We also discuss two notions of folding which are not typically made clear in the literature.
In section C.3, we describe how to compute the Hilbert series when including parity as
a symmetry. A central result is a plethystic exponential formula for the determinant
[detl(1 − ag)]−1in an arbitrary representation l = (l1, . . . , lr), eq. (C.29). Finally, we give
two explicit computation examples in section C.4 — the real scalar field in d = 2r and the
gauge field in d = 4.
C.1 Representations and characters of O(2r)
We adopt the convention that the parity element P flips the last component of the vector, i.e. its representation matrix is ρ
(P) = diag(1, . . . , 1, −1). P does not commute
with generic rotations, and hence the orthogonal group O(2r) is a semidirect product of
its two subgroups SO(2r) and Z2 = {e,P}, i.e. O(2r) = SO(2r) n Z2. One can segment O(2r) by the cosets of its subgroup SO(2r), which yields two connected components
O(2r) = {O+(2r) ≡ SO(2r), O−(2r) ≡ SO(2r)P}. In other words, g− ∈ O−(2r) can be
taken in the form g− = g+P with g+ ∈ SO(2r).50
49In odd dimensions, parity is simpler to deal with since it can be taken to commute with rotations; the
relevant details were explained in section 4.3.
50We note that the results in this appendix apply for spinor representations as well. We will not be
careful to distinguish between O(2r) and its covering group P in(2r) (or the fact that there is a choice in
this covering). For the character theory required here, it is enough to take the Spin(2r) characters together
with the definition of parity as an outer-automorphism of the Lie algebra.
– 84 –

JHEP10(2017)199
The defining representation and the torus of the parity odd component. The
defining/vector representation matrix ρ(g−) for any parity odd element g− can be brought
to the form


 
c1 s1
−s1 c1
!
0 · · · 0 0
0
 
c2 s2
−s2 c2
!
· · · 0 0
.
.
.
.
.
.
.
.
.
.
.
.
.
.
.
0 0 · · · 
cr−1 sr−1
−sr−1 cr−1
!
0
0 0 · · · 0
 
1 0
0 −1
!


(C.1)
by an orthogonal transformation, i.e. by a group conjugation, where ci = cos θi, si = sin θi.
The corresponding eigenvalues are
x1, x−1
1
, x2, x−1
2
, . . . , xr−1, x−1
r−1
, +1, −1 , (C.2)
with xi = e
iθi
. An immediate consequence is that the character χ
−
l ≡ Trl
(g−) only depends
on these (r − 1) arguments, which we collectively denote by
x˜ ≡ (x1, . . . , xr−1). (C.3)
General irreps and characters. The irreps of O(2r) can be induced from the irreps of
its subgroup SO(2r) (e.g. [92]). Instead of following this standard technical procedure, let
us understand it in a more heuristic way.
Consider the SO(2r) representation space Rllabeled by l = (l1, . . . , lr). When lr 6= 0,
parity exchanges the two chiral spaces R(l1,...,lr−1,lr) and R(l1,...,lr−1,−lr), and hence the direct
sum of the two is an irrep of O(2r). In this case, the parity even character χ
+
l
is a sum of
the two SO(2r) characters, while the parity odd character χ
−
l
vanishes as its representation
matrix is off block diagonal.
When lr = 0, Rlitself forms an irrep of O(2r), with parity exchanging chiral subspaces
within Rl. We can assign an intrinsic parity to these representations — as an SO(2r)
representation, Rl actually induces two inequivalent irreps of O(2r), e.g. scalar vs pseudoscalar, vector vs pseudo-vector, etc. In this case, the parity even character χ
+
l
is the SO(2r)
character, while the parity odd character χ
−
l
coincides with a character of Sp(2r − 2) (up
to an overall sign reflecting the intrinsic parity assignment), a result worked out a Weyl
ago [47]. This coincidence might be a bit mysterious; in the next subsection, we explain
how it arises from folding the Lie algebra so2r.
In summary, the general irreducible representations of O(2r) are labeled by
l = (l1, . . . , lr) with l1 ≥ · · · ≥ lr ≥ 0,
lr > 0 : R
O(2r)
(l1,...,lr−1,lr) = R
SO(2r)
(l1,...,lr−1,lr) ⊕ R
SO(2r)
(l1,...,lr−1,−lr)
, (C.4a)
lr = 0 : R
O(2r)
(l1,...,lr−1,0) = R
SO(2r)
(l1,...,lr−1,0) with ± intrinsic parity, (C.4b)
– 85 –

JHEP10(2017)199
with corresponding characters
lr > 0 : χ
+
l
(x) = χ(l1,··· ,lr)(x) + χ(l1,...,−lr)(x), χ−
l
(˜x) = 0, (C.5a)
lr = 0 : χ
+
l
(x) = χl(x) , χ−
l
(˜x) = ±χ
Sp(2r−2)
(l1,...,lr−1)
(˜x). (C.5b)
Throughout this appendix, we use the label l to denote the O(2r) irrep with positive
intrinsic parity assignment. It is straightforward to modify formulae for the case of a
negative intrinsic parity assignment (see the discussion in section 4.3).
C.2 Understanding the parity odd character: folding so2r
At first glance it is rather surprising that the symplectic group shows up in the character
formulae for O−(2r), especially considering that Sp(2r − 2) is not a subgroup of O(2r)
except for r ≤ 2. In this subsection, we provide an understanding of this.
Computing characters from the weights. Consider the parity even character χ
+
l
(x),
which is the trace of g+ in the O(2r) representation Rl. In the basis with the Cartan
generators Hk (k = 1, 2, . . . , r) diagonal, each state |µi is labeled by its eigenvalues µk
under Hk, called the weight µ = (µ1, µ2, . . . , µr), namely
Hk |µi = µk |µi. (C.6)
The character is given by a sum over all the weights µ in the representation Rl:
χ
+
l
(x) = Trl(g+) = X
µ∈Rl
hµ| e
i
Pr
k=1 θkHk
|µi =
X
µ∈Rl
x
µ
, (C.7)
with x
µ ≡ x
µ1
1
· · · x
µr
r and xk = e
iθk as usual. Using g− = g+P, the parity odd character
χ
−
l
(˜x) is
χ
−
l
(˜x) = Trl(g+P) = X
µ∈Rl
hµ| e
i
Pr
k=1 θkHkP |µi. (C.8)
As a Z2 action, parity either acts trivially on a state, or exchanges two different |µi. Since
hµ | µ
0
i = δµµ0, only states invariant under P contribute to the character χ
−
l
(˜x):
χ
−
l
(˜x) = X
µ∈RP
l
hµ| e
i
Pr
k=1 θkHk
|µi =
X
µ∈RP
l
x
µ
, (C.9)
where RP
l
denotes the set of states invariant under P.
In order to compute χ
−
l
(˜x), we therefore need to identify all the states invariant under
parity. For lr > 0 this is fairly easy: because Rlis a direct sum of two chiral spaces (see
eq. (C.4)) that get exchanged under parity, there is simply no state invariant under parity.
Hence, χ
−
l
(˜x) = 0 for O(2r) irreps with lr > 0. The case of lr = 0 is more complicated and
requires a closer check on how the states in Rl transform under parity. This is achieved by
studying the action of parity on the root system of so2r, which we explain below.
– 86 –

JHEP10(2017)199
D · · · r
(a)
Br−1 · · ·
(b)
Cr−1 · · ·
(c)
Figure 3. Relevant Dynkin diagrams: (a) The Dr Dynkin diagram possesses a reflection symmetry
about the horizontal axis. This symmetry corresponds to the outer automorphism of the so2r Lie
algebra under the parity transformation. (b) The Dynkin diagram Br−1 (corresponding to Lie
algebra so2r−1) obtained by folding the roots of so2r by the outer automorphism. (c) The Dynkin
diagram of Cr−1 (corresponding to Lie algebra sp2r−2) obtained by folding the co-roots of so2r by
the outer automorphism.
Root system of so2r and the parity outer automorphism. We adopt the following convention. The simple roots for so2r are αi = ei − ei+1 for i = 1, . . . , r − 1 and
αr = er−1 + er, i.e.
α1 = (1, −1, 0, . . . , 0, 0, 0)
α2 = (0, 1, −1, . . . , 0, 0, 0)
.
.
.
αr−2 = (0, 0, 0, . . . , 1, −1, 0)
αr−1 = (0, 0, 0, . . . , 0, 1, −1)
αr = (0, 0, 0, . . . , 0, 1, +1), (C.10)
with the complete set of roots given by ±ei ± ej and ±ei ∓ ej , i 6= j. Parity exchanges
the last two simple roots, which corresponds to the reflection of the Dynkin diagram Dr
around the horizontal axis (see figure 3(a)), an outer automorphism of the Lie algebra so2r:
P : αr−1 ↔ αr. (C.11)
Strings of lowering operators and folding so2r. In an O(2r) irrep with lr = 0, the
highest weight state l = (l1, . . . , lr−1, 0) is invariant under parity, P |li = |li. Starting from
this highest weight state, all the other states are obtained by applying a string of lowering
operators Ei associated with the simple roots αi:
|µi = E
m1
1 E
m2
2
· · · E
mr
r
|li. (C.12)
We wish to determine if P |µi = |µi. Since P |li = |li, this amounts to studying if the
string of lowering operator is invariant under the conjugation:
PE
m1
1 E
m2
2
· · · E
mr
r P
−1
. (C.13)
– 87 –

JHEP10(2017)199
From the action of parity on the simple roots, we have
PEiP
−1 = Ei
, i = 1, 2, . . . , r − 2, (C.14a)
PEr−1P
−1 = Er, (C.14b)
PErP
−1 = Er−1. (C.14c)
Note that Er−1 and Er commute with each other, and they both commute with all Ei except
Er−2, as is obvious from the Dynkin diagram. It then follows that a parity invariant string
must contain an equal number of Er−1 and Er in between Er−2. Namely Er−1 and Er
pair up
· · ·(Er−1Er)
s1 E
t1
r−2
· · ·(Er−1Er)
s2 E
t2
r−2
· · · . (C.15)
The crucial feature is that Er−1 and Er only ever enter in the combination (Er−1Er). They
therefore act together, effectively giving the combined lowering operator E˜
r−1 associated
to the new simple root
α˜r−1 = αr−1 + αr = (0, . . . , 0, 2, 0). (C.16)
So in the procedure of finding the parity invariant states from the highest weight state, we
effectively work with a new set of parity symmetrized simple roots α1, . . . , αr−2, α˜r−1. This
is precisely the root system for sp2r−2shown in figure 3(c) (note that ˜αr−1 is long relative
to the other roots). Pictorially, we “fold” the Dynkin diagram for so2r (figure 3(a)) and
obtain the diagram for sp2r−2. This is why we have χ
−
(l1,...,lr−1,0)(˜x) = χ
Sp(2r−2)
(l1,...,lr−1)
(˜x).
Two definitions of folding. The folding of a Dynkin diagram is a procedure to use
an outer automorphism of a Dynkin diagram and hence its root system to obtain a new
root system. It is discussed, for example, in the Wikipedia page. However, it is probably
less known in the community that there are two kinds of folding one can define [93].51
Operationally, the two versions correspond to averaging over an outer automorphism versus
taking orbits of the automorphism. The two procedures are dual to each other: doing one
on the roots is equivalent to doing the other on the co-roots.
The version in Wikipedia is to find a Lie subalgebra that is invariant under the outer
automorphism. Therefore we are looking for a smaller group invariant under the outer
automorphism. For the root system, it corresponds to taking the average of the orbit of
the roots under the outer automorphism,
α˜i =
1
n
Xn
i
0=1
αi
0 , (C.17)
where αi
0 denote all the simple roots that αi can transform into under the outer automorphism, and n is the total number of them. Note that root vectors that are transformed
among each other by the outer automorphism are supposed to be orthogonal to each other.
The nontrivial new simple root has n = 2 for most cases (An, Dn6=4, E6), and n = 3 for D4.
51We additionally found some math.stackexchange posts helpful (one, two) as well as a set of notes [94].
We point out that Kostant [95] generalized Weyl’s character formula to disconnected groups.
– 88 –

JHEP10(2017)199
In our case of so2r, the subalgebra invariant under parity is obviously so2r−1. The
outer automorphism flips the sign of the last component of the root vectors. Indeed, the
averaging affects the simple roots αr−1 and αr in eq. (C.10) and we find a new simple root
α˜r−1 =
1
2
(αr−1 + αr) = (0, . . . , 0, 1, 0). (C.18)
This is a short root. ˜αr−1 together with α1, . . . , αr−2 form the basis for the root lattice
of so2r−1, namely Br−1 shown in figure 3(b). Note that this is a new root system, not a
sublattice of the original root lattice because of the non-integer coefficients.
There is an alternative way to define the folded Dynkin diagram and the corresponding
root (weight) lattice. We take the sublattice of the root and weight lattices that consist
of vectors invariant under the outer automorphism. This is what we need if we want to
include the outer automorphism as a part of the group, namely the group is extended
by the outer automorphism, and we want to identify the weights that contribute to the
characters. For this purpose, we introduce the new set of simple roots by the sum, without
averaging:
α˜i =
Xn
i
0=1
αi
0 . (C.19)
Obviously they are on the original root lattice because the coefficients are integers. Namely
all vectors generated by the new set of simple roots ˜α are subset of the original root lattice,
and these vectors are invariant under the outer automorphism. Correspondingly, all the
weights in the new sublattice are invariant.
This second procedure picks up all the weights in a given representation that are
invariant under the outer automorphism and hence contribute to the character. Therefore,
this is the correct version of folding relevant to our discussions. The new simple root is
then a long root, and Dr folds to Cr−1 shown in figure 3(c), namely sp2r−2. Note that
sp2r−2is not a subalgebra of so2r. Yet the characters are given by the weights of the sp2r−2
weight lattice. This is why χ
−
(l1,...,lr−1,0)(˜x) = χ
Sp(2r−2)
(l1,...,lr−1)
(˜x).
It is easy to see that two definitions of folding lead to dual lattices. Using the convention
that every roots are normalized to length two for simply-laced root lattices Ar, Dr and
Er, the first definition of folding leads to a new root with squared length 2/n, hence short
roots, while the second definition leads to a long root with squared length 2n. They are
related by roots and co-roots. Therefore, it is natural that the first folding of Dr leads to
Br−1, while the second to Cr−1.
C.3 Hilbert series with parity
We now show how to compute the Hilbert series when including parity as a symmetry. For
a general field Φ, the main piece of the Hilbert series, H0, is given by
H0(Φ, p) = ZdµO(d)det(1 − pg)Z(Φ, p, x), (C.20)
with the character generating function
Z(Φ, p, x) = Y∞
n=0
1
detl(n)(1 − Φp∆Φ+ng)
, (C.21)
– 89 –

JHEP10(2017)199
where l(n) denotes the O(d) representation formed by ∂
nΦ. As the group O(d) is segmented
into the parity even and odd pieces O±(d), this integral can be split accordingly:
H0(Φ, p) = 1
2
h
H0,+(Φ, p) + H0,−(Φ, p)
i
, (C.22a)
H0,±(Φ, p) = Zdµ±det(1 − pg±)Z±, (C.22b)
where g± ∈ O±(d), Z± = Z(g±), dµ± = dµO±(d)is the Haar measure normalized as
R
dµO(d) =
R
dµ± = 1. The key ingredients we need to discuss are how to evaluate a
determinant of the form detl(1 − ag−) as well as the integration measure dµ±.
Evaluating detl(1 − ag−). The evaluation of this determinant is a bit subtle, because
the usual plethystic exponential identity does not apply:
1
detl(1 − ag−)
= exp "X∞
n=1
a
n
n
Trl(g
n
−)
#
6= PEaχ−
l
(˜x)

. (C.23)
The reason is that the trace evaluation for the parity odd element is nontrivial:
Trl(g
n
−) 6= χ
−
l
(˜x
n
), (C.24)
as opposed to the usual paradigm, e.g. Trl(g
n
+) = χ
+
l
(x
n
). To see this, let us take a close
look at the structure of g− = g+P.
As explained before, in a general representation, the eigenvalues of g+ are x
µ =
x
µ1
1
· · · x
µr
r . The parity action exchanges the coordinate xr ↔ x
−1
r
, which corresponds
to flipping the last component of the weights µr ↔ −µr. Therefore, all the weights µ
fall into two categories, the ones invariant under parity µ
I
, and the ones paired up under
parity µ
P
±. The invariant weights must have µ
I
r = 0, while the paired up weights have the
structure µ
P
± = (µ
P
1
, . . . , µP
r−1
, ±µ
P
r
). However, note that µ
P
r does not have to be nonzero.
For notational convenience, let52
x ≡ (x1, . . . , xr−1, 1), (C.25)
52Although cumbersome, we are trying to be careful with our notation. Introducing x = (x1, . . . , xr−1, 1)
allows us to compare equations depending on the r variables x = (x1, . . . , xr) with those depending
on the r − 1 variables ˜x = (x1, . . . , xr−1), e.g. eq. (C.28). Note that x implements a restriction, i.e.
χ
+
l
(x) = Tr(ResSO(2r)
SO(2r−1)g+).
– 90 –

JHEP10(2017)199
then in the basis with g+ diagonal, g− takes the form
g− = g+P =


.
.
.
x
µ
I
.
.
.
.
.
.
x
µ
P
+
 
x
µ
P
r
r 0
0 x
−µ
P
r
r
!
.
.
.




.
.
.
1
.
.
.
.
.
. 
0 1
1 0 !
.
.
.


7→


.
.
.
x
µ
I
.
.
.
.
.
.
x
µ
P
+
 
1 0
0 −1
!
.
.
.


, (C.26)
where in the second line we made a further diagonalization. Note that the dependence
on xr in g− is completely washed out, as expected. It is now clear that the mismatch in
eq. (C.24) happens only for even powers:
Trl(g
n
−) = (
χ
+
l
(x
n
) = χ
−
l
(˜x
n
) + 2Γl(˜x
n
) for n = 2k
χ
−
l
(˜x
n
) for n = 2k + 1
, (C.27)
where we have defined
Γl(˜x) ≡
1
2
h
χ
+
l
(x) − χ
−
l
(˜x)
i
. (C.28)
The determinant then follows:
1
detl(1 − ag−)
= exp "X∞
n=1
a
n
n
Trl(g
n
−)
#
= exp "X∞
n=1
a
n
n
χ
−
l
(˜x
n
) +X∞
k=1
a
2k
2k
2Γl(˜x
2k
)
#
= PEhaχ−
l
(˜x) + a
2Γl
(˜x
2
)
i
. (C.29)
Equation (C.29) is the central result for handling determinants on the parity odd component of O(2r). It is easily generalized to the fermionic case:
detl(1 + ag−) = exp "X∞
n=0
−(−a)
n
n
Trl(g
n
−)
#
= exp "−
X∞
n=1
(−a)
n
n
χ
−
l
(˜x
n
) −
X∞
k=1
a
2k
2k
2Γl(˜x
2k
)
#
= PEf
h
aχ−
l
(˜x)
i
PEh− a
2Γl
(˜x
2
)
i
. (C.30)
– 91 –

JHEP10(2017)199
The vector representation determinant in eq. (C.22b) can be easily obtained from
eq. (C.29), or even more straightforwardly from eq. (C.2):
det(1 − pg−) = (1 − p
2
)
rY−1
i=1
(1 − pxi)(1 − p/xi) = 1 − p
2
P(2r−2)(p; ˜x)
. (C.31)
Integration measure. The integral over O(2r) splits into two separate integrals over
the components O±(2r),
Z
dµO(2r)f(g) = 1
2
Z
dµ+f(g+) + 1
2
Z
dµ−f(g−)
=
1
2
Z
dµSO(2r)f(g+) + 1
2
Z
dµSp(2r−2)f(g−), (C.32)
where the factors of 1/2 are from normalizing Rdµ =
R
dµ± = 1. The measure on O+(2r)
is obviously that of SO(2r). The measure of O−(2r) can be computed using the Weyl
integration formula given in appendix B. As the folded root system is that of Sp(2r − 2),
the end result is simply dµ− = dµSp(2r−2).
C.4 Examples
To compute the Hilbert series, one follows eq. (C.22). From above, we know that
dµ+ = dµSO(2r)(x) , det(1 − pg+) = 1
P(2r)(p; x)
, (C.33a)
dµ− = dµSp(2r−2)(˜x), det(1 − pg−) = 1 − p
2
P(2r−2)(p; ˜x)
. (C.33b)
Our task is to compute the functions Z± for some given field content. In the following, we
show two explicit examples — the real scalar field in d = 2r and the gauge field in d = 4
dimensions.
Real scalar field in d = 2r. Our first example is the real scalar field φ, whose derivative
∂
nφ forms the representation l(n) = (n, 0, . . . , 0) of SO(2r) and hence is also a representation of O(2r). According to eq. (C.5), the characters are
χ
+
(n,0,...,0)(x) = χ(n,0,...,0)(x), (C.34)
χ
−
(n,0,...,0)(˜x) = χ
Sp(2r−2)
(n,0,...,0) (˜x). (C.35)
The Z+(φ, p, x) function is given in eq. (4.1). Focusing on the Z− function, we use
eq. (C.29):
Z−(φ, p, x˜) = Y∞
n=0
1
det(n,0,...,0)(1 − φpn+∆0 g−)
= PE"φp∆0 X∞
n=0
p
nχ
−
(n,0,...,0)(˜x) + φ
2
p
2∆0 X∞
n=0
p
2nΓ(n,0,...,0)(˜x2
)
#
. (C.36)
– 92 –

JHEP10(2017)199
The two sums are evaluated as follows:
X∞
n=0
p
nχ
−
(n,0,...,0)(˜x) = X∞
n=0
p
nχ
Sp(2r−2)
(n,0,...,0) (˜x) = X∞
n=0
p
nχ
Sp(2r−2)
symn(1,0,...,0)(˜x) = PE h
pχ
Sp(2r−2)
(1,0,...,0) (˜x)
i
=
rY−1
i=1
1
(1 − pxi)(1 − p/xi)
= P
(2r−2)(p; ˜x), (C.37a)
X∞
n=0
p
nΓ(n,0,...,0)(˜x) = 1
2
"X∞
n=0
p
nχ
+
(n,0,...,0)(x) −
X∞
n=0
p
nχ
−
(n,0,...,0)(˜x)
#
=
1
2
h
(1−p
2
)P
(2r)
(p; x)−P
(2r−2)(p; ˜x)
i
=
p
1−p
P
(2r−2)(p; ˜x). (C.37b)
Eq. (C.37a) uses the Sp(2r − 2) representation relation R(n,0,...,0) = Rsymn(1,0,...,0) as well
as χ
Sp(2r−2)
(1,0,...,0) (˜x) = Pr−1
i=1 (xi + x
−1
i
). In the second equation, the first sum in the brackets is
the scalar conformal character, eq. (3.17), evaluated on x. In the end we obtain
Z−(φ, p, x˜) = PE"φp∆0P
(2r−2)(p; ˜x) + φ2
p
2∆0+2
1 − p
2
P
(2r−2)(p2
; ˜x
2
)
#
. (C.38)
Gathering it all together yields the final result for the parity odd piece of the Hilbert series
H
(2r)
0,− (φ, p) =Z
dµSp(2r−2)
1 − p
2
P(2r−2)(p; ˜x)
PE"φp∆0P
(2r−2)(p; ˜x)+φ2
p
2∆0+2
1 − p
2
P
(2r−2)(p2
; ˜x
2
)
#
.
(C.39)
Gauge fields in d = 4. As a second example, we consider gauge fields in four dimensions.
In addition to its physical interest, this case is an example of how to address representations
with lr 6= 0.
Gauge fields are handled by working with their field strengths Fµν which are the
rank 2 antisymmetric representation of SO(2r) corresponding to l = (1, 1, 0, . . . , 0). In
four dimensions we can split Fµν into chiral components by defining the chiral components
FL,R = F±Fe,
53 which transform as the l = (1, ±1) representations of SO(4). The conformal
representations for FL,R contain derivatives ∂
nFL,R in the (n + 1, ±1) representation of
SO(4), whose direct sum gives the O(4) representation l(n) = (n + 1, 1). By eq. (C.5), the
characters are
χ
+
(n+1,1)(x1, x2) = χ(n+1,1)(x1, x2) + χ(n+1,−1)(x1, x2), (C.40)
χ
−
(n+1,1)(x) = 0. (C.41)
Using these, we obtain for the parity even piece
Z+(F, p, x1, x2) = PE"X∞
n=0
F p2+nχ
+
(n+1,1)(x1, x2)
#
= PEhF

χe[2;(1,1)] + χe[2;(1,−1)]i ,
53In Minkowski signature there is a factor of i, FL,R = F ± iFe.
– 93 –

JHEP10(2017)199
with the conformal characters
χe[2;(1,1)] = χ[2;(1,1)] − χ[3;(1,0)] + χ[4;(0,0)]
= p
2
x1x2 + 1 +
1
x1x2

− p

x1 +
1
x1
+ x2 +
1
x2

+ p
2

P
(4)(p; x1, x2),
χe[2;(1,−1)] = χ[2;(1,−1)] − χ[3;(1,0)] + χ[4;(0,0)]
= p
2
x1
x2
+ 1 +
x2
x1

− p

x1 +
1
x1
+ x2 +
1
x2

+ p
2

P
(4)(p; x1, x2).
The Z− factor is computed using eq. (C.29). Noting that
Γ(n+1,1)(x) = 1
2
h
χ
+
(n+1,1)(x, 1) − χ
−
(n+1,1)(x)
i
= χ(n+1,1)(x, 1), (C.42)
we have
Z−(F, p, x) = PE (X∞
n=0
h
F p2+nχ
−
(n+1,1)(x) + F
2
p
2(2+n)Γ(n+1,1)(x2
)
i
)
= PE"F
2X∞
n=0
p
2(2+n)χ(n+1,1)(x2
, 1)#= PEhF
2χe[2;(1,1)](p2
; x
2
, 1)i. (C.43)
Combining the Z± results with eq. (C.33), the Hilbert series for gauge fields in 4d looks like
H0(F, p) = 1
2
h
H0,+(F, p) + H0,−(F, p)
i
(C.44)
with54
H0,+ =
Z
dµSO(4)(x1, x2)
1
P(4)(p; x1, x2)
PEhFχe[2;(1,1)](p; x1, x2) + Fχe[2;(1,−1)](p; x1, x2)
i
,
H0,− =
Z
dµSp(2)(x)
1 − p
2
P(2)(p; x)
PEhF
2 χe[2;(1,1)](p2
; x
2
, 1)i.
D Computation of ∆H
In this appendix, we explicitly evaluate ∆H({Φi}, p) for general field content, i.e. based on
general generating representations of eq. (4.21). Generalizing ∆H from eq. (4.16b) to the
general field content, we have
∆H = (−1)d+1p
d + ∆H1 + ∆H2, (D.1a)
∆H1 = p
∆0+2 Z
dµG(y)
Z
dµSO(d)(x)
h
Z({Φi}, q, x, y)
i
