---
doc_id: arxiv-1706.08520
doc_title: "Operator bases, S-matrices, and their partition functions"
section_id: sec-006-pages-31-35
section_title: "pages 31-35"
pages: 31-35
source_file: JHEP102017199.pdf.txt
source_sha256: ac22c2d0e3ec11f1
toc_source: none (split by page, agent manual ingest)
text_source: supplied-text
doc_brief: "Operator bases, S-matrices, and their partition functions — 19 sections: pages 1-5; pages 6-10; pages 11-15"
---
. (5.25)
Note that in d ≥ 4, any epsilon contraction with the p
µ
i will be identically zero as we only
have n = 4 momenta (in d = 4, momentum conservation implies p1p2p3p4 = 0).
For the four point ring then, SO(d) and O(d) invariance are only different for d ≤ 3.
For distinguishable particles in d = 3 there is only one independent epsilon invariant, say
p1p2p3, hence
M
SO(3)
4,K = C[s, t] ⊕ p1p2p3C[s, t] (5.26a)
H
SO(3)
4,K =
1 + t
3
(1 − t
2)2
. (5.26b)
For indistinguishable particles invariance under S4 requires the additional invariant to be
sym ≡ p1p2p3(s12 − s13)(s12 − s23)(s13 − s23), and hence
M
SO(3)×S4
4,K = C[e2, e3] ⊕ symC[e2, e3] , (5.27a)
H
SO(3)×S4
4,K =
1 + t
9
(1 − t
4)(1 − t6)
. (5.27b)
In two dimensions, for distinguishable particles, the SO(2) invariants are (s, t, u) and
six epsilon invariants pipj, i < j. Momentum conservation allows us to eliminate u as well
as three of the pipj, say the pip4 with i = 1, 2, 3. Then, analogous to the O(2) ring in
eq. (5.20) we have
M
SO(2)
4,K =

1 ⊕ (s + t) ⊕ p1p2 ⊕ p1p3 ⊕ p2p3 ⊕ (s + t)
2

C[s − t] (5.28a)
H
SO(2)
4,K =
1 + 4t
2 + t4
1 − t
2
, (5.28b)
Finally, there is no difference between SO(2) and O(2) for n = 4 indistinguishable particles
since no non-vanishing S4 symmetric invariant can be formed with one power of pipj.
– 41 –

JHEP10(2017)199
. . .
An = X
k,α
O
(n,k)
α + ...
Figure 1. Contact interaction contributions to the n-point scattering amplitude from Feynman
diagrams associated with the operators O
(n,k)
α .
5.3 Interpreting the ring in terms of operators and amplitudes
We were able to completely solve the operator basis at n = 4 in section 5.2, by which
we mean that we found a set of generators, and understood the relations among them (or
lack of relations). This enables us to easily construct the independent polynomials — i.e.
the independent operators — F
(4,k)
α in the basis (here α labels the independent operators
at the given n and k). Before proceeding to the more general case — where things get
significantly more involved — let us use the relatively simple and concrete formulas of the
n = 4 case to reflect on what this means.
The association of a polynomial equation in the momenta of the particles with a given
operator is exactly what one obtains when deriving the Feynman rule in momentum space
for an operator. That is, an operator O
(n,k)
α involving n powers of φ and k derivatives gives
rise to a momentum space Feynman rule F
(n,k)
α . For example, for n = 4 distinguishable
scalars the ring in eq. (5.18a) corresponds to operators as
s
n
t
m ∈ C[s, t] ⇔ ∂µ1
. . . ∂µn ∂ν1. . . ∂νmφ1 ∂
µ1
. . . ∂µn φ2 ∂
ν1
. . . ∂νmφ3 φ4. (5.29)
Actually, to be precise, the above should have the derivatives traceless — such a construction of operators is generally cumbersome, and this is one way in which the momentum
space picture is advantageous. Another advantage is in the permutation symmetry: elements (st + su + tu)
n
(stu)
m ∈ C[e2, e3] of eq. (5.22a) essentially correspond to the same
type of operator as above (with right number of derivatives, of course) but with the flavor
indices dropped, all φi = φ. In this case, the operator may look simpler, but it is masking
the fact that one has to go through the exercise of symmetrization (taking all possible Wick
contractions) for any quantity computed.
The polynomials F
(n,k)
α form the Feynman rules. Consider the n-point tree-level amplitude in the EFT of a real scalar field. The operators O
(n,k)
α contribute as contact interactions, as depicted in figure 1. Further contributions involving propagators are indicated
by the + . . . in the figure.
More explicitly, we can write the general n point, tree-level amplitude, An, as
An(p1, . . . , pn) = X
k
X
α
cα F
(n,k)
α (p1, . . . , pn) + . . . . (5.30)
The cα are the Wilson coefficients of the operators O
(n,k)
α in the Lagrangian. For example,
if we impose a Z2 symmetry φ → −φ (which eliminates the φ
3 vertex), the n = 4 point
– 42 –

