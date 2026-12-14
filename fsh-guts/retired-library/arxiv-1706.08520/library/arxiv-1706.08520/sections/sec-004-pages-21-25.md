---
doc_id: arxiv-1706.08520
doc_title: "Operator bases, S-matrices, and their partition functions"
section_id: sec-004-pages-21-25
section_title: "pages 21-25"
pages: 21-25
source_file: JHEP102017199.pdf.txt
source_sha256: ac22c2d0e3ec11f1
toc_source: none (split by page, agent manual ingest)
text_source: supplied-text
doc_brief: "Operator bases, S-matrices, and their partition functions — 19 sections: pages 1-5; pages 6-10; pages 11-15"
---
q
d−1
. (4.16b)
The above expression for H0 is the basic skeleton for any theory one wishes to consider and
is a central result; ∆H is specific to the case where the single particle modules are conformal
representations. Eq. (4.16) expresses the Hilbert series as an integral over SO(d) matrices,
giving a concrete computational method for obtaining H. From the above expression, it is
manifest that ∆H only contains operators with mass dimension ≤ d. After explaining how
to include multiple fields and possible symmetries (next subsection), the last two terms in
∆H can be evaluated more explicitly, as shown in appendix D.
Relation of the generating function to the physical partition function. As a side
note, we mention that the character generating function Z(φ, q, x) is closely related to the
physical partition function Z(q) of the free field theory. The partition function for the free
theory is given by [61]
Z(q) = 1
(1 − q∆0 )(1 − q∆0+1)
dim[(1,0,...,0)](1 − q∆0+2)dim[(2,0,...,0)]
. . .
=
Y∞
n=0
1
(1 − q∆0+n)
dim[(n,0,...,0)] , (4.17)
– 28 –

JHEP10(2017)199
where
dim[(n, 0, . . . , 0)] = 
n + d − 1
n

−

n + d − 3
n − 2

, (4.18)
is the dimension of the representation l = (n, 0, . . . , 0). The form of Z(q) has a simple
interpretation: the Hilbert space is a Fock space, built from single-particle states. By the
state-operator correspondence, the single particle states correspond to ∂
nφ ≡ ∂{µ1
· · · ∂µn}φ
with n = 0, 1, 2, . . .. These states have energy q
∆0+n with q = e−β
, which are eigenvalues
of the Hamiltonian in radial quantization (the dilatation operator). As the theory is free,
multi-particle states are simply built from products of the single particle states, hence we
arrive at (4.17) for the partition function.
The determinant form of our character generating function Z(φ, q, x) can be obtained
by combining eq. (4.1) and the identity eq. (3.34):
Z(φ, q, x) = Y∞
n=0
1
det(n,0,...,0) (1 − φq∆0+nh(x)), (4.19)
with h ∈ SO(d). Comparing with eq. (4.17), we see that it is very simple to obtain Z(q)
from Z(φ, q, x): send φ → 1 and x → 1, namely
Z(q) = Z(φ = 1, q, x = 1). (4.20)
The reason for this is that Z(q) only requires information on the number of generators
of a given scaling dimension. In terms of characters, this is accomplished by setting the
arguments of the character to unity, as this measures the dimension of the representation,
dim(V ) = χV(x = 1). The relation (4.20) continues to hold when we add more fields and
gauge symmetries. The use of plethysm and the character generating function Z(φ, q, x)
provides a simple interpretation of expressions of the free-field partition function Z(q)
found in [62, 63] and related works.
4.2 Multiple fields and internal symmetries
For a general EFT we can have multiple fields {Φi} transforming under some internal symmetry group G. After removing the EOM redundancy, the operator space J is generated
by the single particle modules RΦi. In the following we assume:
• The fields Φi transform linearly under G, so that the single particle modules form
linear representations RG,Φi under G. The non-linear case is more subtle and we
address it in section 7.
• The RΦiform representations RSO(d+2,C),Φiof the conformal group. This assumption
is easily relaxed, as the splitting H = H0 + ∆H and the formula for H0, eq. (4.16a),
can be derived using the differential form technique described in [39] and section 7.2.
We presently stick to this assumption primarily for concreteness, where it includes
(see section 3.1) scalars φi, spinors ψi, as well as d/2-form field strengths Fiin even
dimensions.
– 29 –

