---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-009-chunks-46-50
section_title: "chunk of 120 liness 46-50"
pages: 46-50
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
less combinations (D(ν1
. . .Dνl−1F
I
νl)µ
)tracefree (i.e., η
ν1ν2 (D(ν1
. . .Dνl−1F
I
νl)µ
)tracefree =
0) and the traces D(ν1. . .Dνl−2Dλ)F
Iλ
µ
[203]. Second the covariant derivatives D(s1
. . .Dsl)ψ
i
of the matter fields are replaced by D(s1. . .Dsl)ψˆiand
D(ν1. . .Dνl−1)Lˆ
i
for matter fields ψˆi with first order equations and by D(s1. . .Dsl)ψ˜i,
D(s1. . .Dsl−1D0)ψ˜i, D(ν1. . .Dνl−2)L˜
i
for matter fields ψ˜i with second order field equations. The Xu
A are then the coordinates (D(ν1
. . .Dνl−1F
I
νl)µ
)tracefree, D(s1. . .Dsl)ψˆi,
D(s1. . .Dsl)ψ˜i, D(s1. . .Dsl−1D0)ψ˜i
. Other splits are of course available.
In the algebra
K
R = Ω(Rn
) ⊗ F R ⊗ Λ(C) (8.9)
the differential γ reads
γ = eCIρ
R
(eI ) + e
2
C
JCI
fIJ
K ∂
∂CK
(8.10)
where the ρ
R(eI ) are the infinitesimal generators in the representation ρR,
ρ
R
(eI ) = −T
u
Iv X
v
A
∂
∂Xu
A
. (8.11)
The representations of G which occur in F and F
R are the same ones, but with a
smaller multiplicity in F
R. One can thus identify the cohomology of s with the Liealgebra cohomology of G, with coefficients in the representation ρ
R. The difference
between H(s) and H(γ) lies only in the space of coefficients.
8.4 Whitehead’s theorem
In order to proceed, we shall now assume that the gauge group G is the direct product
of a compact abelian group G0 times a semi-simple group G1. Thus, G = G0 × G1,
with G0 = (U(1))q. This assumption on G was not necessary for the previous analysis,
but is used for the subsequent developments since in this case one has complete results
on the Lie algebra cohomology. On these conditions, it can then be shown that any
finite-dimensional representation of G is completely reducible [60].
We can now follow the standard literature (e.g. [121]). For any representation
space V with representation ρ, let Vρ=0 be the invariant subspace of V carrying the
trivial representation, which may occur several times (v ∈ Vρ=0 ⇒ ρ(eI )v = 0 ∀I).
Note that the space Λ(C) of ghost polynomials is a representation of G for
ρ
C
(eI ) = −C
J
fIJ
K ∂
∂CK
.
(With the above interpretation of the C
I
, it is the extension of the coadjoint representation to ΛG
∗
.) The total representation on V ⊗ Λ(C) is ρ
T
(eI ) = ρ(eI ) + ρ
C(eI ).
It satisfies
n
γ,
∂
∂CI
o
= eρT(eI ), [γ, ρT(eI )] = 0, (8.12)
64

