---
doc_id: arxiv-math-0502018v2
doc_title: "Ergodic coactions with large multiplicity and monoidal equivalence of quantum groups by Julien Bichon (a), An De Rijdt (b) and Stefaan V aes(b,c) (a) Laboratoire de Mathématiques A"
section_id: sec-002-commuting-coactions-and-monoidal-equivalence-of
section_title: "Commuting coactions and monoidal equivalence of quantum groups"
section_number: null
pages: 7-12
source_pdf: 0502018v2.pdf
source_sha256: 900aa4cd65121a23
toc_source: outline
---
groups
Our main goal in this section is to show the relation between ergodic co actions of full quantum multiplicity
and monoidal equivalence of compact quantum groups. In Sections 5 and 6, we shall give examples of
monoidally equivalent compact quantum groups, giving rise to new exa mples of ergodic coactions.
The relation between ergodic coactions of full quantum multiplicity an d monoidal equivalence allows us to
classify completely such coactions for the unitary and orthogonal quantum groups Au(F ) and Ao(F ), in
particular for SU q(2).
Deﬁnition 3.1. Two compact quantum groups G = (A, ∆) and G2 = (A2, ∆ 2) are said to be monoidally
equivalent if there exists a bijection ϕ : ˆG → ˆG2 satisfying ϕ(ǫ) = ǫ, together with linear isomorphisms
ϕ : Mor(x1 T© · · · T© xr,y 1 T© · · · T© yk) → Mor(ϕ(x1) T© · · · T© ϕ(xr),ϕ (y1) T© · · · T© ϕ(yk))
satisfying the following conditions:
ϕ(1) = 1 ϕ(S ⊗T ) = ϕ(S) ⊗ϕ(T )
ϕ(S∗) = ϕ(S)∗ ϕ(ST ) = ϕ(S)ϕ(T ) (3.1)
whenever the formulas make sense. In the ﬁrst formula, we consid er 1 ∈ Mor(x,x ) = Mor( x,x T© ǫ) =
Mor(x,ǫ T© x). Such a collection of maps ϕ is called a monoidal equivalence between G and G2.
Remark 3.2. To deﬁne a monoidal equivalence between G and G2, it suﬃces to deﬁne a bijection ϕ : ˆG → ˆG2
satisfying ϕ(ǫ) = ǫ, together with linear isomorphisms ϕ : Mor(x,y 1 T© · · · T© yk) → Mor(ϕ(x),ϕ (y1) T© · · · T©
ϕ(yk)) for k = 1, 2, 3, satisfying
ϕ(1) = 1 (3.2)
ϕ(S)∗ϕ(T ) = ϕ(S∗T ) for all S ∈ Mor(a,x T© y),T ∈ Mor(b,x T© y) (3.3)
ϕ((S ⊗ 1)T ) = (ϕ(S) ⊗ 1)ϕ(T ) for all T ∈ Mor(a,b T© z),S ∈ Mor(b,x T© y) (3.4)
ϕ((1 ⊗S)T ) = (1 ⊗ϕ(S))ϕ(T ) for all T ∈ Mor(a,x T© b),S ∈ Mor(b,y T© z) (3.5)
7
Indeed, such a ϕ admits a unique extension to a monoidal equivalence. Again, (3.2) sho uld be valid for
1 ∈ Mor(x,x ) = Mor(x,x T© ǫ) = Mor(x,ǫ T© x).
Remark 3.3. Observe that the existence of the linear isomorphisms ϕ : Mor(a,b T© c) → Mor(ϕ(a),ϕ (b) T©
ϕ(c)) only says that G and G2 have the same fusion rules . Adding (3.2)–(3.5) means that G and G2 moreover
have the same 6j-symbols (see [12]). Indeed, taking orthonormal bases for all Mor( a,b T© c), we can write
two natural orthonormal bases for Mor( a,x T© y T© z), one given by elements ( S ⊗ 1)T , the other given by
elements (1 ⊗S)T . The coeﬃcients of the transition unitary between both orthonor mal bases are called the
6j-symbols of G.
Remark 3.4. As we shall see in Sections 5 and 6, there are natural examples of mo noidal equivalences
where dim(ϕ(x)) ⁄= dim(x). On the other hand, it is clear that dim q(ϕ(x)) = dimq(x) for all x ∈ G and all
monoidal equivalences ϕ. We shall see in Section 6 that for a certain class of compact quantu m groups (the
universal unitary ones), this equality of quantum dimension is the on ly constraint for monoidal equivalence.
Remark 3.5. It is clear that a monoidal equivalence ϕ in the sense of Deﬁnition 3.1, deﬁnes a monoidal
equivalence in the usual sense (preserving the ∗-operation), between the monoidal categories of ﬁnite dimen-
sional corepresentations of G and G2 ([20]). Moreover, this monoidal equivalence is uniquely determined
up to isomorphism. We prefer to work with the ‘concrete’ data of De ﬁnition 3.1, avoiding all kinds of
identiﬁcations.
Notation 3.6. If two compact quantum groups G = (A, ∆) and G2 = (A2, ∆ 2) are monoidally equivalent,
we write G ∼
mon
G2
Closely related to the notion of monoidal equivalence, is the following n otion of unitary ﬁber functor (see
Proposition 3.12 for the relation between both notions).
Deﬁnition 3.7. Let G = (A, ∆) be a compact quantum group. A unitary ﬁber functor associates to every
x ∈ ˆG a ﬁnite dimensional Hilbert space Hϕ(x) and consists further of linear maps
ϕ : Mor(x1 T© · · · T© xr,y 1 T© · · · T© yk) → B(Hϕ(x1) ⊗ · · · ⊗Hϕ(xr),Hϕ(y1) ⊗ · · · ⊗Hϕ(yk))
satisfying equations (3.1) in Deﬁnition 3.1.
Remark 3.8. We make a remark analogous to 3.2. To deﬁne a unitary ﬁber functor on G, it suﬃces to
associate to every x ∈ ˆG a ﬁnite-dimensional Hilbert space Hϕ(x), with Hϕ(ǫ) = C and to deﬁne linear maps
ϕ : Mor(x,y 1 T© · · · T© yk) → B(Hϕ(x),Hϕ(y1) ⊗ · · · ⊗Hϕ(yk)) for k = 1, 2, 3, satisfying (3.2) – (3.5) as well as
the non-degenerateness assumption
{ϕ(S)ξ |a ∈ ˆG,S ∈ Mor(a,b T© c),ξ ∈Hϕ(a)} is total in Hϕ(b) ⊗Hϕ(c)
for all b,c ∈ ˆG.
Moreover, it follows from Proposition 3.12 below, that a unitary ﬁber functor ϕ on G naturally deﬁnes a
compact quantum group G2 such that ϕ becomes a monoidal equivalence between G and G2.
Theorem 3.9. Consider a compact quantum group G = (A, ∆) and let ϕ be a unitary ﬁber functor on G.
• There exists a unique unital ∗-algebra B equipped with a faithful state ω and unitary elements Xx ∈
B(Hx,Hϕ(x)) ⊗ B for all x ∈ ˆG, satisfying
1. Xy
13Xz
23(S ⊗ 1) = (ϕ(S) ⊗ 1)Xx for all S ∈ Mor(x,y T© z),
2. the matrix coeﬃcients of the Xx form a linear basis of B,
3. (ι ⊗ω)(Xx) = 0 if x ⁄=ǫ.
• There exists a unique coaction δ : B → B ⊗ A satisfying
(ι ⊗δ)(Xx) = Xx
12Ux
13
for all x ∈ ˆG.
8
• The state ω is invariant under δ. Denoting by Br the C ∗-algebra generated by B in the GNS-
representation associated with ω and denoting by Bu the universal enveloping C ∗-algebra of B, the
coactionδ admits a unique extension to a coaction on Br, resp. Bu.
These coactions are reduced, resp. universal and they are er godic and of full quantum multiplicity.
• Every reduced, resp. universal, ergodic coaction of full qu antum multiplicity, arises in this way from a
unitary ﬁber functor.
Proof. Let ϕ be a unitary ﬁber functor on G = (A, ∆). Deﬁne the vector space B = ⊕x∈ˆ G B(Hx,Hϕ(x))∗.
We shall turn this vector space into a ∗-algebra.
Deﬁne natural elements Xx ∈ B(Hx,Hϕ(x)) ⊗ B by (ωx ⊗ι)(Xx) = (δx,yωx)y∈ˆ G for all ωx ∈ B(Hx,Hϕ(x))∗.
By deﬁnition, the coeﬃcients of the Xx form a linear basis of B. Hence, it suﬃces to deﬁne a product and
an involution on the level of the Xx.
It is clear that there exists a unique bilinear multiplication map B × B → B such that
Xy
13Xz
23(S ⊗ 1) = (ϕ(S) ⊗ 1)Xx for all S ∈ Mor(x,y T© z).
But then
(Xa
14Xb
24)Xc
34 ((S ⊗1)T ⊗1) = (ϕ(S)⊗1⊗1)Xy
13Xc
23(T ⊗1) = ((ϕ(S)⊗1)ϕ(T )⊗1)Xx = (ϕ((S ⊗1)T )⊗1)Xx
for all S ∈ Mor(y,a T© b),T ∈ Mor(x,y T© c). Since intertwiners of the form ( S ⊗ 1)T linearly span Mor(x,a T©
b T© c), we conclude that
(Xa
14Xb
24)Xc
34 (S ⊗ 1) = (ϕ(S) ⊗ 1)Xx
for all S ∈ Mor(x,a T© b T© c). Analogously,
Xa
14(Xb
24Xc
34) (S ⊗ 1) = (ϕ(S) ⊗ 1)Xx
for all S ∈ Mor(x,a T© b T© c). This proves the associativity of the product on B. It is clear that Xǫ provides
the unit element of B.
Observe also that
(ϕ(S)∗ ⊗ 1)Xx
13Xy
23 =Xz(S∗ ⊗ 1) (3.6)
for all S ∈ Mor(z,x T© y).
We deﬁne an antilinear map b ↦→b∗ on B such that
(Xx)∗
13(ϕ(t) ⊗ 1) = Xx
23(t ⊗ 1) (3.7)
for all x ∈ ˆG, t ∈ Mor(ǫ,x T© x). This antilinear map is well deﬁned: taking t ∈ Mor(ǫ,x T© x) and
˜t ∈ Mor(ǫ,x T© x), normalized in such a way that ( t∗ ⊗ 1)(1 ⊗ ˜t) = 1, we deﬁne
(
(ωξ,η ⊗ι)(Xx)
) ∗
:= (ω(ξ∗ ⊗1)t,(1⊗η∗ )ϕ(˜t) ⊗ι)(Xx)
for all ξ ∈Hx and η ∈Hϕ(x).
Forξ ∈Hx,η ∈Hϕ(x), we compute
((
(ωξ,η ⊗ι)(Xx)
) ∗) ∗
=
(
(ω(ξ∗ ⊗1)t,(1⊗η∗ )ϕ(˜t) ⊗ι)(Xx)
) ∗
= (ω(((ξ∗ ⊗1)t)∗ ⊗1)˜t,(1⊗((1⊗η∗ )ϕ(˜t))∗ϕ(t)) ⊗ι)(Xx)
= (ωξ,η ⊗ι)(Xx),
in the last step using our particular choice of t and ˜t.
We also get
(t∗ ⊗ 1)(Xx
23)∗ = (ϕ(t)∗ ⊗ 1)Xx
13.
9
Because
(Xx(Xx)∗)13(ϕ(t) ⊗ 1) = Xx
13Xx
23(t ⊗ 1) = ϕ(t) ⊗ 1
and because, by (3.6),
(t∗ ⊗ 1)((Xx)∗Xx)23 =t∗ ⊗ 1,
the elements Xx are unitaries.
Since for all x,y,z ∈ ˆG and S ∈ Mor(z,x T© y),
(Xx
13Xy
23(S ⊗ 1))∗ = ((ϕ(S) ⊗ 1)Xz)∗ = (Xz)∗(ϕ(S)∗ ⊗ 1) = (S∗ ⊗ 1)(Xy
23)∗(Xx
13)∗
by (3.6) and the fact that the Xx are unitary, our involution is anti-multiplicative. We conclude that B a
*-algebra.
Denote by ω the linear functional ω : B → C given by ω(1) = 1 and ( ι ⊗ω)(Xx) = 0 for all x ⁄=ǫ. We show
that ω is a faithful state on B.
Letx,y ∈ ˆG. Take t ∈ Mor(ǫ,x T© x) such thatt∗t = dimq(x). Take ˜t ∈ Mor(ǫ,x T© x) such that (t∗ ⊗1)(1⊗˜t) =
1. Then,
(ωµ,ρ ⊗ι)(Xy)(ωξ,η ⊗ι)(Xx)∗ = (ωµ⊗(ξ∗ ⊗1)t,ρ⊗(1⊗η∗ )ϕ(˜t) ⊗ι)(Xy
13Xx
23).
We conclude that
ω
(
(ωµ,ρ ⊗ι)(Xy)(ωξ,η ⊗ι)(Xx)∗)
=δx,y
1
dimq(x) ⟨µ ⊗ (ξ∗ ⊗ 1)t,t ⟩ ⟨ϕ(t),ρ ⊗ (1 ⊗η∗)ϕ(˜t)⟩
=δx,y
1
dimq(x) ⟨(ξ∗ ⊗ 1)t, (µ∗ ⊗ 1)t⟩⟨ρ,η ⟩
=δx,y
1
dimq(x) ⟨Qxµ,ξ ⟩ ⟨ρ,η ⟩.
Choose orthonormal bases ( fx
i ) for every space Hϕ(x). Any element a ∈ B admits a unique decomposition
a =
∑
x,i
(ωξx
i,f x
i ⊗ι)(Xx)
in terms of vectors ξx
i ∈Hx. Then,
ω(aa∗) =
∑
x,i
1
dimq(x) ⟨Qxξx
i,ξx
i ⟩.
It follows that ω(aa∗) ≥ 0 for all a and that ω(aa∗) = 0 if and only if ξx
i = 0 for all x and i, i.e. if and only
if a = 0.
The deﬁnition of the coaction δ : B → B ⊗ A is obvious and it is clear that ω is invariant under δ. It follows
that we can extend δ to coactions δr, resp. δu of (A, ∆) on Br, resp. Bu. Moreover, ω(x)1 = (ι ⊗h)δr(x) for
all x ∈ Br and analogously for x ∈ Bu. It follows that δr and δu are ergodic coactions. Given the unitary
elementsXx and Theorem 2.9, it follows that δr and δu are of full quantum multiplicity.
By deﬁnition, the coaction δr onBr is reduced and the coaction δu onBu is universal. Indeed, the canonical
∗-subalgebra of Bu generated by the spectral subspaces for δu, is exactly B.
It remains to show that any reduced, resp. universal ergodic coa ction of full quantum multiplicity arises as
above from a unitary ﬁber functor. Let δ :B →B ⊗A be an ergodic coaction of full quantum multiplicity.
Construct for x ∈ ˆG, the unitary elements Xx ∈ B(Hx,Kx) ⊗B as in Section 2. Deﬁne Hϕ(x) :=Kx. Let
S ∈ Mor(x1 T© · · · T© xr,y 1 T© · · · T© yk). The element
Xy1
1,k+1 · · ·Xyk
k,k+1(S ⊗ 1)(Xx1
1,r+1 · · ·Xxr
r,r+1)∗
is invariant under ι ⊗δ. So, we can deﬁne ϕ(S) by the formula
Xy1
1,k+1 · · ·Xyk
k,k+1(S ⊗ 1) = (ϕ(S) ⊗ 1)Xx1
1,r+1 · · ·Xxr
r,r+1
10
for all S ∈ Mor(x1 T© · · · T© xr,y 1 T© · · · T© yk). It is clear that ϕ is a unitary ﬁber functor on G.
Denote by B the ∗-subalgebra of B generated by the spectral subspaces of δ as deﬁned in Section 2. By
deﬁnition, B is generated by the coeﬃcients of the Xx. In order to show that B is isomorphic to the ∗-algebra
deﬁned by the unitary ﬁber functor ϕ, it suﬃces to show that the coeﬃcients of the Xx form a linear basis
of B. But this follows immediately from (2.2).
Deﬁnition 3.10. Two unitary ﬁber functors ϕ and ψ on a compact quantum group G are said to be
isomorphic if there exist unitaries ux ∈ B(Hϕ(x),Hψ(x)) satisfying
ψ(S) = (uy1 ⊗ · · · ⊗uyk )ϕ(S)(u∗
x1 ⊗ · · · ⊗u∗
xr)
for all S ∈ Mor(x1 T© · · · T© xr,y 1 T© · · · T© yk).
Proposition 3.11. Let ϕ and ψ be unitary ﬁber functors on G and denote by δϕ, resp. δψ the associated
coactions on Bϕ, resp. Bψ. Then the following statements are equivalent.
• The ﬁber functors ϕ and ψ are isomorphic.
• There exists a ∗-isomorphism π : Bϕ → Bψ satisfying (π ⊗ι)δϕ =δψπ.
Proof. Straightforward.
The following proposition follows immediately from the Tannaka-Krein r econstruction theorem, but we give
a detailed statement for clarity. Its proof is completely analogous t o the proof of Theorem 3.9.
Proposition 3.12. Letϕ be a unitary ﬁber functor on a compact quantum group G = (A, ∆) .
• There exists a unique universal compact quantum group (A2, ∆ 2) with underlying Hopf ∗-algebra
(A2, ∆ 2) and unitary corepresentations Uϕ(x) ∈ B(Hϕ(x)) ⊗ A2 satisfying
1. Uϕ(y)
13 Uϕ(z)
23 (ϕ(S) ⊗ 1) = (ϕ(S) ⊗ 1)Uϕ(x) for all S ∈ Mor(x,y T© z),
2. the matrix coeﬃcients of the Uϕ(x) form a linear basis of A2.
• {Uϕ(x) | x ∈ G} is a complete set of irreducible corepresentations of (A2, ∆ 2) and ϕ is a monoidal
equivalence of compact quantum groups.
The following result is then a corollary of Theorem 3.9.
Proposition 3.13. Consider two compact quantum groups G = (A, ∆) and G2 = (A2, ∆ 2). Let ϕ : G → G2
be a monoidal equivalence. In particular, ϕ is a unitary ﬁber functor on G.
Denote by Br, resp. Bu the C ∗-algebras associated toϕ as in Theorem 3.9, with dense ∗-subalgebra B. Denote
by δ the corresponding coaction of (A, ∆) on B. Denote by Xx ∈ B(Hx,Hϕ(x)) ⊗ B the unitaries generating
B.
• There is a unique coaction δ2 : B → A 2 ⊗ B satisfying (ι ⊗δ2)(Xx) = Uϕ(x)
13 Xx
23 for all x ∈ ˆG. The
coactionδ2 commutes with δ and extends to Br, resp. Bu, yielding a reduced, resp. universal, ergodic
coaction of full quantum multiplicity.
• Every pair of commuting reduced, resp. universal, ergodic c oactions of full quantum multiplicity arises
in this way from a monoidal equivalence.
Proof. Given the monoidal equivalence ϕ, it is obvious to construct the coaction δ2.
It remains to show the second statement. Let δ : B → B ⊗A and δ2 : B → A2 ⊗B be commuting
ergodic coactions of full quantum multiplicity. Denote by B the unital ∗-subalgebra of B generated by the
spectral subspaces of δ. Using Theorem 3.9, we get a unitary ﬁber functor ϕ on G and we may assume
11
that B and δ are constructed from ϕ as in Theorem 3.9. In particular, B is generated by the coeﬃcients of
Xx ∈ B(Hx,Hϕ(x)) ⊗ B.
Becauseδ andδ2 commute, the element (ι ⊗δ2)(Xx)(Xx)∗
13 is invariant under (ι ⊗ι ⊗δ). Since δ is ergodic
and Xx unitary, we get a unitary element Uϕ(x) ∈ B(Hϕ(x)) ⊗A2 such that ( ι ⊗δ2)(Xx) = Uϕ(x)
12 Xx
13.
Because δ2 is a coaction, we easily compute that Uϕ(x) is a unitary corepresentation of G2.
It remains to show that {Uϕ(x) |x ∈ ˆG} is a complete set of irreducible unitary corepresentations of G2 and
that ϕ is a monoidal equivalence.
Assume that S ∈ Mor(ϕ(x),ϕ (y)). The element ( Xy)∗(S ⊗ 1)Xx ∈ B(Hx,Hy) ⊗B is invariant under ι ⊗δ2,
so it has the form T ⊗ 1, with T ∈ B(Hx,Hy). It follows that T ∈ Mor(x,y ) = δx,yC and hence, S ∈δx,yC.
So, the Uϕ(x) are mutually inequivalent irreducible corepresentations of G2.
In order to show that the set {Uϕ(x) |x ∈ ˆG} exhausts all irreducible corepresentations of G2, it suﬃces to
show, for all a ∈ A 2, that (ι ⊗h2)((1 ⊗a)Uϕ(x)) = 0 for all x ∈ ˆG, implies a = 0. But, given the formula for
δ2, we get ( h2 ⊗ι)((a ⊗ 1)δ2(x)) = 0 for all x ∈B. Since δ2 is of full quantum multiplicity, this implies that
a = 0.
It remains to show that ϕ is a monoidal equivalence. For this, it suﬃces to show that Mor( ϕ(x),ϕ (y) T© ϕ(z)) =
ϕ(Mor(x,y T© z)). If S ∈ Mor(x,y T© z), we use the multiplicativity of δ2 to obtain
(ϕ(S) ⊗ 1 ⊗ 1)Uϕ(x)
12 Xx
13 = (ι ⊗ι ⊗δ2)((ϕ(S) ⊗ 1)Xx) = (ι ⊗ι ⊗δ2)(Xy
13Xz
23(S ⊗ 1))
=Uϕ(y)
13 Xy
14Uϕ(z)
23 Xz
24 (S ⊗ 1 ⊗ 1) = Uϕ(y)
13 Uϕ(z)
23 (ϕ(S) ⊗ 1 ⊗ 1)Xx
13.
It follows that S ∈ Mor(ϕ(x),ϕ (y) T© ϕ(z)). The converse inclusion is shown analogously.