JHEP10(2017)199
With these assumptions we have RΦi = RSO(d+2,C),Φi ⊗ RG,Φi with the associated
character χΦi(q, x, y) = χeSO(d+2,C),Φi(q; x)χG,Φi(y), where y = (y1, . . . , yrank(G)) collectively
denotes the coordinates of the torus of G. Specifically,
χφi(q, x, y) = χe[∆0;0](q; x)χG,φi(y), (4.21a)
χψi(q, x, y) = χe[∆0+ 1
2
;( 1
2
,...,
1
2
,± 1
2
)](q; x)χG,ψi
(y), (4.21b)
χFi(q, x, y) = χe[∆0+1;(1,...,1,±1)](q; x)χG,Fi(y) (d even). (4.21c)
We next construct the character generating function Z({Φi}, q, x, y) for the operator
space J . Letting
ZΦi(Φi, q, x, y) =



1
detRΦi

1 − Φig
 = PE
ΦiχΦi

Bosonic fields
detRΦi

1 + Φig

= PEf

ΦiχΦi

Fermionic fields
(4.22)
we have
Z({Φi}, q, x, y) = Y
i
ZΦi(Φi, q, x, y) = PE "X
i
ΦiχΦi(q, x, y)
#
, (4.23)
where it is understood that proper care of statistics is taken in the plethystic exponential.
The operator basis K then consists of G-invariant scalar conformal primaries in J .
Everything in the derivation of H(φ, p) in section 4.1 continues to hold when we allow for
multiple RΦi. To further project out the G-singlets, we simply integrate over G. Thus, the
results in eq. (4.16) are modified by replacing Z(φ, q, x) with Z({Φi}, q, x, y) and adding a
R
dµG(y) in front, where dµG(y) is the Haar measure of G.
Two comments/caveats about our formalism are as follows. First, for scalar fields φ
and spinor fields ψ, our Hilbert series does not count their kinetic terms |Dφ|
2 = φ†
(−D2)φ
or ψi ¯ Dψ/ , as these terms are proportional to the EOM. This is not the case for gauge fields,
as we work with Fµν as opposed to Aµ, as discussed in section 2.5 (see also comments there
on the treatment of the covariant derivative). Second, knowing the possible generating
representations, eq. (4.21), gives us the means to explicitly evaluate the last two terms
in ∆H(φ, p) of eq. (4.16b). This is worked out in appendix D. We emphasize that while
∆H(φ, p) is conceptually important, computing it is often of little practical relevance: it
only contains a handful of terms, all related to operators with ∆ ≤ d.
4.3 Parity invariance: from SO(d) to O(d)
If the EFT under consideration is parity invariant, then the spacetime rotation group is
O(d). Parity acts as a reflection in R
d
, so that O(d) is a certain product of this Z2 action
times SO(d). Therefore, as a group, O(d) consists of two connected components, the parity
even component O+(d) = SO(d) and the parity odd component O−(d).
For a single real scalar field, when including parity invariance the main piece of the
Hilbert series, H0, is given by
H0(φ, p) = ZdµO(d)det(1 − pg)Z(φ, p, x), (4.24)
– 30 –

JHEP10(2017)199
where the integral is over all g ∈ O(d) with measure dµO(d). The det(1 − pg) factor
reduces to the 1/P(p; x) factor of eq. (4.16a) on the parity even component. We recall
from eq. (4.19) that Z is an infinite product of l = (n, 0, . . . , 0) representations,
Z(φ, p, x) = Y∞
n=0
1
det(n,0,...,0)(1 − φp∆0+ng)
.
The integral in eq. (4.24) is split into the parity even and odd pieces of O(d),
H0(φ, p) = 1
2
Z
dµ+det(1 − pg+)Z+ +
1
2
Z
dµ−det(1 − pg−)Z−
≡
1
2
h
H0,+(φ, p) + H0,−(φ, p)
i
, (4.25)
where g± ∈ O±(d), Z± = Z(g±), dµ± = dµO±(d)is the Haar measure normalized as
R
dµ± = 1, and the factors of 1/2 are a consequence of further normalizing RdµO(d) = 1.
The parity even piece H0,+ is given by eq. (4.16a). In this subsection, our focus is on
bringing the parity odd piece,
H0,−(φ, p) = Zdµ−det(1 − pg−)Z−(φ, p, x), (4.26)
into a more amenable form for explicit computation.
The group O(d) is segmented into the cosets of its SO(d) subgroup. Therefore, a
general element g− ∈ O−(d) can be taken in the form g− = g+ P, with g+ ∈ SO(d) and P
denoting the parity element. The basic procedure is to make use of this relation to work
out the determinants det(n,0,...,0)(1−ag−) and the measure dµ− in eq. (4.26). This is fairly
simple in odd dimensions because we can take parity to commute with rotations so that
O(2r+1) = SO(2r+1)×Z2. In even dimensions the parity element does not commute with
general rotations so that the orthogonal group is a semidirect product O(2r) = SO(2r)nZ2.
This complicates the procedure in even dimensions; here we summarize the result and work
out the details in appendix C.
Odd dimensions: d = 2r + 1. We can take the action of parity to flip the sign of
all components of a vector, P : vµ → −vµ, i.e. ρ(P) = −I where ρl(P) denotes the
representation matrix and I is the identity matrix. Then the action on general tensor
representations is easy to deduce: a tensor of odd rank (odd number of indices) flips sign,
while an even rank tensor is invariant:
ρl(P) = (−1)|l|I, (4.27)
where |l| ≡ l1 +· · ·+lr. The above is valid for tensor representations, li ∈ N (see eq. (4.34)
below for spinors).
For the Hilbert series in eq. (4.26), all the determinants are over the symmetric tensor
representations l = (n, 0, . . . , 0). Using g− = g+P and eq. (4.27), we get the determinants
det(n,0,...,0)1 − ag−

