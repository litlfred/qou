---
doc_id: arxiv-math-0502018v2
doc_title: "Ergodic coactions with large multiplicity and monoidal equivalence of quantum groups by Julien Bichon (a), An De Rijdt (b) and Stefaan V aes(b,c) (a) Laboratoire de Mathématiques A"
section_id: sec-003-unitary-fiber-functors-preserving-the-dimension
section_title: "Unitary fiber functors preserving the dimension"
section_number: null
pages: 12-15
source_pdf: 0502018v2.pdf
source_sha256: 900aa4cd65121a23
toc_source: outline
---
We study in this section unitary ﬁber functors ϕ on a compact quantum group G preserving the dimension,
i.e. satisfying dim Hϕ(x) = dimHx for all x ∈ ˆG. Taking into account Theorem 3.9, this comes down to the
study of ergodic coactions of full quantum multiplicity satisfying mult (x) = dim(x) for all x ∈ ˆG.
We establish a relation between unitary ﬁber functors preserving t he dimension (up to isomorphism) and
the 2-cohomology of the dual, discrete quantum group ( ˆA, ˆ∆). The following deﬁnition is due to Landstad
[19] and Wassermann [28], who consider it for the dual of a compact g roup.
Deﬁnition 4.1. A unitary element Ω ∈ M( ˆA ⊗ ˆA) is said to be a 2 -cocycle if it satisﬁes
( ˆ∆ ⊗ι)(Ω)(Ω ⊗ 1) = (ι ⊗ ˆ∆)(Ω)(1 ⊗ Ω) . (4.1)
Two 2-cocycles Ω 1 and Ω 2 are said to diﬀer by a coboundary if there exists a unitary u ∈ M( ˆA) such that
Ω 2 = ˆ∆( u)Ω(u∗ ⊗u∗). We denote this relation by Ω 1 ∼ Ω 2 and observe that ∼ is an equivalence relation on
the set of 2-cocycles.
Remark 4.2. In the quantum setting, there is no reason that the product of tw o 2-cocycles is again a
2-cocycle. So, although we could deﬁne the 2-cohomology of ( ˆA, ˆ∆) as the set of equivalence classes of
2-cocycles, this set has no natural group structure.
Notation 4.3. We denote by px,x ∈ ˆG, the minimal central projections of ˆA = ⊕x B(Hx).
Remark 4.4. Up to coboundary, we can and will assume that a unitary 2-cocycle is normalized, i.e.
(pǫ ⊗ 1)Ω = pǫ ⊗ 1 and (1 ⊗pǫ)Ω = 1 ⊗pǫ.
Let Ω be a normalized unitary 2-cocycle on ( ˆA, ˆ∆), the dual of G = (A, ∆). Denote
Ω (2) := ( ˆ∆ ⊗ι)(Ω)(Ω ⊗ 1) = (ι ⊗ ˆ∆)(Ω)(1 ⊗ Ω) .
12
It follows from Remark 3.2 that there is a unique unitary ﬁber functo r ϕΩ on G satisfying
HϕΩ (x) =Hx, ϕ Ω (S) = Ω ∗S , ϕ Ω (T ) = Ω ∗
(2)T ,
for all S ∈ Mor(x,y T© z) and T ∈ Mor(a,x T© y T© z). Observe that we implicitly used that B( Hy ⊗Hz) is an
ideal in M( ˆA ⊗ ˆA) and hence, Ω ∗S is a well deﬁned element of B( Hx,Hy ⊗Hz) whenever S ∈ Mor(x,y T© z).
From Proposition 3.12, we get a compact quantum group ( AΩ, ∆ Ω ), whose dual ( ˆAΩ, ˆ∆ Ω ) is given by
ˆAΩ = ⊕x B(Hx) = ˆA and ˆ∆ Ω (a)ϕΩ (S) = ϕΩ (S)a for all a ∈ B(Hx),S ∈ Mor(x,y T© z).
Also, ϕΩ becomes a monoidal equivalence between ( A, ∆) and ( AΩ, ∆ Ω ). Observe that
ˆ∆ Ω (a) = Ω ∗ ˆ∆( a)Ω for all a ∈ ˆAΩ = ˆA.
Proposition 4.5. Let ϕ be a unitary ﬁber functor on a compact quantum group G = (A, ∆) such that
dimHϕ(x) = dimHx for all x ∈ ˆG. Then there exists a normalized unitary 2-cocycle Ω on ( ˆA, ˆ∆) , uniquely
determined up to coboundary, such that ϕ is isomorphic with ϕΩ .
Proof. Denote by δ :B →B ⊗A the reduced ergodic coaction associated with ϕ by Theorem 3.9. Consider
the generating unitaries Xx ∈ B(Hx,Hϕ(x)) ⊗B satisfying (ι ⊗δ)(Xx) = Xx
12Ux
13 for all x ∈ ˆG.
Since dim Hϕ(x) = dim Hx, we can take unitary elements ux : Hϕ(x) → Hx. Take uǫ = 1. Deﬁne Yx =
(ux ⊗ 1)Xx and consider Y := ⊕xYx ∈ M( ˆA ⊗B). Because the element ( ˆ∆ ⊗ι)(Y )Y ∗
23Y ∗
13 is invariant under
(ι ⊗ι ⊗δ), we ﬁnd a unitary element Ω ∈ M( ˆA ⊗ ˆA) such that
( ˆ∆ ⊗ι)(Y ) = (Ω ⊗ 1)Y13Y23 .
Applying ˆ∆ ⊗ι ⊗ι and ι ⊗ ˆ∆ ⊗ι to this equality, we obtain that Ω is a unitary 2-cocycle on ( ˆA, ˆ∆).
It remains to show that ϕ and ϕΩ are isomorphic. Let S ∈ Mor(x,y T© z). Then,
(S ⊗ 1)Yx = ( ˆ∆ ⊗ι)(Y )(S ⊗ 1) = (Ω ⊗ 1)Y13Y23(S ⊗ 1) = (Ω( uy ⊗uz) ⊗ 1)Xy
13Xz
23(S ⊗ 1)
= (Ω(uy ⊗uz) ⊗ 1)(ϕ(S) ⊗ 1)Xx = (Ω(uy ⊗uz)ϕ(S)u∗
x ⊗ 1)Yx .
Hence, ϕΩ (S) = Ω ∗S = (uy ⊗uz)ϕ(S)u∗
x for all S ∈ Mor(x,y T© z).
It is obvious that ϕΩ 1 is isomorphic with ϕΩ 2 if and only if the 2-cocycles Ω 1 and Ω 2 diﬀer by a coboundary.
Fix a normalized unitary 2-cocycle Ω on ( ˆA, ˆ∆) and consider the unitary ﬁber functor ϕΩ . Theorem 3.9
yields C ∗-algebrasBΩ
r andBΩ
u with ergodic coactions δr andδu of full quantum multiplicity. It is, of course,
possible to describe these C ∗-algebras directly in terms of Ω: they correspond to the Ω-twisted group C ∗-
algebras of ( ˆA, ˆ∆). Before we can prove such a statement, we have to introduce a few notations and a bit
of terminology. Such Ω-twisted group C ∗-algebras have been studied by Landstad [19] and Wassermann [28]
when Ω is a unitary 2-cocycle on the dual of a compact group.
Notation 4.6. Denote by H the L2-space of the Haar state h on (A, ∆). We consider A and ˆA as being
represented on H. Denote by V the right regular corepresentation of ( A, ∆). The unitary V is multiplicative
in the sense of [1] and belongs to M( ˆA ⊗A). There exists a canonical unitary u ∈ B(H) with u2 = 1 such
that ˆV := (u ⊗ 1)ΣV Σ(u ⊗ 1) is a multiplicative unitary. We know that uAu ⊂A′, u ˆAu ⊂ ˆA′ and
ˆ∆( x) = V ∗(1 ⊗x)V = ˆV (x ⊗ 1) ˆV ∗ and ( ι ⊗ ∆)( V ) = V12V13 , (ι ⊗ ˆ∆)( ˆV ) = ˆV12 ˆV13.
The unitaries V and ˆV satisfy the pentagonal equation
V12V13V23 =V23V12 and ˆV12 ˆV13 ˆV23 = ˆV23 ˆV12
13
Deﬁnition 4.7. An Ω-corepresentation of ( ˆA, ˆ∆) on a Hilbert space K is a unitary X ∈ M( ˆA ⊗ K(K))
satisfying
( ˆ∆ ⊗ι)(X) = (Ω ⊗ 1)X13X23.
The following lemma can be checked immediately using the formulas in Not ation 4.6 and in particular, the
commutation relation V12 ˆV23 = ˆV23V12.
Lemma 4.8. Denoting ~Ω := (1 ⊗u)ΣΩ ∗Σ(1 ⊗u), the unitary ~ΩV ∈ M( ˆA ⊗ K(H)) is an Ω -corepresentation.
It is called the right regular Ω-corepresentation .
The next lemma is crucial to deﬁne the twisted quantum group C ∗-algebras.
Lemma 4.9. Let X be an Ω -corepresentation of ( ˆA, ˆ∆) on K. Then, [(µ ⊗ι)(X) | µ ∈ ˆA∗] is a unital
C∗-algebra.
Proof. WriteB := [(µ ⊗ι)(X) | µ ∈ ˆA∗]. From the deﬁning relation for an Ω-corepresentation, it follows
that B is an algebra acting non-degenerately on K. Since ( ˆ∆ ⊗ι)(X)X ∗
23 = (Ω ⊗ 1)X13, we have
B = [(µ ⊗η ⊗ι)
(
( ˆ∆ ⊗ι)(X)X ∗
23
)
|µ,η ∈ ˆA∗] = [(µ ⊗η ⊗ι)
( ˆV12X13 ˆV ∗
12X ∗
23
)
|µ,η ∈ ˆA∗]
= [(µ ⊗η ⊗ι)
(
X13 ˆV ∗
12X ∗
23
)
|µ,η ∈ ˆA∗] = [(µ ⊗η ⊗ι)
(
X13
(
(1 ⊗ K(H)) ˆV ∗(K(H) ⊗ 1)
)
12X ∗
23
)
|µ,η ∈ ˆA∗]
= [(µ ⊗η ⊗ι)
(
X13(K(H) ⊗ K(H) ⊗ 1)X ∗
23
)
|µ,η ∈ ˆA∗]
= [(µ ⊗ι)(X)(η ⊗ι)(X)∗ |µ,η ∈ ˆA∗] = [BB ∗].
Here we used the regularity of the multiplicative unitary ˆV . It follows that B is a C ∗-algebra. Since Ω is
normalized, we have (pǫ ⊗ 1)X =pǫ ⊗ 1 and hence, B is unital.
Deﬁnition 4.10. We deﬁne the unital C ∗-algebras
C∗
r (G, Ω) := [( µ ⊗ι)(~ΩV ) |µ ∈ ˆA∗] and C∗
u(G, Ω) := [( µ ⊗ι)(X) |µ ∈ ˆA∗],
where X denotes a universal Ω-corepresentation.
Remark that an Ω-corepresentation X on K is said to be universal if for any Ω-corepresentation Y on
K1, there exists an isometry v : K1 → K such that X(1 ⊗v) = (1 ⊗v)Y . It is clear that a universal
Ω-corepresentation exists and that the C ∗-algebra C∗
u(G, Ω) is well deﬁned up to an isomorphism.
Proposition 4.11. Denote by B the unital ∗-algebra associated by Theorem 3.9 with the unitary ﬁber fun ctor
ϕΩ . Consider the unitaries Xx ∈ B(Hx) ⊗ B generating B. Denote by BΩ
r and BΩ
u the associated reduced
and universal C ∗-algebra.
For any Ω -corepresentationX of ( ˆA, ˆ∆) on a Hilbert space K, we obtain a representation π of B onK given
by (ι ⊗π)(Xx) = (px ⊗ 1)X for all x ∈ ˆG. Taking X = ~ΩV , we get an isomorphism BΩ
r ∼=C∗
r (G, Ω) . Taking
X to be a universal Ω -corepresentation, we get an isomorphism BΩ
u ∼=C∗
u(G, Ω) .
Proof. It is immediate that the formula ( ι⊗π)(Xx) = (px ⊗1)X deﬁnes a one-to-one correspondence between
representations of B and Ω-corepresentations of ( ˆA, ˆ∆). This already shows the isomorphism BΩ
u ∼=C∗
u(G, Ω).
Considerπ : B → B(H) given by (ι ⊗π)(Xx) = (px ⊗ 1)~ΩV . Denote by ω the unique invariant state on B. To
prove the isomorphismBΩ
r ∼=C∗
r (G, Ω), it suﬃces to deﬁne a faithful state ω1 onC∗
r (G, Ω) such that ω1π =ω.
Deﬁne α : C∗
r (G, Ω) → M(K(H) ⊗A) : α(a) = V (a ⊗ 1)V ∗. One veriﬁes that ( ι ⊗α)(~ΩV ) = ( ~ΩV )12V13.
Hence, α :C∗
r (G, Ω) →C∗
r (G, Ω) ⊗A is a coaction satisfying απ = (π ⊗ι)δ. It follows that ( ι ⊗h)α(a) ∈ C1
for all a ∈C∗
r (G, Ω). So, we can deﬁne ω1 by the formula ω1(a)1 = (ι ⊗h)α(a). Clearly, ω1π =ω.
14