JHEP10(2017)199
amplitude only involves contact interactions at tree-level,
A4(p1, . . . , p4) = X
n,m
cn,m(st + su + tu)
n
(stu)
m. (5.31)
A well-known result is that unitarity and analyticity constrain the Wilson coefficient associated to (∂φ)
4
to be positive, c1,0 > 0 [65]. This result is obtained in the forward scattering
regime where st + su + tu → −s
2 and stu → 0. The structure of the operator basis in
terms of the two generators e2 = st + su + tu and e3 = stu suggests cn,0 > 0 for all n ≥ 1;
indeed, this is true [65].
5.4 Constructing the basis at higher n: generators and algebraic properties
With a healthy understanding of the four-point operator basis, we turn to the general n
case. Although the basis becomes notably more involved, a rich structure underlies this
complexity. A unifying theme in our discussion is how these properties are reflected in
the Hilbert series of the ring. Useful references for background and further information
are [66–68].
Intuitively, we would like to find generators for the operator basis, i.e. some finite set
of operators (Feynman rules) from which all others can be obtained, just as we did for the
n = 4 ring in section 5.2. It turns out that we can always find a particularly nice set of
generators for the rings MG
n,I
such that any g ∈ MG
n,I
can be expressed uniquely in terms
of the generators (the choice of generators is not unique, however). This is because the
MG
n,I
are so-called Cohen-Macaulay (CM) rings.
In section 5.4.1 we prove that MG
n,I
is a Cohen-Macaulay integral domain. A reader
less interested in mathematical details needs only to note the decomposition in eq. (5.32)
together with the associated definitions of “primary” and “secondary” invariants. In some
instances, such as when G = SO(d), the secondary invariants exhibit a pairing as a result
of MG
n,I
being not only CM, but even Gorenstein. Useful in this regard are the Hilbert
series for MG
n,I
, where a necessary and sufficient condition is that the Hilbert series exhibits
a certain palindromic form [68].
We discuss a conjecture [64] on a set of primary invariants for M
O(d)×Sn
n,I
in section 5.4.2.
In section 5.4.3 we touch upon the relationship between the operator spaces J and K.
In subsection 5.4.4 we briefly consider the generalization to the case that operators
are composed of fields with spin, as well as the case that the operator itself carries spin.
An important point here is that the rings for scalar fields, MG
n,I
, are also important for
understanding the spin case, due to the universal feature of kinematics which is encoded
in the MG
n,I
. However, the Cohen-Macaulay property generally breaks down when spin is
involved, as a result of polarization tensors.
5.4.1 The Cohen-Macaulay property
We begin by reviewing some relevant results from invariant theory [66–68]. Let R be a
graded ring whose coordinates form a representation of some symmetry group G and let
RG denote the subring consisting of G-invariant elements of R. For the groups G under
consideration, a fundamental result is that RG is finitely generated, meaning all f ∈ RG
– 43 –