= det(n,0,...,0)1 − (−1)nag+

. (4.28)
– 31 –

JHEP10(2017)199
The (n, 0, . . . , 0) representations arise from adding n derivatives on top of the field φ, so
this captures the obvious statement that ∂
nφ flips sign under parity if there are an odd
number of derivatives.
The measure on O−(2r + 1) is the parity transformation of the SO(2r + 1) measure;
since the adjoint representation, l = (1, 1, 0, . . . , 0), doesn’t transform under parity, neither
does the measure. Therefore, we have dµ− = dµ+.
Let us put these together and reweight the Hilbert series in a momentum grading
scheme by sending p → t and φ → φ/t∆0, so that t encodes how many derivatives there
are. In this scheme, eq. (4.26) gives
H
(2r+1)
0,−

φ
t∆0
, t=
Z
dµ+ det(1,0,...,0)(1 + tg+)
Y∞
n=0
1
det(n,0,...,0) [1 − φ(−t)
ng+]
= H
(2r+1)
0,+

φ
(−t)∆0
, −t

. (4.29)
Even dimensions: d = 2r. In even dimensions, we take P as a reflection about the
hyperplane orthogonal to the dth axis in R
d
, i.e. ρ(P) = diag(1, . . . , 1, −1). Since P does
not commute with general rotations, more effort is required to track the action of P on
general l = (l1, . . . , lr) irreps and to work out the determinants and measure in eq. (4.26).
The details are worked out in appendix C. The end result is (see eq. (C.39))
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
,
(4.30)
where the integral is over the symplectic group Sp(2r − 2), P
(2r−2) is the usual P function
but in 2r − 2 dimensions, and ˜x ≡ (x1, . . . , xr−1).
Intrinsic parity. So far we have focused on scalar fields with trivial intrinsic parity. To
show how to address intrinsic parity, we discuss two typical field contents: pseudoscalars
and spinors.
Let parity act on the spacetime coordinates (in Euclidean space) by switching the sign
of the last coordinate, (z1, . . . , zd) → (z1, . . . , zd−1, −zd). Under this parity transformation
a scalar field φ(z) only has its arguments transform, φ(z1, . . . , zd) → φ(z1, . . . , zd−1, −zd),
while a pseudoscalar ϕ(z) also flips sign: ϕ(z1, . . . , zd) → −ϕ(z1, . . . , zd−1, −zd). We have
already explained in this section how to include parity for scalars: one splits the Hilbert
series into its contribution from even and odd pieces, H(φ, p) = 1
2

H+(φ, p) + H−(φ, p)

,
and then proceeds to computing H±(φ, p). For a pseudoscalar, the procedure is essentially
the same except that on the parity odd piece, the spurion ϕ also needs to flip sign. In
other words,
H(ϕ, p) = 1
2
h
H+(ϕ, p) + H−(−ϕ, p)
i
. (4.31)
For spinors, we need to split the cases of even and odd dimensions. In even dimensions
the spinors are chiral, and parity interchanges the two chiralities ψL ↔ ψR. Their direct
sum ψ = ψL ⊕ ψR forms a representation under O(2r). We assign a single spurion ψ for
– 32 –

