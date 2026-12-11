---
doc_id: arxiv-1102.4148v4
doc_title: "On cluster theory and quantum dilogarithm identities"
section_id: sec-003-4-dt-invariants-and-mutations
section_title: "DT-invariants and mutations"
section_number: 4
pages: 12-20
source_pdf: arxiv-1102.4148v4.pdf
source_sha256: 9ea5263756e61a42
toc_source: outline
doc_brief: "On cluster theory and quantum dilogarithm identities — These are expanded notes from three survey lectures given at the 14th In- ternational Conference on Representations of Algebras (IC RA XIV) held"
---
4.1. The comparison problem. Let ( Q, W ) be a quiver with a polynomial
potential as in section 3 and assume that conjecture 3.2 holds for ( Q, W ) so that
the reﬁned DT-invariant EQ,W is well-deﬁned. Let k be a vertex of Q not lying on
a loop or a 2-cycle. Then the mutated quiver with potential ( Q′, W ′) = µk(Q, W )
is well-deﬁned, cf. [13]. Let us assume that W ′ is again polynomial and that
conjecture 3.2 holds for ( Q′, W ′) as well. Then, according to section 3, we have
well-deﬁned reﬁned DT-invariants
EQ,W ∈ ˆAQ and EQ′,W ′∈ ˆAQ′ .
We wish to compare them. For this, we need to recall the links betwee n the abelian
categoriesA andA′ of nilpotent modules over P(Q, W ) respectively P(Q′, W ′).
We do this without supposing that W or W ′ are polynomial. We mainly follow
section 8 of [51] and [52].
4.2. The setup. Let Q be a ﬁnite quiver and W a potential on Q (cf. section 3.1).
Let Γ be the Ginzburg [29] dg algebra of ( Q, W ). It is constructed as follows: Let
~Q be the graded quiver with the same vertices as Q and whose arrows are
• the arrows of Q (they all have degree 0),
• an arrow a∗ : j→ i of degree−1 for each arrow a : i→ j of Q,
• a loop ti : i→ i of degree−2 for each vertex i of Q.
The underlying graded algebra of Γ( Q, W ) is the completion of the graded path
algebra k ~Q in the category of graded vector spaces with respect to the ideal gener-
ated by the arrows of ~Q. Thus, the n-th component of Γ( Q, W ) consists of elements
On cluster theory and quantum dilogarithm identities 13
of the form ∑
p λpp, where p runs over all paths of degree n. The diﬀerential of
Γ( Q, W ) is the unique continuous linear endomorphism homogeneous of degr ee 1
which satisﬁes the Leibniz rule
d(uv) = ( du)v + (−1)pudv ,
for all homogeneous u of degree p and all v, and takes the following values on the
arrows of ~Q:
• da = 0 for each arrow a of Q,
• d(a∗) = ∂aW for each arrow a of Q,
• d(ti) = ei(∑
a[a, a∗])ei for each vertex i of Q, where ei is the lazy path at i
and the sum runs over the set of arrows of Q.
The Ginzburg algebra should be viewed as a reﬁned version of the Jac obian al-
gebraP(Q, W ). It is concentrated in (cohomological) degrees ≤ 0 and H 0(Γ) is
isomorphic to P(Q, W ). We refer to [45] for more details on the setup which we
now describe. Let D(Γ) be the derived category of Γ, per(Γ) the perfect derived
category andDf dΓ the full subcategory of D(Γ) formed by the dg modules whose
homology is of ﬁnite total dimension. The category Df dΓ is in fact contained in
per(Γ). It is triangulated, has ﬁnite-dimensional morphism spaces (ev en its graded
morphism spaces are of ﬁnite total dimension) and is 3-Calabi-Yau, b y which we
mean that we have bifunctorial isomorphisms
D Hom(X, Y )
∼
→ Hom(Y, Σ 3X) ,
where D is the duality functor Homk(?, k) and Σ the shift functor. The simple
P(Q, W )-modules Si can be viewed as Γ-modules via the canonical morphism
Γ → H 0(Γ). They then become 3-spherical objects in Df dΓ. They yield the
Seidel-Thomas [62] twist functors twSi . These are autoequivalences of DΓ such
that each object X ﬁts into a triangle
RHom(Si, X)⊗k Si→ X→ twSi (X)→ Σ RHom(Si, X)⊗k Si .
By [62], the twist functors give rise to a (weak) action on D(Γ) of the braid group
associated with Q, i.e. the group with generators σi, i∈ Q0, and relations σiσj =
σjσi if i and j are not linked by an arrow and
σiσj σi = σjσiσj
if there is exactly one arrow between i and j (no relation if there are two or more
arrows).
The categoryD(Γ) admits a natural t-structure whose truncation functors are
those of the natural t-structure on the category of complexes of vector spaces
(because Γ is concentrated in degrees ≤ 0). Thus, we have an induced natu-
ral t-structure on Df dΓ. Its heart A is canonically equivalent to the category
14 Bernhard Keller
nil(P(Q, W )). In particular, the inclusion of A intoDf dΓ induces an isomorphism
in the Grothendieck groups
K0(A)
∼
→ K0(Df dΓ) .
Notice that the lattice K0(Df dΓ) carries the canonical form deﬁned by
λ(X, Y ) =
∑
p∈Z
(−1)p dim Hom(X, Σ pY ).
It is skew-symmetric thanks to the 3-Calabi-Yau property. It also follows from the
Calabi-Yau property and from the fact that Exti
A(L, M) = Exti(L, M) for i = 0
and i = 1 (but not i > 1 in general!) that for two objects L and M ofA, we have
λ(L, M) = dim Hom(L, M)− dim Ext1(L, M) + dim Ext1(M, L)− dim Hom(M, L).
Since the dimension of Ext1(Si, Sj) equals the number of arrows in Q from j to
i, we obtain that the matrix of λ in the basis of the simples of A has its ( i, j)-
coeﬃcient equal to the number of arrows from i to j minus the number of arrows
from j to i in Q.
Suppose that Λ is a lattice endowed with a skew-symmetric bilinear for m λ :
Λ× Λ→ Z. Let C⊂ Λ be a cone (a subset containing 0 and stable under forming
sums). Then we deﬁne the Q(q1/ 2)-algebra AC to be generated by the symbols yα ,
α∈ C, subject to the relations
yα yβ = q1/ 2·λ (α,β )yα +β .
If C does not contain−α for any non zero α in C, we deﬁne ˆAC to be the completion
of AC with respect to the ideal generated by the yα , α⁄= 0.
Via the identiﬁcation yi = y[Si], we can now interpret the algebra ˆAQ of sec-
tion 1 intrinsically as the algebra ˆAK +
0 (A) associated with the cone K +
0 (A) of posi-
tive elements in the Grothendieck group K0(A), which we endow with the form in-
duced from that of K0(Df dΓ) via the canonical isomorphism K0(A)
∼
→ K0(Df dΓ).
4.3. Comparison of categories. Keep the notations from the preceding section.
In addition, let k be a vertex of Q not lying on a 2-cycle and let ( Q′, W ′) be the
mutation of ( Q, W ) at k in the sense of [13]. Let Γ ′ be the Ginzburg algebra
associated with ( Q′, W ′). Let A′ be the canonical heart A′ inDf dΓ ′. There are
two canonical equivalences [45]
DΓ ′→D Γ
given by functors Φ ± related by
twSk◦Φ −
∼
→ Φ + .
If we put Pi = eiΓ, i∈ Q0, and similarly for Γ ′, then both Φ + and Φ − send P ′
i to
Pi for i⁄= k; the images of P ′
k under the two functors ﬁt into triangles
Pk /d47/d47 ⨁
k→i Pi /d47/d47 Φ −(P ′
k) /d47/d47 Σ Pk
On cluster theory and quantum dilogarithm identities 15
Sk S⊥
k Σ −1Sk
A
µ+
k (A)
Σ Sk ⊥Sk Sk
A
µ−
k (A)
Figure 3. Right and left mutation of a heart
and
Σ −1Pk /d47/d47 Φ +(P ′
k) /d47/d47 ⨁
j→k Pj /d47/d47 Pk .
The functors Φ ± sendA′ onto the hearts µ±
k (A) of two new t-structures. These
can be described in terms of A and the subcategory add Sk as follows ( cf. ﬁgure 3):
Let S⊥
k be the right orthogonal subcategory of Sk inA, whose objects are the M
with Hom(Sk, M) = 0. Then µ+
k (A) is formed by the objects X ofDf dΓ such that
the object H 0(X) belongs to S⊥
k , the object H 1(X) belongs to add Sk and H p(X)
vanishes for all p⁄= 0, 1. Similarly, the subcategory µ−
k (A) is formed by the objects
X such that the object H 0(X) belongs to the left orthogonal subcategory ⊥Sk, the
object H −1(X) belongs to add(Sk) and H p(X) vanishes for all p⁄=−1, 0. The
subcategory µ+
k (A) is the right mutation of A and µ−
k (A) is its left mutation .
The construction of these subcategories is very similar to that of t he tilts of
[30] but notice that in contrast to the setting of [30], we usually do no t have an
equivalence between the bounded derived category Db(A) and the ambient Calabi-
Yau categoryDf dΓ. By construction, we have
twSk (µ−
k (A)) = µ+
k (A).
Since the categoriesA and µ±(A) are hearts of bounded, non degenerate t-structures
onDf dΓ, their Grothendieck groups identify canonically with that of Df dΓ. They
are endowed with canonical bases given by the simples. Those of A identify with
the simples Si, i∈ Q0, of nil(P(Q, W )). The simples of µ+
k (A) are Σ −1Sk, the
simples Si ofA such that Ext1(Sk, Si) vanishes and the objects twSk (Si) where
Ext1(Sk, Si) is of dimension ≥ 1. By applying tw−1
Sk to these objects we obtain the
simples of µ−
k (A).
4.4. Comparison of the invariants. Let us keep the notations of the preceding
sections. Let us assume moreover that the reﬁned DT-invariants EQ,W and EQ′,W ′
are well-deﬁned.
The two realizations µ±
k (A) of A′ as a subcategory of Df dΓ yield two ways
of comparing EQ,W with EQ′,W ′ . Let us consider the category µ+
k (A), which is
16 Bernhard Keller
equivalent via Φ + toA′. We have the algebras
ˆAQ = ˆAK +
0 (A) and ˆAK +
0 (µ +
k (A)).
associated with the positive cones of the Grothendieck groups of A and µ+
k (A).
They have a common subalgebra ˆA[S⊥
k ] associated with the cone [ S⊥
k ] formed by
the classes of the objects in the right orthogonal subcategory o f Sk.
We choose a stability function Z on K0(A) such that Sk has the strictly largest
phase among all semi-stable objects. Then we obtain a factorizatio n
EQ,W = ESk ES⊥
k
, (4.1)
where the second factor is associated with the right orthogonal c ategory S⊥
k (if
Z is discrete, this factor is the product of the dilogarithms correspo nding to the
stable objects in S⊥
k ). Now via the canonical identiﬁcations
K0(A) = K0(Df dΓ) = K0(µ+
k (A)) ,
we can use the same stability function Z for µ+
k (A) and then the object Σ −1Sk has
the strictly smallest phase among all semi-stable objects, cf. ﬁgur e 4. Moreover,
one checks that an object X of S⊥
k is Z-stable (resp. Z-semi-stable) in A iﬀ it is
Z-stable (resp. Z-semi-stable) in µ+
k (A). Therefore, we obtain a factorization
ϕ+(EQ′,W ′) = ES⊥
k
EΣ −1Sk , (4.2)
where ϕ+ : ˆAQ′→ ˆAK +
0 (µ +
k (A)) is induced by the isomorphism K0(A′)→ K0(µ+
k (A))
provided by the equivalence Φ +. Thus, we have
ϕ+(y′
i) =