JHEP10(2017)199
can be expressed as polynomials in some finite set of generators. In general there may be
relations among the generators, so that we are not guaranteed that f can be expressed
uniquely from the generators.
Within the generators, it is always possible to identify a set {θ1, . . . , θm}, m= dim(RG),
of homogeneous elements which are algebraically independent and their freely generated
ring C[θ1, . . . , θm] forms a subring of RG. RG can therefore be taken as a finitely generated
module over C[θ1, . . . , θm]. The set {θ1, . . . , θm} is called a homogeneous system of parameters (HSOP). Note that a choice of HSOP is by no means unique (a simple example: we
could equally well have chosen {θ
2
1
, θ2, . . . , θm} as a HSOP).
The basic problem is to identify some HSOP and then determine the structure of
RG as a module over C[θ1, . . . , θm]. Broadly speaking, this entails (1) finding the rest
of the generators and (2) classifying the algebraic relations between generators (including
relations among relations, called syzygies). If RG is a free module over C[θ1, . . . , θm] task
(2) is greatly simplified, because it implies that RG has the decomposition
R
G =
Ms
i=1
ηiC[θ1, . . . , θm]. (5.32)
In other words, every g ∈ RG can be expressed uniquely as a linear combination of the ηi
with coefficients in C[θ1, . . . , θm]: g =
Ps
i=1 fi(θ1, . . . , θm)ηi
. In such a case, RG is said to
be Cohen-Macaulay, and the decomposition in eq. (5.32) is called a Hironaka decomposition [66, 67]. This decomposition shows that CM rings very much resemble vector spaces.
In the decomposition in eq. (5.32) the θ1, . . . , θm are called primary invariants
and the η1, . . . , ηs secondary invariants.
27 In terms of operators, the secondary invariants behave like seed operators — like φ
n or a parity violating term such as

µ1µ2µ3 ∂µ1α1α2 φ ∂µ2α3 φ ∂µ3 φ ∂α1α2α3 φ in d = 3 (sym in eq. (5.27a)) — upon which we
can add momenta in the form of n-point Mandelstam variables (the primary invariants).
Given a Hironaka decomposition, it is trivial to write down the Hilbert series. Defining
di ≡ deg(θi) and ej ≡ deg(ηj ), we have
H(R
G, t) =
Ps
j=1 t
ej
Qm
i=1(1 − t
di )
. (5.33)
Importantly, the numerator is a sum of strictly positive terms. For a ring which is not CM,
syzygies can lead to negative terms in the numerator (with the denominator chosen in the
form to reflect the HSOP, as in eq. (5.33)). If we compute some Hilbert series and are able
to bring it to the form in eq. (5.33), it is a good indication (although not sufficient) that
the ring is CM.
In some cases one notices a remarkable property about the numerator of the Hilbert
series in a CM ring: it is palindromic. That is, the numerator N(t) = Pr
k=0 akt
k obeys
ak = ar−k (equivalently, N(t) = t
rN(1/t) where r is the maximal degree of t in N(t)). This
pairing, indicative of a duality, is enough to tell us that the ring is Gorenstein: A theorem
27Note that η1 can always be taken as η1 = 1. Moreover, {η1, . . . , ηs} may be polynomials of some smaller
set {η
0
1, . . . , η0r}, r ≤ s, sometimes called irreducible secondary invariants.
– 44 –