JHEP10(2017)199
this representation and follow a procedure similar to the scalar case to compute H+(ψ, p)
and H−(ψ, p) (see also the gauge field example in appendix C.4). The full Hilbert series is
again given by their average
H(ψ, p) = 1
2
h
H+(ψ, p) + H−(ψ, p)
i
. (4.32)
In odd dimensions spinors are not chiral. In Minkowski signature, the two components
ψ and ψ¯, transform under parity as
P ψ(z
0
, . . . , z2r−1, z2r)P
−1 = ±iγ2rψ(z0
, . . . , z2r−1, −z
2r
), (4.33a)
Pψ¯(z
0
, . . . , z2r−1, z2r)P
−1 = ∓ψ¯(z0
, . . . , z2r−1, −z
2r
)iγ2r, (4.33b)
where iγ2ris hermitian with our metric (+, −, . . . , −), and both signs ± ensure P
2 = 1.
Note that the signs are opposite for ψ and ψ¯. After Wick rotation, we can combine it
with 180◦rotations in all other coordinates so that parity reverses all of the spacetime
coordinates. After switching to the (+, +, . . . , +) metric, we find
P ψ(z)P
−1 = ±ψ(−z), (4.34a)
Pψ¯(z)P
−1 = ∓ψ¯(−z). (4.34b)
We see that ψ and ψ¯ transform separately under O(2r + 1), namely each of them forms
a representation of O(2r + 1), but they have opposite intrinsic parity. As a result, the
mass term ψψ¯ is odd under parity. This is expected because the little group for a massive
fermion in odd dimensions is SO(2r), whose spinors are chiral. For the Hilbert series
calculation, one computes the parity odd piece H−(ψ, ψ, p ¯ ) again in a similar way with
the scalar case. But to account for their intrinsic parities, we send the spurions ψ → ψ,
ψ¯ → −ψ¯ in accordance with eq. (4.34). That is, the full Hilbert series is given by
H(ψ, ψ, p ¯ ) = 1
2
h
H+(ψ, ψ, p ¯ ) + H−(ψ, −ψ, p ¯ )
i
. (4.35)
4.4 Reweighting and summary of main formulas
Given an EFT with a set of fields {Φi} and internal symmetry group G, the Hilbert series
counts the number of operators in the operator basis K. In this section we have shown
how this counting function can be explicitly computed as a matrix integral. The final takes
the form
H({Φi}, p) = H0({Φi}, p) + ∆H({Φi}, p), (4.36)
where the bulk of the Hilbert series is contained in the H0 term. The ∆H piece, with
expression given in eq. (4.16b) (see also appendix D), only contains operators of mass
dimension less than or equal to the spacetime dimensionality d. Because almost all of H
is contained in H0, we frequently refer to H0 as the Hilbert series.
This section made use of conformal representation theory to derive the Hilbert series.
We stress, however, that this is not necessary. The splitting H = H0+∆H and the formula
for H0 below can be derived by other means — in section 7.2 we do this using Hodge theory
– 33 –

JHEP10(2017)199
(see also section 2.6 for a heuristic physical derivation of H0). In particular, the formula
for H0 is valid for all single particle modules, regardless of whether or not they are unitary
conformal representations. However, the explicit formula for ∆H in eq. (4.16b) requires
the assumption that the single particle modules are also conformal irreps.
The starting point for a practical computation of H0 is
H0({Φi}, p) = ZdµG(y)
Z
dµSO(d)(x)
1
P(p; x)
PE"X
i
ΦiχΦi(p, x, y)
#
. (4.37)
The ingredients in the above equation are
• The Haar measures for G and the Lorentz group SO(d). These measures are restricted
to the torus using the Weyl integration formula. The torus of G is parameterized
by y = (y1, . . . , yrank(G)), while that of SO(d) is parameterized by x = (x1, . . . , xb
d
2
c
).
Measures for the classical groups are given in appendix B.
• The 1/P(p; x) factor, with P(p; x) the function in eq. (3.31), accounts for IBP
redundancies.
• The characters χΦifor the single particle modules RΦi. They are a product of the
weighted SO(d) character for the module times the character under G. If RΦiis
a conformal representation, then the weighted SO(d) character coincides with the
conformal character, i.e. (see eq. (4.21))
χΦi(p, x, y) = χeSO(d+2,C),Φi(p; x) χG,Φi(y).
As the single particle modules already have the EOM removed, the EOM redundancies are accounted for in these characters.
• The plethystic exponential is a generating function for symmetric or anti-symmetric
products (appropriately chosen according to the statistics of each Φi) of the generating representations.
• The matrix integral and the use of characters automatically accounts for group relations that stem from finite rank conditions, such as Fierz identities or Gram determinant constraints.
To include parity as a symmetry of the EFT, the matrix integral for H includes an
integral over O(d) instead of SO(d). The integral splits into two pieces — the parity even
and odd components — with the parity even component given by the SO(d) expression
in (4.37). The expression for the parity odd component depends on whether d is even or
odd. Relevant formulae can be found in section 4.3 and appendix C.
One may wish to choose different weights to access certain information in the Hilbert
series. In this section, we have derived the Hilbert series H({Φi}, p) in the mass grading
scheme as a function of the weights {Φi} and p. The momentum grading scheme — which
we find frequently useful and will use in subsequent sections — is to weight operators by
– 34 –

