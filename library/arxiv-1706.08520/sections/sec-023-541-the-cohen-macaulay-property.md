---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-023-541-the-cohen-macaulay-property
section_title: "The Cohen-Macaulay property"
section_number: 5.4.1
pages: 46-49
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
n,I. However, the Cohen-Macaulay property generally breaks down when spin is involved,
as a result of polarization tensors.
5.4.1 The Cohen-Macaulay property
We begin by reviewing some relevant results from invariant theory [65–67]. LetR be a
graded ring whose coordinates form a representation of some symmetry groupG and let
RG denote the subring consisting ofG-invariant elements ofR. For the groupsG under
consideration, a fundamental result is thatRG is ﬁnitely generated, meaning allf∈ RG
can be expressed as polynomials in some ﬁnite set of generators. In general there may be
relations among the generators, so that we are not guaranteed thatf can be expressed
uniquely from the generators.
Withinthegenerators, itisalwayspossibletoidentifyaset {θ1,...,θ m},m = dim(RG),
ofhomogeneouselementswhicharealgebraicallyindependentandtheirfreelygeneratedring
C[θ1,...,θ m] forms a subring ofRG. RG can therefore be taken as a ﬁnitely generated mod-
ule over C[θ1,...,θ m]. The set{θ1,...,θ m} is called ahomogeneous system of parameters
(HSOP). Note that a choice of HSOP is by no means unique (a simple example: we could
equally well have chosen{θ2
1,θ 2,...,θ m} as a HSOP).
The basic problem is to identify some HSOP and then determine the structure ofRG
as a module overC[θ1,...,θ m]. Broadly speaking, this entails (1) ﬁnding the rest of the
generators and (2) classifying the algebraic relations between generators (including relations
amongrelations, calledsyzygies). If RG isa freemoduleover C[θ1,...,θ m]task(2)isgreatly
– 44 –
simpliﬁed, because it implies thatRG has the decomposition
RG =
s⨁
i=1
ηiC[θ1,...,θ m]. (5.32)
In other words, everyg∈RG can be expresseduniquely as a linear combination of theηi
with coeﬃcients inC[θ1,...,θ m]: g =∑s
i=1fi(θ1,...,θ m)ηi. In such a case,RG is said to be
Cohen-Macaulay, andthedecompositionineq.(5.32)iscalledaHironakadecomposition[65,
66]. This decomposition shows that CM rings very much resemble vector spaces.
In the decomposition in eq. (5.32) theθ1,...,θ m are calledprimary invariantsand the
theη1,...,η s secondary invariants.27 In terms of operators, the secondary invariants behave
likeseedoperators—like φn oraparityviolatingtermsuchas ϵµ1µ2µ3∂µ1α1α2φ∂µ2α3φ∂µ3φ∂α1α2α3φ
in d = 3 (ϵsym in eq. (5.27a))—upon which we can add momenta in the form ofn-point
Mandelstam variables (the primary invariants).
Given a Hironaka decomposition, it is trivial to write down the Hilbert series. Deﬁning
di≡ deg(θi) and ej≡ deg(ηj), we have
H(RG,t ) =
∑s
j=1tej
∏m
i=1(1−tdi). (5.33)
Importantly, the numerator is a sum of strictly positive terms. For a ring which is not CM,
syzygies can lead to negative terms in the numerator (with the denominator chosen in the
form to reﬂect the HSOP, as in eq. (5.33)). If we compute some Hilbert series and are able
to bring it to the form in eq. (5.33), it is a good indication (although not suﬃcient) that
the ring is CM.
In some cases one notices a remarkable property about the numerator of the Hilbert
series in a CM ring: it is palindromic. That is, the numeratorN(t) = ∑r
k=0aktk obeys
ak =ar−k (equivalently,N(t) =trN(1/t) wherer is the maximal degree oft inN(t)). This
pairing, indicative of a duality, is enough to tell us that the ring isGorenstein: A theorem
of Stanley, theorem 4.4 in [67], says that a Cohen-Macaulay integral domain is Gorenstein
if and only if its Hilbert series is palindromic.28
With the above preparatory remarks we now come to the main point: the rings
MG
n,I are Cohen-Macaulay. This essentially follows from the fundamental theorem of
Hochster and Roberts which asserts that the invariant ring of a reductive group is Cohen-
Macaulay [69]. Omitting EOM and IBP constraints, it is clear thatC[pµ
1,...,p µ
n]G is CM
since G = (S)O(d)× Σ is reductive. We need to check that the CM property holds when
we add back in EOM and IBP.
As G is a direct product, we can apply invariance under individual groups one-by-
one and see the CM property at each step along the way. For simplicity of discussion,
we will include parity and work withO(d), although this is non-essential. ApplyingO(d)
27Note thatη1 can always be taken asη1 = 1. Moreover,{η1,...,η s} may be polynomials of some smaller
set{η′
1,...,η ′
r}, r≤s, sometimes called irreducible secondary invariants.
28R is an integral domain if for all non-zerox,y∈R then xy⁄= 0.
– 45 –
invariance, per the discussion in sec. 5.1, we end up with
RΣ
0 ≡ C[pµ
1,...,p µ
n]O(d)×Σ =
[
C[s]
/
⟨{∆}⟩
]Σ
, (5.34a)
RΣ
1 ≡
[
C[pµ
1,...,p µ
n]
/
⟨{p2
i}⟩
]O(d)×Σ
=
[
C[s]
/
⟨{sii},{∆}⟩
]Σ
, (5.34b)
RΣ
2 ≡
[
C[pµ
1,...,p µ
n]
/
⟨{p2
i},∑
ipµ
i⟩
]O(d)×Σ
=
[
C[s]
/
⟨{sii},{Xi},{∆}⟩
]Σ
, (5.34c)
where s collectively denotes thesij including diagonal componentssii. When n≤d there
are no Gram constraints,{∆} = ∅, and all the above rings are isomorphic toC[V ]Σ with
V some representation ofΣ (e.g. eq. (5.16)). In this case it is clear that the resulting rings
are CM as they are just invariant rings of a ﬁnite group, which are CM [65, 66].
We proceed to the casen > d, where⟨{∆}⟩ is non-trivial. We will show thatC[s]/I
is CM, which will subsequently be used to show that
[
C[s]/I
]Σ is CM. We ﬁrst need two
other characterizations of CM rings: (1) The fact thatRG is a free C[θ1,...,θ m]-module
implies that forevery HSOP{θ′
1,...,θ ′
m} thenRG is a free module overC[θ′
1,...,θ ′
m]. (2)
As a free C[θ1,...,θ m]-module, this implies{θ1,...,θ m} is a regular sequence inRG; an
equivalent deﬁnition of a CM ring is that it possesses a regular sequence of algebraically
independent elements and length equal to the dimension of the ring.29
First, note that{s11,...,s nn} is a regular sequence inR0: corollary 3.2 of [67] tells us
that for a sequence{θ1,...,θ n} in R0 we have the following inequality of Hilbert series,
H(R0,t )≤
H
(R0
/
⟨θ1,...,θ n⟩,t
)
∏n
i=1(1−tdegθi) , (5.35)
with equality holding if and only if{θ1,...,θ n} is a regular sequence. For the sequence
{s11,...,s nn} we have
R0
/
⟨s11,...,s nn⟩ = C[s]
/
⟨s11,...,s nn,{∆}⟩ =R1, (5.36)
and by the matrix integral formula for the Hilbert series,
H(R1,t ) =
∫
dµO(d)(g)
[ (1−t2)
det□(1−tg)
]n
= (1−t2)nH(R0,t ). (5.37)
Since eq. (5.35) is saturated, {s11,...,s nn} is a regular sequence in R0. We further
know thatR0 is CM by Hochster-Roberts’ theorem, and hence we can ﬁnd a regular se-
quence of length dim(R0). Let{s11,...,s nn,θ 1,...,θ N1} be such a sequence, whereN1 =
dim(R0)−n = dim(R1). By deﬁnition, since{s11,...,s nn,θ 1,...,θ N1} is aR0-sequence,
then{θ1,...,θ N1} is a regular sequence onR0/⟨s11,...,s nn⟩. ButR1 =R0/⟨s11,...,s nn⟩,
so{θ1,...,θ N1} is aR1-regular sequence of lengthN1 = dim(R1), and henceR1 is Cohen-
Macaulay. Similar reasoning establishesR2 as CM.
29Given a ringR, an elementf ∈ R is a non-zero divisor, or regular, if for all non-zerog∈ R then
f·g⁄= 0. A sequence{f1,...,f n} is called aregular sequence iff1 is a non-zero divisor inR andfi is a non-
zero divisor inR/⟨f1,...,f i−1⟩. From these deﬁnitions, it is clear thatR is particularly well behaved when
quotiented by regular elements/sequences,i.e. R is a freeC[f1,...,f n]-module iff1,...,f n are algebraically
independent.
– 46 –
Giventhat R1,2 areCM,wecanshowthat RΣ
1,2 isCMviaastraightforwardmodiﬁcation
of the proof that the invariant ring of a ﬁnite group is CM (e.g. [66] theorem 3.2 or [65]
section 2.3). The basic sketch is as follows. Let{θ1,...,θ m}∈ RΣ
i , m = dim(RΣ
i ), be a
HSOP forRΣ
i . Since dim(Ri) = dim(RΣ
i ) (ﬁnite groups do not have enough symmetry to
remove continuous degrees of freedom),{θ1,...,θ m} is also a HSOP forRi. LetUi be the
set of Σ non-invariant elements ofRi. As a module over C[θ1,...,θ m], Ri has the direct
sum decompositionRi =RΣ
i⊕Ui. Now, as established above,Ri is CM. This means thatRi
is a free module overany HSOP; in particular,Ri is a freeC[θ1,...,θ m]-module. Then the
direct sum decomposition ofRi as C[θ1,...,θ m]-modules implies thatRΣ
i is a free module
over C[θ1,...,θ m] and hence CM.
The ringsMG
n,I are also integral domains. Therefore,MG
n,I is Gorenstein if its Hilbert
series exhibits the palindromic formH(MG
n,I,t ) = (−1)mtpH(MG
n,I, 1/t) for some integer
p. This is always the case whenG =SO(d) (no permutation group), as can easily be seen
from the matrix integral formula
H(MSO(d)
n,I , 1/t)∝
∫
dµSO(d)(x)
[
P (d)(1/t;x)
]n =±tkH(MSO(d)
n,I ,t ), (5.38)
for somek∈ Z (some care needs to be taken with the contours as we sendt→ 1/t). For
disconnected groups, such asG =O(d) or G = (S)O(d)× Σ, we do not have a completely
general statement. WhenG =O(d) = SO(d) ⋉Z2, MO(d)
n,I is Gorenstein for eithern-even
or forn-odd, depending ond = 2r versusd = 2r + 1and whetherI =J orK (ifMO(d)
n,J is
Gorenstein, thenMO(d)
n+1,K is as well since momentum conservation eﬀectively removes one
momentum). Including full permutations,G = (S)O(d)×Sn, we have the following. There
are no Gram conditions inJ whenn≤d and none inK whenn≤d+1; in such cases, after
applying (S)O(d) invariance, we are left with the ringC[V ]Sn withV a representation ofSn
(forJ,V =V(n)⊕V(n−1,1)⊕V(n−2,2); forK,V =V(n−2,2)). It is straightforward to see, [68]
theorem 6.2, thatC[V(n)⊕V(n−1,1)⊕V(n−2,2)]Sn is Gorenstein forn even, whileC[V(n−2,2)]Sn
is Gorenstein forn odd. For G = (S)O(d)×Sn with n > d, explicit calculations of the
Hilbert series, e.g. see sec. 6, indicate that the ring is usuallynot Gorenstein, and we
suspect this is generally the case forn suﬃciently larger thand.