JHEP10(2017)199
of Stanley, theorem 4.4 in [68], says that a Cohen-Macaulay integral domain is Gorenstein
if and only if its Hilbert series is palindromic.28
With the above preparatory remarks we now come to the main point: the rings
MG
n,I
are Cohen-Macaulay. This essentially follows from the fundamental theorem of
Hochster and Roberts which asserts that the invariant ring of a reductive group is CohenMacaulay [69]. Omitting EOM and IBP constraints, it is clear that C[p
µ
1
, . . . , p
µ
n]
G is CM
since G = (S)O(d) × Σ is reductive. We need to check that the CM property holds when
we add back in EOM and IBP.
As G is a direct product, we can apply invariance under individual groups one-byone and see the CM property at each step along the way. For simplicity of discussion,
we will include parity and work with O(d), although this is non-essential. Applying O(d)
invariance, per the discussion in section 5.1, we end up with
R
Σ
0 ≡ C[p
µ
1
, . . . , pµ
n
]
O(d)×Σ =
h
C[s]
.
h{∆}iiΣ
, (5.34a)
R
Σ
1 ≡
h
C[p
µ
1
, . . . , p
µ
n]
.
h{p
2
i
}iiO(d)×Σ
=
h
C[s]
.
h{sii}, {∆}iiΣ
, (5.34b)
R
Σ
2 ≡
h
C[p
µ
1
, . . . , p
µ
n]
.
h{p
2
i
},
P
i
p
µ
i
i
iO(d)×Σ
=
h
C[s]
.
h{sii}, {Xi}, {∆}iiΣ
, (5.34c)
where s collectively denotes the sij including diagonal components sii. When n ≤ d there
are no Gram constraints, {∆} = ∅, and all the above rings are isomorphic to C[V ]
Σ with
V some representation of Σ (e.g. eq. (5.16)). In this case it is clear that the resulting rings
are CM as they are just invariant rings of a finite group, which are CM [66, 67].
We proceed to the case n > d, where h{∆}i is non-trivial. We will show that C[s]/I
is CM, which will subsequently be used to show that C[s]/IΣis CM. We first need two
other characterizations of CM rings: (1) The fact that RG is a free C[θ1, . . . , θm]-module
implies that for every HSOP {θ
0
1
, . . . , θ0
m} then RG is a free module over C[θ
0
1
, . . . , θ0
m]. (2)
As a free C[θ1, . . . , θm]-module, this implies {θ1, . . . , θm} is a regular sequence in RG; an
equivalent definition of a CM ring is that it possesses a regular sequence of algebraically
independent elements and length equal to the dimension of the ring.29
First, note that {s11, . . . , snn} is a regular sequence in R0: corollary 3.2 of [68] tells us
that for a sequence {θ1, . . . , θn} in R0 we have the following inequality of Hilbert series,
H(R0, t) ≤
H

R0
.
hθ1, . . . , θni
, t
Qn
i=1(1 − t
degθi )
, (5.35)
with equality holding if and only if {θ1, . . . , θn} is a regular sequence. For the sequence
{s11, . . . , snn} we have
R0
.
hs11, . . . , snni = C[s]
.
hs11, . . . , snn, {∆}i = R1, (5.36)
28R is an integral domain if for all non-zero x, y ∈ R then xy 6= 0.
29Given a ring R, an element f ∈ R is a non-zero divisor, or regular, if for all non-zero g ∈ R then f ·g 6= 0.
A sequence {f1, . . . , fn} is called a regular sequence if f1 is a non-zero divisor in R and fi is a non-zero
divisor in R/hf1, . . . , fi−1i. From these definitions, it is clear that R is particularly well behaved when
quotiented by regular elements/sequences, i.e. R is a free C[f1, . . . , fn]-module if f1, . . . , fn are algebraically
independent.
– 45 –

JHEP10(2017)199
and by the matrix integral formula for the Hilbert series,
H(R1, t) = ZdµO(d)(g)