JHEP10(2017)199
their field content as well as the number of derivatives in them. This scheme is readily
obtained from the mass grading scheme by sending
Φi →
Φi
t
∆Φi
, p → t, (4.38)
where ∆Φiis the mass dimension of Φi and t counts powers of derivatives.
5 Constructing operators: kinematic polynomial rings
The question of counting and constructing operator bases can be translated into that
of counting and constructing the kinematic quantities which form the basis of scattering
amplitudes in QFTs. In this section, we map out this translation and explore the kinematic
structure that underlies operator bases. As well as providing a concrete connection to
the physical observables of a theory — scattering amplitudes — we emphasize that this
momentum space picture is particularly powerful for the construction of the basis elements
(i.e. the forms of the operators), especially when used in conjunction with the machinery
developed in the previous sections.
We start in section 5.1 by passing to momentum space where operators are in one-toone correspondence with polynomials in momenta. EOM and IBP redundancies become
equivalence relations between polynomials, leading to a natural formulation of K in terms of
polynomial rings with ideals. This generalizes our previous work in d = 1 [38] to arbitrary
d. Section 5.2 exhaustively parades through the basis involving four scalar fields, exploring
the consequences of EOM and IBP redundancy, spacetime dimensionality, and permutation
symmetry. With an understanding of the ring formalism from the four point example, we
pause in section 5.3 to reflect on the physical connection to operators, contact terms, and
amplitudes. Section 5.4 returns to the rings to tackle the general case: we establish that
the rings are Cohen-Macaulay, which means we can find a finite set of generators of the ring
which allow us to construct any other element uniquely. Here we also touch upon the case
of spin, emphasizing that the scalar operators studied presently appear universally since
they dictate the kinematics of momenta. Some comments about the relationship between
elements of the ring and conformal primaries are made in section 5.5. In section 5.6
we explain a simple algorithm for constructing elements of the ring — i.e. constructing
operators in K — and use this to solve the basis for five scalar fields.
5.1 Polynomial ring in particle momenta
To begin, we pass to momentum space and consider the Fourier transform of the scalar
fields, φi, (where i is a flavor index, such that φi and φj are indistinguishable if i = j),
φi(x) = Zd
d
p φei(p) e
i pµxµ
. (5.1)
An operator consisting of n distinct φi fields and k derivatives then takes the general form
φ1 · · · φn∂µ1· · · ∂µk ∼
Z
d
d
p1 · · · d
d
pn φe1(p1)· · · φen(pn)F
(n,k)
(p1, · · · , pn) exp i
Xn
i=1
p
µ
i
xµ
!
,
(5.2)
– 35 –

JHEP10(2017)199
where F
(n,k)
is a degree k polynomial in the n momenta {p
µ
i
}, i = 1, 2, · · · , n, whose form
depends on how the derivatives act in the operator; this is a one-to-one correspondence
between operators and such polynomials (up to a constant, F
(n,k)
is the Feynman rule in
momentum space). Because we are interested in Lorentz scalar operators, we are concerned
with polynomials invariant under an SO(d) symmetry acting on the Lorentz indices of the
{p
µ
i
}. That is, we are interested in the polynomial ring,24
MSO(d)
n = C[p
µ
1
, · · · , pµ
n
]
SO(d)
, (5.3)
where the superscript indicates we are imposing invariance under SO(d).
The effects of EOM and IBP lead to equivalence relations between polynomials. The
EOM ∂
2φ = 0 translates to p2
i = 0,25 and the vanishing of total derivatives ∂µ(. . .) = 0 is
the statement of momentum conservation, Pn
i=1 p
µ
i = 0. These define equivalence relations
O1 ∼ O2 + ∂
2φ O3 =⇒ F1({pi}) ∼ F2({pi}) + p2
i F3({pi}), (5.4)
O1 ∼ O2 + ∂µO
µ
3 =⇒ F1({pi}) ∼ F2({pi}) + X
i
p
µ
i
!
F
µ
3
({pi}). (5.5)
Such polynomial relations between elements of a ring are embodied in an ideal of the ring.
The equivalence class of polynomials under these two redundancies lie in the quotient ring
M
SO(d)
n,K =

