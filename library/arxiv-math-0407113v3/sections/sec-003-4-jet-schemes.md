---
doc_id: arxiv-math-0407113v3
doc_title: "arXiv:math/0407113v3 [math.AG] 9 Jan 2013"
section_id: sec-003-4-jet-schemes
section_title: "§4. Jet Schemes"
section_number: null
pages: 9-14
source_pdf: 0407113v3.pdf
source_sha256: 2562f97dd14671cd
toc_source: inferred
doc_brief: "arXiv:math/0407113v3 [math.AG] 9 Jan 2013 — This paper is intended to provide a general reference for jet spaces and jet diﬀerentials, valid in maximal generality (at the level of EGA)."
---
Two localization properties of the algebras HSm
B/A allow one to deﬁne HSm
X/Y for an
arbitrary morphism of schemes X →Y .
Lemma 4.1. Let f : A →B be a ring homomorphism, and let m ∈N ∪{∞} . Let
S is a multiplicative subset of A . If f factors through the canonical morphism
A →S−1A , then the identity map on B[x(i)]x∈B, i=1,...,m induces an isomorphism
HSm
B/A
∼
→HSm
B/S−1A .
Proof. Let f ′ : S−1A →B be the factored homomorphism. The only diﬀerence be-
tween the ideals (1.3.1) for B/A and for B/S−1A comes from (1.3.1b), since the
image of f ′ may be larger than the image of f . But, for all a ∈A , s ∈S , and
k ∈{1, . . . , m} , we have
0 = dkf(a) = dk(f(s)f ′(s−1a)) =
X
i+j=k
dif(s) · djf ′(s−1a) = f(s)dkf ′(s−1a)
10
PAUL VOJTA
in HSm
B/A , by induction on k , so since f(s) is invertible in B , dkf ′(s−1a) vanishes
in HSm
B/A . Thus the two ideals coincide.
□
Lemma 4.2. Let f : A →B and m be as in Lemma 4.1, and let S be a multiplicative
subset of B . Then the obvious map
B[x(i)]x∈B, i=1,...,m →S−1B[y(i)]y∈S−1B, i=1,...,m
induces an isomorphism
S−1 HSm
B/A
∼
→HSm
S−1B/A .
Proof. This is immediate from Theorem 3.6, since localization algebras are formally
´etale.
□
These two lemmas now allow us to deﬁne a sheaf of OX-algebras for any scheme
morphism X →Y (not necessarily separated).
Theorem 4.3. Let f : X →Y
be a morphism of schemes, and let m ∈N ∪{∞} .
Then there exists a quasi-coherent sheaf HSm
X/Y of OX-algebras such that (i) for
each pair of open aﬃnes Spec A ⊂Y and Spec B ⊆f −1(Spec A) , there exists an
isomorphism
φB/A : Γ(Spec B, HSm
X/Y )
∼
→HSm
B/A
of B-algebras, and (ii) the various φB/A are compatible with the localization iso-
morphisms of Lemmas 4.1 and 4.2. Moreover, the collection (HSm
X/Y , (φB/A)A,B)
is unique up to unique isomorphism.
Proof. One can construct a suitable sheaf HSm
X/Y by ﬁrst constructing it in the special
case when Y
is aﬃne, using Lemma 4.2 and the fact that the localization map of
that lemma is functorial in S .
Then generalize to arbitrary Y
using both of the
above lemmas, the fact that their localization maps are functorial in the respective
multiplicative subsets, and the fact that the diagram
T −1 HSm
B/A −−−−→T −1 HSm
B/S−1A
y
y
HSm
T −1B/A −−−−→HSm
T −1B/S−1A
commutes for all A →B and all multiplicative subsets S of A and T of B such that
A →B extends to S−1A →B .
The existence of the φB/A follows from the above glueing process, provided that
one glues over the set of all open aﬃnes at each stage. The uniqueness assertion follows
similarly.
□
JETS VIA HASSE-SCHMIDT DERIVATIONS
11
Deﬁnition 4.4. Let X →Y and m be as above. Then the scheme of m-jet diﬀerentials
of X over Y is the scheme
Jm(X/Y ) := Spec HSm
X/Y .
If A →B is a ring homomorphism, then we also write
Jm(B/A) = Jm(Spec B/ Spec A)
(which is equal to Spec HSm
B/A ).
Theorem 4.5 ([K-I], Prop. 2.9). Let X →Y and m be as above. Then the scheme
Jm(X/Y ) represents the functor from Y -schemes to sets, given by
(4.5.1)
Z 7→HomY (Z ×Z Spec Z[t]/(tm+1), X)
if m is ﬁnite, or
(4.5.2)
Z 7→HomY (Z ×Z Spf Z[[t]], X) ,
if m = ∞.
Proof. First, for brevity, we let Z[[t]]/(tm+1) denote the scheme Z ×ZSpec Z[t]/(tm+1)
if m is ﬁnite, or the formal scheme Z ×Z Spf Z[[t]] if m = ∞.
We then need to
construct a bijection
(4.5.3)
HomY (Z[[t]]/(tm+1), X) −→HomY (Z, Jm(X/Y )) .
Since the category of formal schemes contains the category of schemes as a full sub-
category ([EGA], I 10.4.8), we will refer to Z[[t]]/(tm+1) as a formal scheme even
in the case in which m is ﬁnite. Also, we note that if m is ﬁnite and R is a ring
with discrete topology, then the topology of R[[t]]/(tm+1) = R[t]/(tm+1) is also dis-
crete, so Spf R[t]/(tm+1) = Spec R[t]/(tm+1) .
On the other hand, when m = ∞,
we note that the product is taken in the category of formal schemes, so for example
(Spec A) ×Z Z[[t]] = Spf A[[t]] , by ([EGA], I 10.7.2).
The continuous ring homomorphism Z[[t]]/(tm+1) →Z given by t 7→0 gives a
morphism Z →Z[[t]]/(tm+1) , and therefore a map
HomY (Z[[t]]/(tm+1), X) →HomY (Z, X) .
We also have a map HomY (Z, Jm(X/Y )) →HomY (Z, X) , obtained by composing
with the structural map Jm(X/Y ) →X . The bijection (4.5.3) will be constructed so
as to preserve ﬁbers of the maps to HomY (Z, X) .
First consider the case in which X , Y , and Z are aﬃne, say X = SpecB ,
Y = Spec A , and Z = Spec R . We work in the category of formal schemes, so A ,
12
PAUL VOJTA
B , and R will have the discrete topology and Spec B = Spf B , etc. Then the bijec-
tion (4.5.3) follows immediately from Corollary 1.8. Indeed, by ([EGA], I 10.4.6 and
I 10.1.3), we have HomY (Z[[t]]/(tm+1), X) = HomA(B, R[[t]]/(tm+1)) . That (4.5.3)
preserves ﬁbers of the maps to HomY (Z, X) in this case follows by looking at the
constant term in (1.8.2).
The general case of the theorem now follows by a standard glueing argument,
working over a ﬁxed element of HomY (Z, X) .
□
Proposition 4.6. For all m , Jm(X/Y ) is aﬃne, and therefore quasi-compact and sep-
arated, over X .
Proof. Trivial.
□
Let X →Y be a morphism of schemes. Then the maps fij : HSi
B/A →HSj
B/A of
Remark 1.5 give rise to graded homomorphisms
(4.7)
fij : HSi
X/Y →HSj
X/Y
for all 0 ≤i ≤j ≤∞, which again form a directed system as in Remark 1.5.
This in turn translates into schemes: The fij give rise to morphisms
(4.8)
πji : Jj(X/Y ) →Ji(X/Y )
over X satisfying πki = πji ◦πkj for all 0 ≤i ≤j ≤k ≤∞and πii = Id for all
i ∈N ∪{∞} .
If X →Y is a morphism of schemes, then (1.5.1) gives
(4.9)
HS∞
X/Y = lim
−→
m∈N
HSm
X/Y
and
(4.10)
J∞(X/Y ) = lim
←−
m∈N
Jm(X/Y ) .
For all m ∈N ∪{∞} , the natural graded map
HSm
B/A →HSm
B/B = B
(as in the ﬁrst fundamental exact sequence; it takes djx to 0 for all x ∈B and all
j = 1, . . . , m ) gives rise to a map
(4.11)
HSm
X/Y →OX
of graded OX-algebras, which in turn gives rise to “zero sections”
(4.12)
sm : X →Jm(X/Y )
satisfying πm ◦sm = IdX for all m and πji ◦sj = si for all 0 ≤i ≤j ≤∞.
JETS VIA HASSE-SCHMIDT DERIVATIONS
13
Example 4.13. Let k be a ﬁeld of characteristic̸ = 2 , let Y = Spec k , and let
X = Spec k[x, y]/(y2 −x3)
be the cuspidal cubic curve. Then
J1(X/Y ) = Spec k[x, y, d1x, d1y]/(y2 −x3, 2y d1y −3x2 d1x)
and
J2(X/Y ) = Speck[x, y, d1x, d1y, d2x, d2y]/(y2 −x3,
2y d1y −3x2 d1x,
(d1y)2 + 2y d2y −3x(d1x)2 −3x2 d2x) .
Therefore the ﬁber of π1 : J1(X/Y ) →X over the point (0, 0) is a copy of A2
k , but the
ﬁber of π2 over the origin is only isomorphic to A3
k[e]/(e2) , with coordinates d1x , d2x ,
and d2y , and where e = d1y . In particular, the restriction (d1y)2 = 0 in the ﬁber over
the origin occurs only in J2 and not in J1 , so the map f12 : HS1
X/Y →HS2
X/Y is not
injective, and the map π21 : J2(X/Y ) →J1(X/Y ) is not surjective. See also Corollary
5.11.
Remark 4.14. Let m ∈N ∪{∞} . Then HSm
B/A is functorial in pairs A →B , and
HSm
X/Y and Jm(X/Y ) are functorial in pairs X →Y . Indeed, a commutative diagram
B
φ
−−−−→B′
x
x
A −−−−→A′
of rings and ring homomorphisms induces a functorial commutative diagram
(4.14.1)
HSm
B/A
HSm
φ
−−−−→HSm
B′/A′
x
x
B
φ
−−−−→
B′ ,
taking dib ∈HSm
B/A to diφ(b) ∈HSm
B′/A′ for all b ∈B and all i . This in turn induces
a B′-algebra homomorphism
(4.14.2)
HSm
B/A ⊗BB′ →HSm
B′/A′ ,
again functorially (via transitivity of base change for tensor). Of particular note are
the special cases B′ = B ⊗A A′ (base change in A ) and A = A′ (functoriality in B ).
14
PAUL VOJTA
Similarly, a commutative diagram
X
f
−−−−→X′
y
y
Y −−−−→Y ′
of schemes induces a graded OX′-algebra homomorphism
(4.14.3)
HSm
f : f∗HSm
X/Y →HSm
X′/Y ′
and a commutative diagram
(4.14.4)
Jm(X/Y )
Jm(f)
−−−−→Jm(X′/Y ′)
y
y
X
f
−−−−→
X′ ,
functorially in both cases.
If f is a closed immersion then so is Jm(f) , by the two fundamental exact se-
quences (Theorems 2.1 and 2.2), or by direct computation. Similar statements hold if
f is an aﬃne morphism or a quasi-compact morphism.
If Y = Y ′ and Y →Y ′ is the identity map, then we write Jm(f) as Jm(f/Y )
instead. In this case, if f is an open immersion, then so is Jm(f/Y ) . Consequently,
if f is an immersion, then so is Jm(f/Y ) .
See also Example 5.12 for some counterexamples along these lines.