(1 − t
2
)
det(1 − tg)
n
= (1 − t
2
)
nH(R0, t). (5.37)
Since eq. (5.35) is saturated, {s11, . . . , snn} is a regular sequence in R0. We further
know that R0 is CM by Hochster-Roberts’ theorem, and hence we can find a regular sequence of length dim(R0). Let {s11, . . . , snn, θ1, . . . , θN1
} be such a sequence,
where N1 = dim(R0) − n = dim(R1). By definition, since {s11, . . . , snn, θ1, . . . , θN1} is
a R0-sequence, then {θ1, . . . , θN1} is a regular sequence on R0/hs11, . . . , snni. But
R1 = R0/hs11, . . . , snni, so {θ1, . . . , θN1} is a R1-regular sequence of length N1 = dim(R1),
and hence R1 is Cohen-Macaulay. Similar reasoning establishes R2 as CM.
Given that R1,2 are CM, we can show that RΣ
1,2
is CM via a straightforward modification of the proof that the invariant ring of a finite group is CM (e.g. [67] theorem 3.2
or [66] section 2.3). The basic sketch is as follows. Let {θ1, . . . , θm} ∈ RΣ
i
, m = dim(RΣ
i
),
be a HSOP for RΣ
i
. Since dim(Ri) = dim(RΣ
i
) (finite groups do not have enough symmetry
to remove continuous degrees of freedom), {θ1, . . . , θm} is also a HSOP for Ri. Let Ui be
the set of Σ non-invariant elements of Ri. As a module over C[θ1, . . . , θm], Ri has the
direct sum decomposition Ri = RΣ
i ⊕Ui
. Now, as established above, Riis CM. This means
that Riis a free module over any HSOP; in particular, Riis a free C[θ1, . . . , θm]-module.
Then the direct sum decomposition of Ri as C[θ1, . . . , θm]-modules implies that RΣ
i
is a
free module over C[θ1, . . . , θm] and hence CM.
The rings MG
n,I
are also integral domains. Therefore, MG
n,I
is Gorenstein if its Hilbert
series exhibits the palindromic form H(MG
n,I
, t) = (−1)mt
pH(MG
n,I
, 1/t) for some integer
p. This is always the case when G = SO(d) (no permutation group), as can easily be seen
from the matrix integral formula
H

M
SO(d)
n,I
, 1/t∝
Z
dµSO(d)(x)

P
(d)
(1/t; x)
n = ±t
kH

M
SO(d)
n,I
, t, (5.38)
for some k ∈ Z (some care needs to be taken with the contours as we send t → 1/t). For
disconnected groups, such as G = O(d) or G = (S)O(d) × Σ, we do not have a completely
general statement. When G = O(d) = SO(d) n Z2, M
O(d)
n,I
is Gorenstein for either n-even
or for n-odd, depending on d = 2r versus d = 2r + 1 and whether I = J or K (if MO(d)
n,J
is
Gorenstein, then M
O(d)
n+1,K
is as well since momentum conservation effectively removes one
momentum). Including full permutations, G = (S)O(d)×Sn, we have the following. There
are no Gram conditions in J when n ≤ d and none in K when n ≤ d+1; in such cases, after
applying (S)O(d) invariance, we are left with the ring C[V ]
Sn with V a representation of Sn
(for J , V = V(n) ⊕V(n−1,1) ⊕V(n−2,2); for K, V = V(n−2,2)). It is straightforward to see, [64]
theorem 6.2, that C[V(n)⊕V(n−1,1)⊕V(n−2,2)]
Sn is Gorenstein for n even, while C[V(n−2,2)]Sn
is Gorenstein for n odd. For G = (S)O(d) × Sn with n > d, explicit calculations of the
Hilbert series, e.g. see section 6, indicate that the ring is usually not Gorenstein, and we
suspect this is generally the case for n sufficiently larger than d.
– 46 –

