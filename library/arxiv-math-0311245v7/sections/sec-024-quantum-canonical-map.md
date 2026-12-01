---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-024-quantum-canonical-map
section_title: "Quantum canonical map"
section_number: null
pages: 43-45
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
We deﬁne a universally positive Laurent polynomial related to the quantum space Xq as an element of
the (non commutative) fraction ﬁeld Tq
i which for any seed i′ is a Laurent polynomial, with positive
integral coeﬃcients, in q and the corresponding quantum X -coordinates Xi. We denote by L+(Xq) the
semiring of universally positive Laurent polynomials on the quantum space Xq. Dropping the condition
of positivity of the coeﬃcients we get the ring of universally Laurent polynomials L(Xq) on the quantum
space Xq.
Let us make a few remarks preceding the conjecture.
1. Given an order on the set I, an element a = (a1,...,a n) ∈ Zn provides a monomial
Xa :=q− P
i<j bεijaiaj
∏
i
Xai
i . (77)
It is ∗-invariant and does not depend on the choice of ordering of I used to deﬁne it (Section 3.1).
2. For any positive space X and a positive integer N there is a subset X (N Zt) ⊂ X (Zt). It consists
of the points whose coordinates in one, and hence in any posit ive coordinate system for X are integers
divisible by N . The canonical map of positive spaces p : A → X induces the map
p : A(Zt) → X (Zt). (78)
Let us take the inverse image of the subset X (N Zt) under this map, and consider the positive abelian
semigroup it generates. We denote it by ZA(N ):
ZA(N ) := Z+
{
p−1 (
X (N Zt)
)}
.
Observe that α ∈ KerL[∗, ∗] provides an element l(α) ∈ A(Zt) which lies in ZA(N ) for all N .
3. Recall that for a split torus H the set H(Zt) is the group of cocharacters X∗(H) of H. In
particular it is an abelian group. The canonical isomorphis m
X∗(HA) = X ∗(HX ∨)
allows us to consider an element α ∈HA(Zt) as a character χα of the torus HX ∨. The inverse image of
this character under the projection θ∨
q delivers a central element
~χq
α := (θ∨
q )∗χα ∈ Center
(
L+(X ∨
q )
)
. (79)
4. The torus HA acts on the A-space. So the abelian group HA(Zt) acts on the set A(Zt). We denote
this action by ∗. In coordinates it looks as follows. Choose a seed i. Then an element α ∈ HA(Zt) is
given by {α1,...,α n} where αi ∈ Z and ∑
jεijαj = 0 for all i ∈I. The element {α1,...,α n} ∈ HA(Zt)
acts on {β1,...,β n} ∈ A (Zt) by
{α1,...,α n} ∗ {β1,...,β n} = {α1 +β1,...,α 1 +βn}.
5. Let p be a prime, q a primitive p-th root of unity. Then Z[q] is the cyclotomic ring. Let (1 −q)
be the ideal generated 1 −q. It is the kernel of the surjective map
πp : Z[q] − →Z/pZ, q ↦− →1.
For a Z[q]-module M denote by πp(M ) the reduction of M modulo the ideal (1 −q). So πp(M ) is an
Fp-vector space.
The following conjecture is the main conjecture in our paper .
Conjecture 4.8 There exists a quantum canonical map, that is, a Γ -equivariant isomorphism
ˆIq : Z+{A(Zt)} ∼− →L+(X ∨
q ) (80)
satisfying the following properties:
1. ˆI1(l) = IA(l).
2. Let a = (a1,...,a n) be the coordinates of l ∈ A(Zt) in a cluster coordinate system. Then the highest
term of ˆIq(l) is Xa =q− P
i<j bεijaiaj ∏
iXai
i .
3. Self-duality: ∗ˆIq(l) = ˆIq(l).
4. ˆIq(l1)ˆIq(l2) = ∑
lcq(l1,l 2;l)ˆIq(l), where the cq(l1,l 2;l) are Laurent polynomials of q with positive
integral coeﬃcients. Moreover cq(l1,l 2;l1 +l2) = 1 .
5. The center at roots of unity : Let N be a positive integer and q a primitive N -th root of unity.
Then the map ˆIq induces an isomorphism
ˆIq
(
ZA(N )
) ∼− →Center
(
L+(X ∨
q )
)
. (81)
6. The quantum Frobenius on L+(X ): Let N ∈ Z>0 and q be a primitive N -th root of unity. Then
the quantum Frobenius map F∗
N , (see Theorem 3.11), is related to the map ˆIq as follows: F∗
N IA(l) =
ˆIq(N ·l), i.e. in every cluster coordinate system {Xi} one has
F∗
N IA(l)(Xi) := IA(l)(XN
i ) = ˆIq(N ·l)(Xi). (82)
7. Let p be a prime, q a primitive p-th root of unity. Then there is a canonical isomorphism
πp
(
L+(Xq)
)
= L+(X ) ⊗ Z/pZ. (83)
8. The map ˆIq transforms the action of an element α ∈HA(Zt) on A(Zt) to the multiplication by the
corresponding central element ~χq
α, given by (79):
ˆIq({α ∗β}) = ~χq
α · ˆIq({β}). (84)
9. Restricting the scalars from Z+ to Z we get isomorphism ˆIq : Z{A(Zt)} ∼− →L(X ∨
q ).
Remarks. 1. The map F∗
N was deﬁned only for those N which satisfy the condition formulated in
Theorem 3.11. Formula (82) suggests a deﬁnition of the quant um Frobenius map F∗
N on the algebra
L(X ) for all N . Indeed, the ﬁrst equality in (82) serves as a deﬁnition of F∗
N in a given cluster coordinate
system {Xi}, and the second would imply that it is independent of the choi ce of the coordinate system.
2. The isomorphism (83) plus (82) obviously imply Frobenius Conjecture (66).
3. The property (84) in the coordinate form looks as follows: assuming ∑
jεijαj = 0,
ˆIq({α1 +β1,...,α n +βn}) = q− P
i<j bεijαiαj
∏
i
Xαi
i · ˆIq({β1,...,β n}).
Property (84) can not even be stated if we skip the Langlands d ual (deﬁned at the end of Section 1.2)
in (80), replacing X ∨
q by Xq. Indeed, there is no canonical isomorphism between X∗(HA) and X ∗(HX ).