the first relation following by direct computation, the second one from the first and
γ
2 = 0. Hence the cohomology H(γ,(V ⊗ Λ(C))ρ
T =0) is well defined. We can write
γ = eCIρ(eI ) + e
2
C
I
ρ
C
(eI ) = eCIρ
T
(eI ) + ˆγ ,
where ˆγ is the restriction of γ to Λ(C), up to the sign:
γˆ =
e
2
C
ICJ
fIJ
K ∂
∂CK
.
It follows that
H(γ,(V ⊗ Λ(C))ρT =0) ≃ H(ˆγ,(V ⊗ Λ(C))ρT =0). (8.13)
Note that we also have,
n
γ, ˆ
∂
∂CI
o
= −eρC(eI ), [ˆγ, ρC(eI )] = 0. (8.14)
The first mathematical result that we shall need reduces the problem of computing
the Lie algebra cohomology of G with coefficients in V to that of finding the invariant
subspace Vρ=0 and computing the Lie algebra cohomology of G with coefficients in
the trivial, one-dimensional, representation.
Theorem 8.1 (i) H(γ, V ⊗ Λ(C)) is isomorphic to H(γ,(V ⊗ Λ(C))ρT =0). In particular, H(ˆγ,Λ(C)) is isomorphic to Λ(C)ρC=0.
(ii) H(γ,(V ⊗ Λ(C))ρT =0) is isomorphic to Vρ=0 ⊗ Λ(C)ρC=0.
The proof of this theorem is given in the appendix 8.A. The result H(γ,(V ⊗
Λ(C)) ≃ Vρ=0 ⊗ H(ˆγ,Λ(C)) is known as Whitehead’s theorem.
To determine the cohomology of s, we thus need to determine on the one hand
the invariant monomials in the Xu
A, which depends on the precise form of the matter
field representations and which will not be discussed here; and on the other hand,
H(ˆγ,Λ(C)) ≃ Λ(C)ρC =0. This latter cohomology is known as the Lie algebra cohomology of G and is discussed in the next section.
8.5 Lie algebra cohomology - Primitive elements
We shall only give the results (in ghost notations), without proof. We refer to the
mathematical literature for the details [162, 121].
The cohomology Hg(ˆγ,Λ(C)) can be described in terms of particular ghost polynomials θr(C) representing the so-called primitive elements. These are in bijective
correspondence with the independent Casimir operators Or,
Or = d
I1...Im(r) δI1
. . .δIm(r), r = 1, . . ., rank(G). (8.15)
The d
I1...Im(r) are symmetric invariant tensors,
mX(r)
i=1
fJL
Kd
I1...Ii−1LIi+1...Im(r) = 0, (8.16)
65

while δI = ρ(eI ) for some representation ρ(eI ) of G. The ghost polynomial θr(C)
corresponding to Or is homogeneous of degree 2m(r) − 1, and given by
θr(C) = (−e)
m(r)−1 m(r)!(m(r) − 1)!
2m(r)−1(2m(r) − 1)! fI1...I2m(r)−1C
I1
. . . CI2m(r)−1,
fI1J1...Im(r)−1Jm(r)−1Km(r) = dK1...Km(r)−1[Km(r)fI1J1
K1
. . .fIm(r)−1Jm(r)−1]
Km(r)−1
(8.17) .
This definition of θr(C) involves, for later purpose, a normalization factor containing
both the gauge coupling constant and the order m(r) of Or. The dK1...Km(r)arise from
the invariant symmetric tensors in (8.15) by lowering the indices with the invertible
metric gIJ obtained by adding the Killing metrics for each simple factor, trivially
extended to the whole of G, and with the identity for an abelian δI . Using an appropriate (possibly complex) matrix representation {TI} of G (cf. example below), θr(C)
can also be written as
θr(C) = (−e)
m(r)−1 m(r)!(m(r) − 1)!
(2m(r) − 1)! Tr(C
2m(r)−1
), C = C
ITI . (8.18)
Indeed, using that the C
I anticommute and that {TI} represents G ([TI , TJ] =
fIJ
KTK), one easily verifies that (8.18) agrees with (8.17) for
dI1...Im(r) = Tr[T(I1. . .TIm(r)
)
] .
Those θr(C) with degree 1 coincide with the abelian ghost fields (if any), in accordance with the above definitions: the abelian elements of G count among the Casimir
operators as they commute with all the other elements of G. We thus set
{θr(C) : m(r) = 1} = {abelian ghosts}. (8.19)
Note that this is consistent with (8.18), as it corresponds to the choice {TI} =
{0, . . ., 0, 1, 0, . . ., 0}, where one of the abelian elements of G is represented by the
number 1, while all the other elements of G are represented by 0.
Each θr(C) is ˆγ closed, as is easily verified using the matrix notation (8.18),
γˆ Tr(C
2m−1
) = e Tr(C
2m) = 0,
where the first equality holds due to ˆγC = eC2 and the second equality holds because
the trace of any even power of a Grassmann odd matrix vanishes. The cohomology
of ˆγ is generated precisely by the θr(C), i.e., the corresponding cohomology classes
are represented by polynomials in the θr(C), and no nonvanishing polynomial of the
θr(C) is cohomologically trivial,
γhˆ (C) = 0 ⇔ h(C) = P(θ(C)) + ˆγg(C) ;
P(θ(C)) = ˆγg(C) ⇔ P = 0. (8.20)
Note that the θr(C) anticommute because they are homogeneous polynomials of
odd degree in the ghost fields. Therefore the dimension of the cohomology of ˆγ is
66

2
rank(G)
. Note also that the highest nontrivial cohomology class (i.e., the one with
highest ghost number) is represented by the product of all the θr(C). This product
is always proportional to the product of all the ghost fields (see, e.g., [63]), and has
thus ghost number equal to the dimension of G,
rank
Y
(G)
r=1
θr(C) ∝
dim
Y
(G)
I=1
C
I
. (8.21)
Example 1. Let us spell out the result for the gauge group of the standard model,
G = U(1) × SU(2) × SU(3). The U(1)-ghost is a θ by itself, see (8.19). We set
θ1(C) = U(1)-ghost.
SU(2) has only one Casimir operator which has order 2. The corresponding θ has
thus degree 3 and is given by
θ2(C) = −
esu(2)
3
Trsu(2)(C
3
),
with C = C
ITI , {TI} = {0, iσα, 0, . . ., 0} where the zeros represent u(1) and su(3),
and σα are the Pauli matrices.
SU(3) has two independent Casimir operators, with degree 2 and 3 respectively.
This gives two additional θ’s of degree 3 and 5 respectively,
θ3(C) = −
esu(3)
3
Trsu(3)(C
3
), θ4(C) =
e
2
su(3)
10
Trsu(3)(C
5
),
with {TI} = {0, 0, 0, 0, iλa} where λa are the Gell-Mann matrices.
A complete list of inequivalent representatives of H(ˆγ,Λ(C)) is:
ghost number representatives of H(ˆγ,Λ(C))
0 1
1 θ1
3 θ2 , θ3
4 θ1θ2 , θ1θ3
5 θ4
6 θ2θ3 , θ1θ4
7 θ1θ2θ3
8 θ2θ4 , θ3θ4
9 θ1θ2θ4 , θ1θ3θ4
11 θ2θ3θ4
12 θ1θ2θ3θ4
67

Example 2. Let us denote by C
Ia
the ghosts of the abelian factors, Ia = 1, . . ., l.
A basis of the first cohomology groups Hg(ˆγ,Λ(C)) (g = 0, 1, 2) is given by (i) 1 for
g = 0; (ii) C
Ia
, with Ia = 1, . . ., l, for g = 1; and (iii) C
IaCJa
, with Ia < Ja, for g = 2.
In particular, H1(ˆγ,Λ(C)) and H2(ˆγ,Λ(C)) are trivial if there is no abelian factor.
For a compact group, a basis for H3(ˆγ,Λ(C)) is given by C
IaCJaCKa (Ia < Ja < Ka)
and fIsJsKsC
IsCJsCKs ≡ TrGsC3
, where s runs over the simple factors Gs in G.
8.6 Implications for the renormalization of local gauge invariant operators
Class I local operators are defined as local, non integrated, gauge invariant operators
(built out of the gauge potentials and the matter fields) that are linearly independent,
even when the gauge covariant equations of motions are used [158, 152, 90]. In
the absence of anomalies, it can be shown that these operators only mix, under
renormalization, with BRST closed local operators (built out of all the fields and
antifields). BRST exact operators are called class II operators. They can be shown
not to contribute to the physical S matrix and to renormalize only among themselves.
The question is then whether class I operators can only mix with class I operators
and class II operators under renormalization.
That the answer is affirmative follows from lemma 8.1 in the case of ghost number
0. Indeed, the γ cohomology in the space of forms in the Xu
A, (i.e., combinations of
the covariant derivatives of the field strength components and the matter field components not constrained by the equations of motions) reduces to the gauge invariants
in these variables. This is precisely the required statement that class I operators give
a basis of the BRST cohomology H0,∗(s, Ω) in ghost number 0.
The statement was first proved in [152]. A different proof has been given in [135].
8.7 Appendix 8.A: Proof of theorem 8.1
Our proof of theorem 8.1 uses ghost notations.
(i) Let us first of all prove general relations for a completely reducible representation commuting with a differential, i.e., take into account only the second relation of
(8.12). This relation implies that the representation (ρ
T
)
#(eI ) induced in cohomology
by (ρ
T
)
#(eI )[a] = [ρT
(eI )a] is well defined. The induced representation is completely
reducible: since the space of γ cocycles Z is stable under ρ
T
(eI ), there exists a stable subspace E ⊂ V ⊗ Λ(C), such that V ⊗ Λ(C) = Z ⊕ E. Similarly, because
the space of γ coboundaries B is stable under ρ
T
(eI ), there exists a stable subspace
F ⊂ Z such that Z = F ⊕ B. It follows that H(γ, V ⊗ Λ(C)) is isomorphic to F.
Since F is completely reducible for ρ
T
(eI ), so is H(γ, V ⊗Λ(C)) for (ρ
T
)
#(eI ). Complete reducibility also implies that Z(ρ
T
(V ⊗ Λ(C))) = Z ∩ ρ
T
(V ⊗ Λ(C)) = ρ
TZ.
This means that H(γ, ρT(V ⊗ Λ(C))) ⊂ (ρ
T
)
#H(γ, V ⊗ Λ(C)). In the same way,
H(γ,(V ⊗ Λ(C))ρT =0) ⊂ H(γ, V ⊗ Λ(C))(ρT )#=0. Complete reducibility of ρ
T
then
implies H(γ, V ⊗ Λ(C)) = H(γ,(V ⊗ Λ(C))ρ
T =0) ⊕ H(γ, ρT
(V ⊗ Λ(C))), while complete reducibility of (ρ
T
)
# implies H(γ, V ⊗ Λ(C)) = H(γ, V ⊗ Λ(C))(ρ
T )#=0 ⊕
68