JHEP10(2017)199
5.4.2 A set of primary invariants in the absence of Gram conditions
When I = J , G = O(d) × Sn, and n ≤ d, determining the elements of M
O(d)×Sn
n≤d,J =
C[sij ]
Sn = C[V(n) ⊕ V(n−1,1) ⊕ V(n−2,2)]Sn is equivalent to a graph isomorphism problem,
e.g. [64]. As a graph, we take n vertices so that sij corresponds to an edge between vertices
i and j. Using intuition from the fundamental theorem of symmetric polynomials, [64]
conjectured the following to be a HSOP for C[sij ]
Sn :
X1 + · · · + Xn, . . . , Xn
1 + · · · + Xnn
, (5.39a)
s
2
12 + · · · + s
2
n−1 n
, . . . , s
n(n−3)/2+1
12 + · · · s
n(n−3)/2+1
n−1 n
, (5.39b)
where we recall Xi ≡
P
j6=i
sij . Some evidence for this conjecture is that the Hilbert
series suggests a HSOP of minimal degree has degrees coinciding with the above. The
polynomials in eq. (5.39b) could also serve as a HSOP when the Xi have been eliminated by
momentum conservation (i.e. when I = K and we work with M
O(d)×Sn
n≤d+1,K = C[V(n−2,2)]
Sn ).
The power sum polynomials in eq. (5.39b) are obviously Sn invariant: by construction,
they are invariant under the larger group Sn(n−1)/2 which permutes the sij as the defining
representation.
Having knowledge of a HSOP helps to algorithmically construct the operator basis,
see subsection 5.6. Additionally, in the absence of Gram constraints, the above can serve
as a HSOP for some generalizations discussed below.
5.4.3 Relationship between J and K
The rings MG
n,J
and MG
n+1,K
are closely related since momentum conservation effectively
allows us to eliminate one momentum in MG
n+1,K
. Eliminating, say, p
µ
n+1 we are left with
the n momenta p
µ
1
, . . . , p
µ
n subject to the on-shell conditions p
2
i = 0 plus the additional
constraint p
2
n+1 = (p1 + · · · + pn)
2 = 0,
h
C[p
µ
1
, . . . , p
µ
n+1]
.
h{p
2
i
},
Pn+1
i=1 p
µ
i
i
iG
∼
h
C[p
µ
1
, . . . , p
µ
n]
.
h{p
2
i
},(
Pn
i=1 p
µ
i
)
2
i
iG
∼
h
Mn,J
.
hp1 · p2 + . . . pn−1 · pni
iG
. (5.40)
To wit, in the absence of permutation symmetry, this relationship is clearly reflected in the
Hilbert series
H

M
(S)O(d)
n+1,K
, t=
Z
dµ 1
P(t; x)

(1 − t
2
)P(t; x)
n+1 = (1 − t
2
)H

M
(S)O(d)
n,J
, t. (5.41)
In one-dimensional field theories we observed [38] a similar relationship and were able to
use this to arrive at consistency conditions and recursion relations. It would be interesting
to explore this relationship in more depth in the d-dimensional case studied here.
5.4.4 Generalizations with spin
Here we make a few comments when spin enters the problem. Moving beyond scalar
fields, what algebraic properties do we expect if we have fermions, gauge fields, or other
particles with spin? Physically, each field that composes an operator O ∈ K has an
– 47 –

JHEP10(2017)199
associated momentum (continuous degree of freedom) and a polarization tensor (or spinor)
parameterizing a finite number of polarization states. Hence, the appropriate algebraic
formulation will still consist of polynomials in the sij , but will also include a finite number
of terms accounting for how the polarization tensors can be contracted amongst themselves
or with the p
µ
i
to form Lorentz invariants.
The above indicates that, for fixed field content and arbitrary numbers of derivatives,
the relevant rings involving fields with spin (whose precise description we have not yet
formulated) will be finitely generated and of the same dimension as the rings involving only
scalar fields. In particular, the MG
n,I
describe kinematics of the momenta — universal to all
operators — so that the primary and secondary invariants of MG
n,I will still appear and the
primary invariants {θ1, . . . , θm} can serve as a HSOP in this case as well. However, the rings
for operators composed of spinning particles in general will not be free as C[θ1, . . . , θm]-
modules, i.e. they will not be Cohen-Macaulay. This happens because Gram conditions
now involve the polarization tensors in addition to the momenta. In keeping with our
theme, these properties are reflected in the Hilbert series — see section 6 for examples.
Although this paper is focused on operators belonging to the operator basis K, which
are necessarily Lorentz scalars, a natural generalization (for example, in studying operator
content of free CFTs) is to look at operators carrying spin. The Hilbert series formula
eq. (4.37) is trivially generalized to count primary operators in the free theory of a given
spin. What about explicit construction of these operators? Let MG
n,I,l denote the set of
elements in C[p
µ
1
, . . . , p
µ
n]/h{p
2
i
},
P
i
p
µ
i
i which transform as the l = (l1, . . . , lb
d
2
c
) representation of (S)O(d). Note that the spin does not change when we multiply a polynomial
f ∈ MG
n,I,l by an (S)O(d) invariant polynomial. Moreover, dim(MGn,I,l) = dim(MG
n,I
). We
thus see that the MG
n,I,l are finitely generated modules over MG
n,I
(but, in general, not free,
and hence not CM) [70]. In particular, any HSOP for MG
n,I will also be a HSOP for MG
n,I,l.
While scalar fields may seem like a special case in field theory, the fact is that the
operator bases for scalar fields is actually encoding the kinematics of momenta. For this
broad reason, and more pointed ones hinted at above, understanding the rings MG
n,I
is
essential for understanding operator spectra in more general cases.
5.5 Conformal primaries and elements of MG
n,K
Recall from section 2 that the single particle module for scalars, Rφ, is an irrep of the
conformal group. This leads to the fact that the operator basis K is spanned by scalar
conformal primaries appearing in the tensor products of Rφ (equivalently, in the OPE of
φ(x)). How does this connect with the momentum space picture in terms of the rings MG
n,K
?
By construction, elements of MG
n,K
correspond to operators which are not total derivatives. However, this does not mean they directly correspond to conformal primaries; that
is, an element f ∈ MG
n,K may not transform as a conformal primary when acted upon
by the generator for special conformal transformations, Kµf. As a quotient ring, MG
n,K
consists of equivalence classes, and in this way any representative element f ∈ MG
n,K
is in
an equivalence class containing a conformal primary.
If one wants explicit conformal primaries, one option is to construct Kµ in momentum space and then enforce the correct transformation behavior. An equivalent option is
– 48 –