C[p
µ
1
, · · · , pµ
n
]/hp
µ
1 + . . . + p
µ
n
, p2
1
, · · · , p2
n
i
SO(d)
, (5.6)
where h. . .i is the standard notation for an ideal, and the subscript K indicates EOM and
IBP equivalences are accounted for.
For the case of indistinguishable scalars, the Fourier coefficients φeiin eq. (5.2) become
identical, and the symmetry of the integral leads us to consider symmetric polynomials in
the indices 1, 2, · · · , n, namely polynomials invariant under Sn, where Sn acts by permutations of the n momenta. In this case, the result given in eq. (5.6) generalizes to
M
SO(d)×Sn
n,K =

C[p
µ
1
, · · · , pµ
n
]/hp
µ
1 + · · · + p
µ
n
, p2
1
, · · · , p2
n
i
SO(d)×Sn
. (5.7)
A word on notation. We denote the rings under consideration by MG
n,I
. Here, n refers
to the number of momenta in the ring. I denotes the operator space under consideration:
I = K is the operator basis with both EOM and IBP imposed; I = J is the set of operators
with only EOM imposed (remove p
µ
1 + · · · + p
µ
n from the ideals above); if I is empty we
impose neither EOM nor IBP, as in eq. (5.3). G denotes the symmetry group we impose
invariance under. Generically, G = (S)O(d) × Σ where (S)O(d) means either SO(d) or
O(d) and Σ ⊆ Sn is a permutation group acting on the momenta. We typically consider
24We work in the field C, although any characteristic zero field, such as R, is equally valid. We refer the
reader unfamiliar with commutative algebra to [38] for a primer that is relevant to our current application.
25We continue to consider Euclidean spacetime and assume complex momentum (note that for real
momenta, p
2 = 0 would force pµ = 0).
– 36 –

JHEP10(2017)199
the extremes Σ = Sn (all indistinguishable fields) or Σ being trivial (all distinguishable
fields). Finally, we work in the momentum grading scheme, where the p
µ
i
are degree one
and assigned a weight parameter t. The Hilbert series of the rings are denoted as HG
n,I
(t)
or H(MG
n,I
, t).
Translation to a ring of Lorentz invariants. A natural way to take Lorentz invariance into account is to work with a ring generated by the invariants, which include
the symmetric invariants sij ≡ pi µp
µ
j
, and the antisymmetric invariants pi1
pi2···pid
≡
µ1µ2···µdp
µ1
i1
p
µ2
i2
· · · p
µd
id
. Then any element in this ring is automatically Lorentz invariant.
However, this feature does not come without a cost. To simplify discussion, we impose
parity — O(d) invariance, as opposed to SO(d) — which eliminates all the antisymmetric
invariants involving the  tensor.
In d dimensions only d momenta can be linearly independent, which leads to nontrivial
relations among the sij . In particular, the Gram matrix


s11 s12 · · · s1n
s12 s22 · · · s2n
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
s1n s2n · · · snn


, (5.8)
is at most rank d. This dictates that any (d + 1) × (d + 1) sub-matrix has vanishing
determinant, which gives a set of nontrivial relations among the sij , called rank conditions
or Gram conditions. Denoting {∆} as the set of all (d + 1) × (d + 1) minors of the Gram
matrix, we have the ring isomorphism26
MO(d)
n = C[p
µ
1
, · · · , pµ
n
]
O(d) = C[{sij}]/h{∆}i. (5.9)
Clearly, {∆} is nontrivial only for the case n ≥ d + 1.
To study the effects of EOM and IBP, we begin with the case n ≤ d, such that there
are no Gram conditions to impose. Our initial ring has n(n + 1)/2 invariants sij . After
imposing EOM, sii = 0, and we are left with n(n−1)/2 Mandelstam invariants {sij , i < j}.
As we will always impose EOM, in the rest of this paper it is understood that the notation
sij has i 6= j, unless explicitly stated otherwise. Now our ring becomes
M
O(d)
n,J = C[{sij}] , n ≤ d . (5.10)
IBP is the statement of momentum conservation: Pn
i=1 p
µ
i = 0. Contracting this with
each of the p
µ
i
gives n equations of the form
Xi ≡
X
j6=i
sij = 0 . (5.11)
These n equations reduce the number of independent Mandelstam invariants to n(n−1)/2−
n = n(n − 3)/2. Alternatively, this reduction can be seen as the following: imposing IBP
26In the math literature, this result is known as the first and second fundamental theorems of invariant
theory.
– 37 –

JHEP10(2017)199
conditions means we can entirely eliminate one momenta, say p
µ
n, such that we can consider
only (n−1)(n−2)/2 Mandelstam invariants. Having done this, one relation between these
invariants remains — from p
2
n = 0 — such that the number of generators of the ring after
IBP becomes (n − 1)(n − 2)/2 − 1 = n(n − 3)/2.
The n equations in eq. (5.11) form the part of an ideal which accounts for IBP,
M
O(d)
n≤d,K =

