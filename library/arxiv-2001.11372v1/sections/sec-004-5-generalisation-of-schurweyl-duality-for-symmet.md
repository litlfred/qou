---
doc_id: arxiv-2001.11372v1
doc_title: "Fused braids and centralisers of tensor representations of Uq(glN )"
section_id: sec-004-5-generalisation-of-schurweyl-duality-for-symmet
section_title: "Generalisation of Schur–Weyl duality for symmetric powers"
section_number: 5
pages: 22-24
source_pdf: 2001.11372v1.pdf
source_sha256: f2b775d5b8e853a1
toc_source: outline
doc_brief: "Fused braids and centralisers of tensor representations of Uq(glN ) — We present in this paper the algebra of fused permutations and its d eformation the fused Hecke algebra."
---
Let k = (k1, k2, ...)∈ Z∞
≥0 be an inﬁnite sequence of non-negative integers, and let n∈ Z≥0 . Let also N > 1.
We recall that for k≥ 1 we have denoted L(k) the irreducible representation of Uq(glN ) corresponding to
the partition ( k) (the one-line partition with k boxes). We consider here the representation of Uq(glN ) on the
following tensor product:
LN
(k1)⊗···⊗ LN
(kn) .
By convention, for n = 0, this is the trivial representation.
We will use the deﬁnition and properties of minimal central i dempotents (here, for the Hecke algebras)
recalled in general in Appendix A.2.
5.1 Schur–Weyl duality for LN
(k1)⊗···⊗ LN
(kn)
Recall that, for any k≥ 1, the element Pk of Hk(q) deﬁned by (7) is the primitive central idempotent associat ed
to the one-dimensional representation V(k). As such, Pk is equal to the identity in the representation V(k) of
Hk(q) and 0 in every other irreducible representations of Hk(q).
Note that the dimension of V(k) is equal to 1. Therefore, from Formula (14) expressing the Sc hur–Weyl
duality, we deduce immediately that we have the following de composition of Uq(glN )-modules
(LN
(1))⊗k∼= LN
(k)⊕ U , (20)
with the property that
Pk|LN
(k)
= Id LN
(k)
and Pk(U ) = 0 . (21)
Then using (20) and expanding, we have the following decompo sition of Uq(glN )-modules
(LN
(1))⊗k1+···+kn = ( LN
(1))⊗k1⊗···⊗ (LN
(1))⊗kn
= LN
(k1)⊗···⊗ LN
(kn)
⨁ U ′ .
(22)
Now, from its deﬁnition (9), the element Pk,n of Hk1+···+kn(q) acts as Pk1⊗···⊗ Pkn on ( LN
(1))⊗k1+···+kn (this
can be seen directly from the deﬁnition (13) of the action of Hk1+···+kn(q) on this space). Therefore, using
(21) for k = k1,. . . ,k = kn, we obtain that the above decomposition (22) is such that:
Pk,n|LN
(k1) ⊗···⊗LN
(kn)
= Id LN
(k1)⊗···⊗LN
(kn)
and Pk,n(U ′) = 0 . (23)
In other words, the action of Pk,n on (LN
(1))⊗k1+···+kn is the projection on LN
(k1)⊗···⊗ LN
(kn) associated to the de-
composition (22). As recalled in Appendix A.1, we have there fore naturally an action of Pk,nHk1+···+kn(q)Pk,n
on LN
(k1)⊗···⊗ LN
(kn) given by restriction
Pk,nHk1+···+kn(q)Pk,n → End
(
LN
(k1)⊗···⊗ LN
(kn)
)
Pk,nxPk,n ↦→ Pk,nxPk,n|LN
(k1)⊗···⊗LN
(kn)
. (24)
Now we are ready to state the analogue of (the ﬁrst part) of the Schur–Weyl duality.
Theorem 5.1. There is a representation of the algebra Hk,n(q) on LN
(k1)⊗···⊗ LN
(kn) and the image of the
map Hk,n(q)→ End
(
LN
(k1)⊗···⊗ LN
(kn)
)
coincides with the centraliser of the action of Uq(glN ).
22
Proof. Let φ∈ Uq(glN ) and let x∈ Hk1+···+kn(q). From the classical Schur–Weyl duality, we know that
the actions of Pk,nxPk,n and of φ on ( LN
(1))⊗k1+···+kn commute. Moreover, both actions leave the subspace
LN
(k1)⊗···⊗ LN
(kn) invariant, so their restrictions to this subspace commute a s well. So we have that the image
of the map (24) is included in the centraliser of the action of Uq(glN ).
For the reverse inclusion, let y∈ End
(
LN
(k1)⊗···⊗ LN
(kn)
)
which commutes with the action of Uq(glN ).
Extend it by 0 on the subspace U ′ appearing in the decomposition (22) to get an element Y acting on
(LN
(1))⊗k1+···+kn. Obviously this element Y commutes with the action of Uq(glN ). Therefore, from the Schur–
Weyl duality, we have an element Y∈ Hk1+···+kn(q) such that Y is the action of Y on ( LN
(1))⊗k1+···+kn. Then,
we have that y is the action of Pk,nY Pk,n on LN
(k1)⊗···⊗ LN
(kn) and thus we conclude that y belongs to the
image of the map (24).
We just proved that the image of the map (24) coincides with th e centraliser of the action of Uq(glN ).
Finally, the isomorphism of Hk,n(q) with Pk,nHk1+···+kn(q)Pk,n obtained in Proposition 3.5 provides by com-
position with (24) the required action of Hk,n(q) on LN
(k1)⊗···⊗ LN
(kn) with the desired properties.
In view of the preceding result, we make the following deﬁnit ion.
Deﬁnition 5.2. We denote by H
N
k,n(q) the image of the representation Hk,n(q)→ End
(
LN
(k1)⊗···⊗ LN
(kn)
)
and by I N
k,n its kernel.
From the preceding Theorem, we have that H
N
k,n(q) is the centraliser of the action of Uq(glN ) on LN
(k1)⊗
···⊗ LN
(kn) and that it is isomorphic to the quotient of the algebra Hk,n(q) by the ideal I N
k,n.
First description of the ideals I N
k,n. We collect a preliminary result on the ideals I N
k,n for later use.
Recall that I N
k1+···+kn is the ideal of Hk1+···+kn(q) corresponding to the representation of Hk1+···+kn(q) on
(LN
(1))⊗k1+···+kn in the classical Schur–Weyl duality (see Deﬁnition 4.3).
Proposition 5.3. Under the isomorphism between Hk,n(q) and Pk,nHk1+···+kn(q)Pk,n, the ideal I N
k,n corre-
sponds to Pk,nI N
k1+···+knPk,n.
Proof. Let x∈ Hk1+···+kn(q). We have that Pk,nxPk,n belongs to the kernel of the map (24) if and only if
the restriction on LN
(k1)⊗···⊗ LN
(kn) of the action of Pk,nxPk,n is 0. Since Pk,n(U ′) = 0, where U ′ is the
complementary subspace appearing in (22), this is equivale nt to saying that the action of Pk,nxPk,n on the
whole space ( LN
(1))⊗k1+···+kn is 0. In other words, it is equivalent to the fact that Pk,nxPk,n belongs to the
ideal I N
k1+···+kn of Hk1+···+kn(q).
Finally Pk,nxPk,n∈ I N
k1+···+kn implies Pk,nxPk,n∈ Pk,nI N
k1+···+knPk,n since P 2
k,n = Pk,n, and reciprocally,
Pk,nxPk,n∈ Pk,nI N
k1+···+knPk,n implies Pk,nxPk,n∈ I N
k1+···+kn since I N
k1+···+kn is an ideal.
This concludes the proof since I N
k,n is deﬁned as the kernel of the composition of the isomorphism between
Hk,n(q)∼= Pk,nHk1+···+kn(q)Pk,n and the map (24).
Remark 5.4. The centraliser H
N
k,n(q) is described here as a quotient of the algebra Hk,n(q). We recall that
this algebra is isomorphic to Pk,nHk1+···+kn(q)Pk,n. Applying this isomorphism, it is easy to check that by
construction the centraliser H
N
k,n(q) is sent to Pk,nH
N
k1+···+kn(q)Pk,n (where we still denote by Pk,n the image
of Pk,n in H
N
k1+···+kn(q)).
23
This remark illustrates the fact that, for any N , we can follow two diﬀerent paths to reach the centralisers
H
N
k,n(q) from Hk1+···+kn(q), graphically depicted as follows
Hk1+···+kn(q) −→ H
N
k1+···+kn(q)
↓ ↓
Hk,n(q) −→ H
N
k,n(q)
On one hand, we can ﬁrst take a quotient (depending on N ) to obtain H
N
k1+···+kn(q) and then consider inside
each H
N
k1+···+kn(q) the subalgebras obtained by multiplying by the idempotent o n both sides. On the other hand,
we can ﬁrst consider the subalgebra Hk,n(q) of Hk1+···+kn(q) obtained by multiplying by the idempotent on both
sides, and then take a quotient depending on N . Our approach in this paper is to follow the second road and
we emphasize the role of the algebra Hk,n(q) which does not depend on N .