JHEP10(2017)199
to construct the conformal Casimir in momentum space and find polynomials which are
eigenstates of this operator. See [34] for related discussions.
A related point is the question of endowing an inner product on MG
n,K
. There is
a natural inner product inherited from field theory, namely the two-point function. With
this we can orthogonalize the elements of MG
n,K
since the free scalar field theory is conformal
so that primary operators obey hOi(x)Oj (y)i ∼ δij/ |x − y|
∆i+∆j
. Note that elements of
different degrees in MG
n,K — regardless of whether they are actually primary or not —
are automatically orthogonal under the inner product since they are eigenvectors of the
dilatation operator with different eigenvalues.
5.6 Algorithms for operator construction and the n = 5 basis
In this section we explain a simple algorithm for explicitly constructing elements of the
operator basis with the goal of determining a set of primary and secondary invariants. We
then apply this algorithm to the case of n = 5 identical scalars in d ≥ 4 dimensions, i.e. for
M
(S)O(d≥4)×S5
5,K
, determining the relevant symmetrized Mandelstam variables appropriate
for 5-point amplitudes.
We are unaware of an explicit construction of these variables in the physics literature,30
and note that such a set could be of technical use, for example, to investigate the generalization of [10] beyond 4-point correlation functions. In the math literature, the invariant ring
C[V(3,2)]
S5

= M
(S)O(d≥4)×S5
5,K

was solved in [73]. Beyond n > 5 we are unaware of an existing solution. In these cases, algorithmic approaches [64, 66] appear to be the most straightforward line of attack. Freely available computer programs, like Singular [74, 75] and
Macaulay2 [76] have dedicated packages for these problems; see the end of this subsection
for an example using Singular. The algorithm we outline is lower-level, although it benefits
from its conceptual simplicity and flexibility to handle the varying cases of interest to us.
For concreteness, we take I = K and G = O(d) × Sn and work with M
O(d)×Sn
n,K
. As
representations of Sn the sij decompose into V(n) ⊕ V(n−1,1) ⊕ V(n−2,2) with the basis for
V(n) ⊕ V(n−1,1) given by Xi =
P
j6=i
sij and a basis x1, . . . , xm, m = n(n − 3)/2, for V(n−2,2)
given by the orthogonal linear combinations of sij . We can take this basis to coincide with
the usual one built from tabloids of the standard tableaux (e.g. [77]),
i j · · ·
k l
→ sij − sil − sjk + skl. (5.42)
Fixing an order ~s = (s12, s13, . . . , s1n, s23, . . . , sn−1 n) and letting S denote the change of
basis matrix we have, for example, at n = 4
 