C[{sij}]/hX1, . . . , Xni

(distinguishable), (5.12)
M
O(d)×Sn
n≤d,K =

C[{sij}]/hX1, . . . , Xni
Sn
(indistinguishable), (5.13)
where in the indistinguishable case, permutation invariance is imposed where Sn acts on
sij via σ ∈ Sn : sij → sσ(i)σ(j). For the distinguishable case, this module can be written as
a ring freely generated by n(n − 3)/2 Mandelstam invariants. For example, we can choose
M
O(d)
n≤d,K = C[{sij}] with 1 ≤ i < j ≤ n − 1, (i, j) 6= (n − 2, n − 1).
Let us now take n > d and consider the Gram conditions. Nominally we should expect
to see their effects when n = d+ 1. However, when n = d+ 1, the Gram condition that the
full (d + 1) × (d + 1) determinant vanishes follows from momentum conservation. Thus,
when considering IBP, Gram conditions only affect the case n ≥ d + 2.
When n ≥ d + 2, EOM, IBP and Gram conditions together imply the number of
independent generators is given by (d − 1)n − d(d + 1)/2. In this formula (d − 1)n is the
number of independent components of the n momenta after requiring them to be onshell (EOM), and d(d + 1)/2 is the number of generators of the Poincar´e group, each one
causing a relation between the components: d translations (IBP) and d(d − 1)/2 Lorentz
transformations. In summary, the dimensions for the rings are (note that n(n − 3)/2 =
n(d − 1) − d(d + 1)/2 at both n = d and n = d + 1.)
dim(MG
n,K) = ( 1
2
n(n − 3) for n ≤ d + 1
(d − 1)n −
1
2
d(d + 1) for n ≥ d
(5.14a)
dim(MG
n,J ) = ( 1
2
n(n − 1) for n ≤ d
(d − 1)n −
1
2
d(d − 1) for n ≥ d − 1
(5.14b)
where we have also included the dimensions for MG
n,J
, obtained by similar considerations.
Phrased in terms of our initial ring and ideal, the final quotient ring we are interested
in is,
M
O(d)×Σ
n,K =

C[{sij}]/hX1, . . . , Xn, {∆}iΣ, (5.15)
where Σ is a subgroup of Sn. As before, for the distinguishable case, the Xiin the ideal
can be used to eliminate n of the sij from the ring.
For the indistinguishable case, a useful result is that the sij decompose into Sn irreducible representations as
sij = sji, i 6= j ↔ V(n) ⊕ V(n−1,1) ⊕ V(n−2,2), (5.16)
– 38 –

JHEP10(2017)199
where the notation refers to the partition associated with a Young diagram. Together the
(n)⊕(n−1, 1) form the natural representation of Sn, with a basis given by the variables Xi
defined in eq. (5.11). IBP completely removes these components, by eq. (5.15). Thus, (up
to dealing with the additional Gram conditions), understanding the structure of this ring requires an understanding of the invariants of the (n−2, 2) representation of Sn; this is, unfortunately, an open and difficult mathematical problem (see e.g. [64] and references within).
5.2 Tour of the four point ring
A lot of the subtleties in the above can already be seen in the ring when n = 4, where it
is easy to identify the generators and relations between them. Thus, we consider the four
point ring MG
n=4,I with and without IBP, in all space-time dimensions, for distinguishable
and indistinguishable scalar particles, and imposing O(d) and SO(d) invariance. We pay
particular attention to the generators of the polynomial ring, the relations between them,
and how this leads to the Hilbert series.
(i) I = J , G = O(d), d ≥ 4. We begin with d ≥ 4 such that Gram conditions do
not play a role. Consider first the case we impose parity, O(d), and where the four scalars
are distinguishable. Our initial ring has n(n + 1)/2 = 10 invariants pi· pj ; after imposing
EOM we have n(n − 1)/2 = 6 Mandelstam invariants sij . Before imposing IBP, the ring is
freely generated by these invariants, and the Hilbert series reflects this
M
O(d≥4)
4,J = C[s12, s13, s14, s23, s24, s34] , (5.17a)
H
O(d≥4)
4,J =
1
(1−qs12 )(1−qs13 )(1−qs14 )(1−qs23 )(1−qs24 )(1−qs34 )
→
1
(1−t
2)6
, (5.17b)
where qsij are gradings introduced to count powers of the sij generators, and in the final
expression for the Hilbert series we grade by t, counting powers of derivatives as per the
previous section.
(ii) I = K, G = O(d), d ≥ 3. After imposing IBP conditions we have n(n − 3)/2 = 2
Mandelstam invariants. We use familiar notations {s12 =s34, s13 =s24, s23 =s14}≡ {s, t, u},
and then use the final IBP relation s + t + u = 0 to eliminate u. That is,
M
O(d≥3)
4,K = C[s, t] , (5.18a)
H
O(d≥3)
4,K =
1
(1 − qs)(1 − qt)
→
1
(1 − t
2)2
. (5.18b)
(iii) I = K, G = O(d), d = 2. In d = 2, we need to account for Gram conditions.
Requiring that every 3 × 3 sub-determinant of the Gram matrix,


0 s t u
s 0 u t
t u 0 s
u t s 0


,
– 39 –

JHEP10(2017)199
vanishes results in the condition stu = st(−s − t) = 0. That is,
M
O(2)
4,K = C[s, t]/hs
2
t + t
2
si, (5.19a)
H
O(2)
4,K =
1 − q
2
s
qt
(1 − qs)(1 − qt)
→
1 + t
2 + t4
1 − t
2
. (5.19b)
(A choice of ordering scheme appears in the first equality for the Hilbert series, see e.g. the
appendix in [38].)
The ring in eq. (5.19a) can be explicitly “solved” as follows. Change variables to
θ ≡ s − t and η ≡ s + t, then the ideal hη
3 − ηθ2
i implies we can always eliminate powers
of η cubic or higher, e.g. η
5 → η3
θ
2 → ηθ4
. In this way, the monomials θ
n
, ηθn, and η
2
θ
n
freely span the ring, giving the direct sum decomposition
M
O(2)
4,K = C[s, t]/hs
2
t + t
2
si =

1 ⊕ η ⊕ η
2

C[θ] . (5.20)
The existence of such a direct sum decomposition is a special property of so-called CohenMacaulay rings, which we discuss in section 5.4. In the language of section 5.4, we say
that M
O(2)
4,K
is a freely generated module over C[θ], with a basis for the module given by
{1, η, η2}.
(iv) I = J , G = O(d) × S4, d ≥ 4. Still imposing parity, we now turn to the
indistinguishable cases. Imposing only EOM, the ring is
M
O(d≥4)×S4
4,J = C[s12, s13, s14, s23, s24, s34]
S4
, (5.21a)
H
O(d≥4)×S4
4,J =
1 + t
6 + t8 + t10 + t12 + t18
(1 − t
2) (1 − t4)
2
(1 − t
6)
2
(1 − t
8)
. (5.21b)
We give the details on the consequences of the S4 invariance of the ring in eq. (5.21a)
(which is not straightforward) and how it leads to the above Hilbert series in appendix E
(obtaining just the Hilbert series is, however, relatively simple).
(v) I = K, G = O(d) × S4, d ≥ 3. Interestingly, further imposing IBP greatly simplifies the generator problem for indistinguishable particles. We again work with {s, t, u},
subject to s + t + u = 0. Special to n = 4, permutations in S4 of the momenta indices become simple permutations in S3 of the Mandelstam invariants {s, t, u}. Hence, we construct
polynomials invariant under S3 permutations of s, t, u. Such a ring is freely generated by
the symmetric polynomials, e1 ≡ s + t + u, e2 ≡ st + su + tu, and e3 ≡ stu. Momentum
conservation simply removes the generator e1. That is,
M
O(d≥3)×S4
4,K =

C[s, t, u]/hs + t + ui
S3(s,t,u)
= C[e1, e2, e3]/he1i = C[e2, e3] , (5.22a)
H
O(d≥3)×S4
4,K =
1
(1 − qe2)(1 − qe3)
→
1
(1 − t
4)(1 − t6)
. (5.22b)
where, similar to above, qe2and qe3are gradings introduced to count powers of the e2 =
st + su + tu and e3 = stu generators.
– 40 –

JHEP10(2017)199
(vi) I = K, G = O(2) × S4, d = 2. In d = 2, the Gram constraint stu = 0 simply
sets e3 = 0. That is,
M
O(2)×S4
4,K = C[e2] , (5.23a)
H
O(2)×S4
4,K =
1
(1 − qe2)
→
1
(1 − t
4)
. (5.23b)
(vii) I = K, G = SO(d) × Σ. Finally, we omit parity and impose SO(d), rather than
O(d), invariance. This means invariants involving the epsilon tensor are now available,
pi1
pi2···pid
≡ µ1µ2...µdp
µ1
i1
p
µ2
i2
. . . p
µd
id
(5.24)
However, only one power of the epsilon tensor can appear in any element of the ring,
because of the relation
µ1...µdν1...νd =
