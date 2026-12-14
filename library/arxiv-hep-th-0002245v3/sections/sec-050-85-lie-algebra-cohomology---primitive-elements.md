---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-050-85-lie-algebra-cohomology---primitive-elements
section_title: "Lie algebra cohomology - Primitive elements"
section_number: 8.5
pages: 66-69
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
We shall only give the results (in ghost notations), without proof. We refer to the
mathematical literature for the details [162, 121].
The cohomology H g(ˆγ, Λ( C)) can be described in terms of particular ghost poly-
nomials θr(C) representing the so-called primitive elements. These are in bijective
correspondence with the independent Casimir operators Or,
Or =dI1...Im(r)δI1...δ Im(r), r = 1,...,rank (G). (8.15)
The dI1...Im(r) are symmetric invariant tensors,
m(r)∑
i=1
fJ L
KdI1...Ii−1LIi+1...Im(r) = 0, (8.16)
while δI = ρ(eI) for some representation ρ(eI ) of G. The ghost polynomial θr(C)
corresponding to Or is homogeneous of degree 2 m(r) − 1, and given by
θr(C) = ( −e)m(r)−1 m(r)!(m(r) − 1)!
2m(r)−1(2m(r) − 1)!fI1...I2m(r)−1C I1...C I2m(r)−1 ,
fI1J1...Im(r)−1Jm(r)−1Km(r) =dK1...Km(r)−1[Km(r)fI1J1
K1...f Im(r)−1Jm(r)−1]
Km(r)−1 .(8.17)
This deﬁnition of θr(C) involves, for later purpose, a normalization factor conta ining
both the gauge coupling constant and the order m(r) of Or. The dK1...Km(r) arise from
the invariant symmetric tensors in (8.15) by lowering the in dices with the invertible
metric gIJ obtained by adding the Killing metrics for each simple facto r, trivially
extended to the whole of G, and with the identity for an abelian δI. Using an appro-
priate (possibly complex) matrix representation {TI} of G (cf. example below), θr(C)
can also be written as
θr(C) = ( −e)m(r)−1 m(r)!(m(r) − 1)!
(2m(r) − 1)! Tr(C 2m(r)−1), C =C ITI . (8.18)
Indeed, using that the C I anticommute and that {TI} represents G ([TI,T J] =
fIJ
KTK), one easily veriﬁes that (8.18) agrees with (8.17) for
dI1...Im(r) = Tr[T(I1...T Im(r))] .
Those θr(C) with degree 1 coincide with the abelian ghost ﬁelds (if any) , in accor-
dance with the above deﬁnitions: the abelian elements of G count among the Casimir
operators as they commute with all the other elements of G. We thus set
{θr(C) : m(r) = 1 } = {abelian ghosts }. (8.19)
Note that this is consistent with (8.18), as it corresponds t o the choice {TI} =
{0,..., 0, 1, 0,..., 0}, where one of the abelian elements of G is represented by the
number 1, while all the other elements of G are represented by 0.
Eachθr(C) is ˆγ closed, as is easily veriﬁed using the matrix notation (8.18 ),
ˆγ Tr(C 2m−1) = e Tr(C 2m) = 0,
where the ﬁrst equality holds due to ˆ γC =eC 2 and the second equality holds because
the trace of any even power of a Grassmann odd matrix vanishes . The cohomology
of ˆγ is generated precisely by the θr(C), i.e., the corresponding cohomology classes
are represented by polynomials in the θr(C), and no nonvanishing polynomial of the
θr(C) is cohomologically trivial,
ˆγh(C) = 0 ⇔ h(C) = P (θ(C)) + ˆγg(C) ;
P (θ(C)) = ˆγg(C) ⇔ P = 0. (8.20)
Note that the θr(C) anticommute because they are homogeneous polynomials of
odd degree in the ghost ﬁelds. Therefore the dimension of the cohomology of ˆγ is
2 rank(G). Note also that the highest nontrivial cohomology class (i. e., the one with
highest ghost number) is represented by the product of all th e θr(C). This product
is always proportional to the product of all the ghost ﬁelds ( see, e.g., [63]), and has
thus ghost number equal to the dimension of G,
rank(G)∏
r=1
θr(C) ∝
dim(G)∏
I=1
C I. (8.21)
Example 1. Let us spell out the result for the gauge group of the standard model,
G =U(1) ×SU (2) ×SU (3). The U(1)-ghost is a θ by itself, see (8.19). We set
θ1(C) = U(1)-ghost.
SU (2) has only one Casimir operator which has order 2. The corre spondingθ has
thus degree 3 and is given by
θ2(C) = −esu(2)
3 Trsu(2)(C 3),
with C = C ITI, {TI} = {0, iσα, 0,..., 0} where the zeros represent u(1) and su(3),
and σα are the Pauli matrices.
SU (3) has two independent Casimir operators, with degree 2 and 3 respectively.
This gives two additional θ’s of degree 3 and 5 respectively,
θ3(C) = −esu(3)
3 Trsu(3)(C 3), θ 4(C) =
e2
su(3)
10 Trsu(3)(C 5),
with {TI} = {0, 0, 0, 0, iλa} where λa are the Gell-Mann matrices.
A complete list of inequivalent representatives of H(ˆγ, Λ( C)) is:
ghost number representatives of H(ˆγ, Λ( C))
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
Example 2. Let us denote by C Ia the ghosts of the abelian factors, Ia = 1,...,l .
A basis of the ﬁrst cohomology groups H g(ˆγ, Λ( C)) (g = 0, 1, 2) is given by (i) 1 for
g = 0; (ii) C Ia, with Ia = 1,...,l , for g = 1; and (iii) C IaC Ja, with Ia<J a, for g = 2.
In particular, H 1(ˆγ, Λ( C)) and H 2(ˆγ, Λ( C)) are trivial if there is no abelian factor.
For a compact group, a basis for H 3(ˆγ, Λ( C)) is given by C IaC JaC Ka (Ia<J a <K a)
and fIsJsKsC IsC JsC Ks ≡ TrGsC 3, where s runs over the simple factors Gs in G.