X
x
!
= S~s →


X1
X2
X3
X4
x1
x2


=


1 1 1 0 0 0
1 0 0 1 1 0
0 1 0 1 0 1
0 0 1 0 1 1
1 0 −1 −1 0 1
0 1 −1 −1 1 0




s12
s13
s14
s23
s24
s34


. (5.43)
30After posting a preprint of this paper we became aware of [71], which addresses kinematics (in the
absence of Gram conditions) with similar tools as presented here. See also [72].
– 49 –

JHEP10(2017)199
For an element σ ∈ Sn, we obtain the representation matrices ρ(σ) as
Sρsij (σ)S
−1 =
 
ρ(n)⊕(n−1,1)(σ) 0
0 ρ(n−2,2)(σ)
!
. (5.44)
In terms of the coordinates x1, . . . , xm we have
M
O(d)×Sn
n,K =
h
C[x1, . . . , xm]
.
h∆(xa)i
iSn
, (5.45)
where the Xi have been removed by momentum conservation and the Gram conditions are
expressed in terms of the xa.
We first outline how to determine a basis for elements of fixed degree in M
O(d)×Sn
n,K
.
At a fixed degree k, this is done by first symmetrizing over the degree k elements of
C[x1, . . . , xm]. This produces an overcomplete basis for degree k elements of M
O(d)×Sn
n,K
. If
n ≤ d + 1, one can find the linearly independent elements by numerically evaluating the
elements on enough randomly chosen points (x1, . . . , xm) ∈ R
m. If n > d + 1 we account
for Gram conditions by instead picking random values for p
µ
1
, . . . , p
µ
n and then evaluate the
xa as functions of the p
µ
i
per eq. (5.42).
Now let’s explain in more detail. For simplicity, we set deg(sij ) = deg(xa) = 1. First,
one computes the Hilbert series and brings it to the form as in eq. (5.33) to reflect the
degrees of a set of primary and secondary invariants,
H
O(d)×Sn
n,K
(t) =
Ps
j
t
ej
Qm
i=1(1 − t
di )
=
X
k=0
ckt
k
. (5.46)
The Taylor expansion tells us that there are ck independent degree k elements in the ring.
Let ∗ denote the Reynolds operator which symmetrizes a polynomial:
f(x) 7→ f
∗
(x) = 1
n!
X
σ∈Sn
f

ρ(n−2,2)(σ)x

. (5.47)
At a fixed degree k, C[x1, . . . , xm] is spanned by the monomials x
α ≡ x
α1
1
. . . xαm
m with
|α| = α1 + · · · + αm = k. Let A(k) denote the set of polynomials obtained by symmetrizing
the monomials. Since we are symmetrizing, we can restrict α to be in the set of partitions
of k into at most m parts,
A
(k) =

(x
α
)
∗
| α1 ≥ · · · ≥ αm ≥ 0, |α| = k
	
. (5.48)
The set A(k)is an overcomplete span of the degree k elements in C[x1, . . . , xm]
Sn . To
find a set of linear independent elements in A(k)is just a linear algebra problem. A simple
method is to evaluate the elements numerically on (at least) ck random points. If there
are no Gram constraints (n ≤ d + 1 ⇔ the ideal h{∆}i is trivial) then these can be ck
random points (x1, . . . , xm) ∈ Rm. When {∆} is non-trivial (n > d + 1), one instead picks
ck random values for the momenta p
µ
1
, . . . , p
µ
n subject to p
2
i
and P
i
p
µ
i = 0. This in turn
provides ck points (x1, . . . , xm) via eq (5.42) and sij = pi· pj . By working directly with the
momenta, finite rank conditions are automatically accounted for. Following this procedure,
– 50 –

JHEP10(2017)199
we let B(k) denote a set of degree k, linearly independent elements which span the degree
k elements in M
O(d)×Sn
n,K
. Note