y−1
k if i = k
yi if there is no arrow i→ k in Q
q−m2/ 2yiym
k if there are m≥ 1 arrows i→ k in Q
(4.3)
By combining equations (4.1) and (4.2) we obtain the equality
E−1
Sk
EQ,W = ES⊥
k
= ϕ+(EQ′,W ′ ) E−1
Σ −1Sk
(4.4)
in ˆA[S⊥
k ]. Similarly, one obtains the equality
EQ,W E−1
Sk = E⊥Sk = E−1
Σ Sk ϕ−(EQ′,W ′ ) (4.5)
in the algebra ˆA[⊥Sk].
4.5. The rational case. Let us keep the notations of section 4.4. Notice that
the series EQ,W is invertible in the algebra ˆAQ and so the conjugation with this
series, i.e. the automorphism
Ad(EQ,W ) : u↦→EQ,W u E−1
Q,W ,
On cluster theory and quantum dilogarithm identities 17
S⊥
k
Z(Sk)
Z(Σ −1Sk)
⊥Sk
Z(Sk)
Z(Σ Sk)
Figure 4. Stable objects in a heart and its right and left muta tions
is well deﬁned. An element u of ˆAQ is rational if there is a non zero element s
of the (non completed) algebra AQ such that su belongs to AQ. The rational ele-
ments of ˆAQ form a subalgebra since the non zero elements of AQ satisfy the Ore
conditions (by the appendix to [7]). The invariant EQ,W is rational if the auto-
morphism Ad(EQ,W ) preserves the subalgebra of rational elements of ˆAQ. Clearly,
this holds iﬀ Ad(EQ,W )(yi) is rational for each i∈ Q0. In this case, the automor-
phism Ad(EQ,W ) extends to an automorphism of the (non commutative) fraction
ﬁeld Frac(AQ) of the (non completed) algebra AQ, which is obtained from AQ by
localizing at the set of all non zero elements.
Lemma 4.6. IfA admits a discrete stability function with ﬁnitely many stab les,
then EQ,W is rational.
Proof. Under the hypothesis, the automorphism Ad(EQ,W ) is a composition of
ﬁnitely many automorphisms of the form Ad(E(yα )) and so it is enough to check
that such an automorphism preserves Frac(AQ). Indeed, one checks from the deﬁ-
nition that
E(y)(1 + q1/ 2y) = E(qy).
Therefore, for each m≥ 0, we have
E(qmy)E(y)−1 =
m∏
j=1
(1 + q−1/ 2+jy) (4.6)
18 Bernhard Keller
and
E(q−my)E(y)−1 =
m∏
j=1
(1 + q−m−1/ 2+jy)−1. (4.7)
Now suppose that we have α, β such that m = λ(α, β) and therefore yα yβ =
qmyβ yα and
y−β yα yβ = qmyα .
Then we ﬁnd
E(yα )yβ E(yα )−1 = yβ y−β E(yα )yβ E(yα )−1
= yβ E(qmyα )E(yα )−1
By the above formulas (4.6) and (4.7), this expression does belong t o Frac(AQ).
For example, if Q is a Dynkin quiver (and so W = 0), then EQ,W is rational
since we can ﬁnd a discrete stability function whose stables are the s imples. More
generally, the same argument shows that EQ,W is rational for any acyclic quiver
Q. Other examples of rational EQ,W arise from ( cf. [40] for details):
• the quivers in Kontsevich-Soibelman’s class P, cf. section 8.4 of [51],
• the quivers with potential ( Q, W ) associated in Proposition 5.12 of [39] with
pairs of acyclic quivers,
• the quivers with potential appearing in the work of Buan-Iyama-Re iten-Scott
[5] respectively Geiss-Leclerc-Schr¨ oer [28],cf. [2].
On the other hand, the quiver
•
a3
/d127/d127/d127 /d127 /d127 /d127 /d127 /d127 /d127 /d127 /d127 /d127 /d127 /d127 /d127
b3
/d127/d127/d127 /d127 /d127 /d127 /d127 /d127 /d127 /d127 /d127 /d127 /d127 /d127 /d127
•
a2 /d47/d47
b2
/d47/d47•
b1
/d95/d95/d63/d63/d63/d63/d63/d63/d63/d63/d63/d63/d63/d63/d63
a1
/d95/d95/d63/d63/d63/d63/d63/d63/d63/d63/d63/d63/d63/d63/d63
with the potential W = a1a2a3 + b1b2b3 does not yield a rational invariant EQ,W ,
cf. section 8.4 of [51].
4.7. The interwiners. Let us keep the hypotheses of section 4.4 and suppose
moreover that EQ,W is rational. Let Σ : Frac(AQ)→ Frac(AQ) be the automor-
phism mapping each yα to y−α . Deﬁne the non commutative DT-invariant to be
the automorphism
DTQ,W = Ad(EQ,W )◦ Σ
of Frac(AQ). This invariant is preserved under left and right mutations up to
conjugacy. Indeed, if we consider right mutation in the setting of s ection 4.4, the
equality
E−1
Sk EQ,W = ES⊥
k
= ϕ+(EQ′,W ′ ) E−1
Σ −1Sk
(4.8)
On cluster theory and quantum dilogarithm identities 19
yields
Ad(E(yk))−1 Ad(EQ,W ) = ϕ+ Ad(EQ′,W ′)ϕ−1
+ Ad(E(y−1
k ))−1
and if we pre-compose with Σ and post-compose with Ad(E(yk)), we obtain
Ad(EQ,W )◦ Σ = Ad(E(yk))ϕ+ Ad(EQ′,W ′ ) Σ ϕ−1
+ Ad(E(yk))−1
so that conjugation by the ‘right intertwiner’
Ad(E(yk))◦ ϕ+ = ϕ+◦ Ad(E(y′−1
k )) : Frac(AQ′ )→ Frac(AQ) (4.9)
transforms DTQ′,W ′ into DTQ,W . This is exactly the quantum mutation operator
deﬁned by Fock and Goncharov in section 3.1 of [17] (they write q for the inde-
terminate we denote by q1/ 2). If we consider left mutation, then the equation 4.5
yields the ‘left intertwiner’
ϕ−◦ Ad(E(yk))−1. (4.10)
Remarkably, as we will see in lemma 4.9 below, the right and left intertwin ers (4.9)
and (4.10) are equal. Explicitly, if r≥ 0 is the number of arrows k→ i and s≥ 0
the number of arrows i→ k in Q, they are both given by
Ad(E(yk))◦ ϕ+(y′
i) =