(ρ
T
)
#H(γ, V ⊗Λ(C)). It follows that H(γ,(V ⊗Λ(C))ρ
T =0) = H(γ, V ⊗Λ(C))(ρ
T )#=0
and H(γ, ρT(V ⊗ Λ(C))) = (ρ
T
)
#H(γ, V ⊗ Λ(C)). Using now the first relation of (8.12), it follows that (ρ
T
)
# = 0 so that H(γ, ρT
(V ⊗ Λ(C))) = 0 and
H(γ, V ⊗ Λ(C)) = H(γ,(V ⊗ Λ(C))ρC=0). This proves the first part of (i).
For the second part, we note that in Λ(C), the representation ρ
C(eI ) reduces
to the representation of the semi-simple factor. Let us denote the generators of
this factor by ea and its representation on Λ(C) by ρ
C(ea). This representation is
completely reducible, because defining properties of semi-simple Lia algebras are (a)
the Killing metric gab = fac
d
fbd
c
is invertible; (b) it is the direct sum of simple ideals,
(a Lie algebra being simple if it is non abelian and contains no proper non trivial
ideals); (c) all its representations in finite dimensional vector spaces are completely
reducible [60]. This proves then the second part by the same reasoning as above with
V = ρ = 0, respectively (8.14) instead of (8.12).
(ii) Λ(C) = Λ(C)ρC=0 ⊕ ρ
CΛ(C) implies (V ⊗ Λ(C))ρ
T =0 = Vρ=0 ⊗ Λ(C)ρC=0 ⊕
(V ⊗ ρ
CΛ(C))ρT =0. Because it follows from [ˆγ, ρT
] = 0 = [ˆγ, ρC] = [ˆγ, ρ] that all
the spaces are stable under ˆγ, the K¨unneth formula gives H(ˆγ,(V ⊗ Λ(C))ρT =0) =
Vρ=0 ⊗ H(ˆγ,Λ(C)ρC=0) ⊕ H(ˆγ,(V ⊗ ρ
CΛ(C))ρ
T =0). The result (ii) then follows from
(8.13) and ˆγ = −
e
2C
IρC(eI ), if we can show that H(ˆγ,(V ⊗ ρCΛ(C))ρ
T =0) = 0.
The contracting homotopy that allows to prove H(ˆγ, ρCΛ(C)) = 0 can be constructed explicitely as follows. Define the Casimir operator Γ = 1
2
g
abρC(ea)ρC(eb),
where g
ab is the inverse of the Killing metric associated to the semi-simple Lie subalgebra of G. From the complete skew symmetry of the structure constants lowered
or raised through the Killing metric or its inverse (this being a consequence of the
Jacobi identity), it follows that this operator commutes with all the operators of the
representation, [Γ, ρC(ea)] = 0, while the first relation of (8.14) implies that [ˆγ, Γ] = 0.
A property of semi-simple Lie algebras is that the Casimir operator Γ is invertible on ρ
CΛ(C). Obviously, in this case, [Γ−1
, ρC(ea)] = 0 and [ˆγ, Γ
−1
] = 0. Take
a ∈ ρ
CΛ(C), with ˆγa = 0. We have a = ΓΓ−1a = −
1
2
g
ab{γ, ˆ
∂
∂Ca }ρ
C(eb)Γ−1a =
−γρˆ
C(eb)
1
2
g
ab ∂
∂Ca Γ
−1a, where we have used in addition gab[
∂
∂Ca , ρC(eb)] = 0, as follows from the first relation of (8.14) and the graded Jacobi identity for the graded
commutator of operators. Hence, H(ˆγ, ρCΛ(C)) = 0.
Similarly, let a = v⊗b, where b ∈ ρ
CΛ(C), with γa = 0 = eCIρ(eI )v⊗b−e(−)v
v⊗
γbˆ and ρ
T
(eI )a = 0 = ρ(eI )v⊗b+v⊗ρ(eI )b. We have a = −v⊗(ˆγρC(eb)
1
2
g
ab ∂
∂Ca Γ
−1
b+
ρ
C(eb)
1
2
g
ab ∂
∂Ca Γ
−1γbˆ ) = γρC(eb)
1
2
g
ab ∂
∂Ca Γ
−1
(v ⊗ b). Furthermore, direct computation using skew symmetry of structure constants with lifted indices shows that
[ρ
T
(eI ), ρC(eb)
1
2
g
ab ∂
∂Ca Γ
−1
] = 0, which proves that H(ˆγ,(V ⊗ ρ
CΛ(C))ρ
T =0 = 0 and
thus (ii).
69

9 Descent equations: H(s|d)
9.1 Introduction
The descent equation technique is a powerful tool to calculate H(s|d) which we shall
use below. Its usefulness rests on the fact that it relates H(s|d) to H(s) which is
often much simpler than H(s|d) - and which we have determined.
In subsections 9.2, 9.3 and 9.4, we shall review general properties of the descent
equations and work out the relation between H(s|d) and H(s) in detail. Our only
assumption for doing so will be that in the space of local forms under study, the
cohomology of d is trivial at all form-degrees p = 1, . . ., n − 1 and is represented at
p = 0 by pure numbers,
H
p
(d) = δ
p
0 R for p < n. (9.1)
Since this is the only assumption being made at this stage, the considerations in
subsections 9.2 through 9.4 are not restricted to gauge theories of the Yang-Mills
type but apply whenever (9.1) is fulfilled.
In the case of theories of the Yang-Mills type (in R
n
), the considerations apply in
the space of local smooth forms or in the space of local polynomial forms, provided
one allows for an explicit x-dependence. Indeed, the algebraic Poincar´e lemma guarantees then that 9.1 holds (theorem 4.2). Although our ultimate goal is to cover the
polynomial (or formal power series) case, such a restriction is not necessary in this
section. The considerations are also valid in subalgebras of the algebra of local forms
for which 9.1 remains true.
However the considerations of this section do not immediately apply, for instance,
if no explicit spacetime coordinate dependence is allowed. In this case, the cohomology of d is non-trivial in degrees 6= 0 and contains the constant forms (see theorem
4.3). It turns out, however, that the constant forms cannot come in the way, so that
the same descent equation techniques in fact apply. This is explained in subsection
9.5.
Finally, we carry out the explicit derivation of the descent equations in the case
of the differential s, but a similar discussion applies to γ or δ (or, for that matter,
any differential D such that Dd + dD = 0). In fact, this tool has already been used
in section 6 for the mod d cohomology of δ, to prove the isomorphism H
p
k
(δ|d) ≃
H
p−1
k−1
(δ|d) for p > 1, k > 1. The same techniques can be followed for H(s|d) (or
H(γ|d)), with, however, one complication. While one had Hk(δ) = 0 (k > 0) for δ,
the cohomology of s is non trivial. As a result, while it is easy to “go down” the
descent (because this uses the triviality of d – see below), it is more intricate to “go
up”.
9.2 General properties of the descent equations
We shall now review the derivation and some basic properties of the descent equations,
assuming that (9.1) holds.
70

Derivation of the descent equations. Let ω
m be a cocycle of H∗,m(s|d),
sωm + dωm−1 = 0. (9.2)
Two cocycles are equivalent in H∗,m(s|d) when they differ by a trivial solution of the
consistency condition,
ω
m ∼ ω′m ⇔ ωm − ω′m = sηm + dηm−1
. (9.3)
Applying s to Eq. (9.2) yields d(sωm−1) = 0 (due to s
2 = 0 and sd + ds = 0),
i.e., sωm−1is a d-closed (m − 1)-form. Let us assume that m − 1 > 0 (the case
m − 1 = 0 is treated below). Using (9.1), we conclude that sωm−1is d-exact, i.e.,
there is an (m − 2)-form such that sωm−1 + dωm−2 = 0. Hence, ω
m−1
is a cocycle of
H∗,m−1(s|d). Moreover, due to the ambiguity (9.3) in ω
m, ωm−1
is also determined
only up to a coboundary of H∗,m−1(s|d). Indeed, when ω
m solves Eq. (9.2), then
ω
′m = ωm+sηm+dηm−1
fulfills sω′m+dω′m−1 = 0 with ω
′m−1 = ωm−1+sηm−1+dηm−2
.
Now, two things can happen:
(a) either ω
m−1
is trivial in H∗,m−1(s|d), ω
m−1 = sηm−1 + dηm−2
; then we can
substitute ω
′m−1 = ωm−1 − sηm−1 − dηm−2 = 0 and ω′m = ωm − dηm−1
for ω
m−1 and
ω
m respectively and obtain sω′m = 0; we say that ωm has a trivial descent;
(b) or ω
m−1
is nontrivial in H∗,m−1(s|d); then there is no way to make ω
m sinvariant by adding a trivial solution to it; we say that ω
m has a nontrivial descent.
In case (b), we treat sωm−1 + dωm−2 = 0 as Eq. (9.2) before: acting with s on it
gives d(sωm−2) = 0; if m − 2 6= 0, this implies sωm−2 + dωm−3 = 0 for some (m − 3)-
form thanks to (9.1). Again there are two possibilities: either ω
m−2
is trivial and can
be removed through suitable redefinitions such that sω′m−1 = 0; or it is nontrivial.
In the latter case one continues the procedure until one arrives at sωm = 0 at some
nonvanishing form-degree m (possibly after suitable redefinitions), or until the formdegree drops to zero and one gets the equation d(sω0
) = 0.
From the equation d(sω0) = 0, one derives, using once again (9.1), sω0 = α for
some constant α ∈ R. If one assumes that the equations of motion are consistent -
which one better does! - , then α must vanish and the conclusion is the same as in the
previous case. This is seen by decomposing sω0 = α into pieces with definite antifield
number and pure ghost number. Since α is a pure number and has thus vanishing
antifield number and pure ghost number, the decomposition yields in particular the
equation δa = α where a is the piece contained in ω
0 which has antifield number 1
and pure ghost number 0. Due to δa ≈ 0, this makes only sense if α = 0 because
otherwise the equations of motion would be inconsistent (as one could have, e.g.,
0 = 1 on-shell9).
9Such an inconsistency would arise, for instance, if one had a neutral scalar field Φ with Lagrangian L = Φ. This Lagrangian yields the equation of motion 1 = 0 and must be excluded.
Having 1 = sω would of course completely kill the cohomology of s. We have not investigated
whether inconsistent Lagrangians (in the above sense) are eliminated by the general conditions imposed on L in the introduction, and so, we make the assumption separately. Note that a similar
difficulty does not arise in the descent associated with γ; an equation like 1 = γω is simply impossible, independently of the Lagrangian, because 1 has vanishing pure ghost number while γω has
pure ghost number equal to or greater than 1. For s, the relevant grading is the total ghost number
and can be negative.
71

We conclude: when (9.1) holds, Eq. (9.2) implies in physically meaningful theories