yi
∏ r
j=1(1 + q−1/ 2+j yk) if r > 0
yi if r = s = 0
yiys
kq−s2/ 2 ∏ s
j=1(1 + q1/ 2−jyk)−1 if s > 0
(4.11)
When q1/ 2 is specialized to 1 and Q replaced with Qop, these formulas yield the
transformation rule for Y -seeds in the sense of Fomin-Zelevinsky, cf. [22]. Notice
that in deducing formula (4.9), we chose to pre-compose with Σ. If w e post-
compose with Σ, we obtain a variant of the intertwiner which fortuna tely has the
same good properties and which, upon specialization of q1/ 2 to 1, yields Fomin-
Zelevinsky’s transformation rule for Y -seeds (without replacing Q by Qop).
4.8. Mutation is an involution. In the setting of section 4.3, one checks easily
that
µ+
k (µ−
k (A)) =A.
We also know that µ+
k (A) = twSk (µ−
k (A)). Thus, we obtain
µ+
k (µ+
k (B)) = twSk (B)
forB = µ−
k (A). Thus, mutation of hearts is an involution only up to the braid
group action. Remarkably, the mutation intertwiner (4.9) ‘squares ’ to the identity
(as do its variants) by the following lemma ( cf. Lemma 3.7 of [18]), where we only
write ‘unprimed’ variables to avoid clutter in the notation.
Lemma 4.9. a) We have
Ad(E(yk))◦ Ad(E(y−1
k )) = t−1
k
where tk : K0(A)→ K0(A) is induced by the twist functor twSk .
20 Bernhard Keller
b) The composition
Frac(Aµ 2
k(Q))
ϕ +◦Ad(E(yk)) /d47/d47 Frac(AQ′ )
ϕ +◦Ad(E(yk)) /d47/d47 Frac(AQ)
is the identity.
c) The right and left intertwiners Ad(E(yk))◦ ϕ+ and ϕ−◦ Ad(E(yk))−1 are
equal.
Proof. a) If ykyi = qmyiyk, one computes, as in Lemma 4.6, that
Ad(E(yk)) Ad(E(y−1
k )(yi) = yiE(qmyk)E(yk)−1E(q−my−1
k )E(y−1
k )−1
= yei+mek = t−1
k (yi).
b) and c) are an easy consequences.
