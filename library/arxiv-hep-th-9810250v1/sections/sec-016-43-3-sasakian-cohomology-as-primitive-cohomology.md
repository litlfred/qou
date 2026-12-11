---
doc_id: arxiv-hep-th-9810250v1
doc_title: "3-Sasakian Manifolds"
section_id: sec-016-43-3-sasakian-cohomology-as-primitive-cohomology
section_title: "3-Sasakian Cohomology As Primitive Cohomology"
section_number: 4.3
pages: 26-27
source_pdf: 9810250v1.pdf
source_sha256: 6fa5866a408150bc
toc_source: inferred
doc_brief: "3-Sasakian Manifolds — 34 sections: Front matter; Deﬁnitions and Basic Properties; Sasakian Manifolds"
---
We are going to consider connection between the cohomology of S and that of Z and
O. We will use the vanishing theorem and orbifold Gysin sequence arguments for the
diagram of orbifold bundles of ♦(S):
4.3.1
S
−−−→
Z.
y
ւ
O
Proposition 4.3.2: Let S be a compact 3-Sasakian manifold of dimension 4n + 3 and
Z = S/S1 be the twistor space.
Then bp(S) = bp(Z) −bp−2(Z), for p ≤2n + 1. In
particular, all odd Betti numbers of Z vanish.
Proof: The result follows form the rational Gysin sequence applied to the orbifold ﬁbra-
tion S1 →S →Z. First, note that the bundle S1 −→S −→Z is a circle V -bundle over a
compact K¨ahler-Einstein orbifold Z. As explained in Section 2, up to a possible Z2 cover,
S is the total space of the unit circle bundle in the dual of the contact line V-bundle on
Z, and the K¨ahler-Einstein metric of Z arises in accordance with the orbifold version of
the Kobayashi’s theorem [Kob, B-G 1] . It follows that the connecting homomorphism
δ is given by wedging with a non-zero multiple of the K¨ahler form of Z.
When Z is
smooth this is well-known to be injective so long as p ≤2n + 2. However, the Lefschetz
decomposition is equally true for compact orbifolds and the result still holds in this more
general situation [B-G 1]. The Gysin sequence therefore reduces to a series of short exact
sequences up to and including H2n+1(S), and the proposition follows.
Proposition 4.3.3: Let S be a compact 3-Sasakian manifold of dimension 4n+3 and let
O = S/F3. Then b2p(S) = b2p(O) −b2p−4(O), for p ≤2n + 1.
Proof: The result follows form the Gysin sequence applied to the orbifold ﬁbration
L →S →O. Since the principal orbit of the Sp(1) action (or generic leaf L) is either
S3 or SO(3) the usual Gysin sequence argument applies as well in this situation (see the
Appendix). We have
· · · →Hi(S, Q) →Hi−3(O, Q)
δ→Hi+1(O, Q) →Hi+1(S, Q) →Hi−2(S, Q) →· · ·
and the statement of the proposition follows easily from the vanishing of the odd Betti
numbers of S.
Recall that the vector space of primitive harmonic p-forms Hp
0(Z, Q) of the orbifold Z
is isomorphic to the cokernel of the injective mapping LZ : Hp−2(Z)֒ →Hp(Z),
p ≤2n
deﬁned by wedging with the K¨ahler 2-form. We deﬁne the primitive Betti numbers b0
p(Z)
of Z as the dimension of Hp
0(Z). Proposition 4.3.2 says that the primitive Betti numbers of
Z are the usual Betti numbers of S and it follows from the fact that for, 0 ≤r ≤2n+1, an
r-form on S is harmonic if and only if it is the lift of a primitive harmonic form on Z [B-G
1]. Similarly, the vector space of primitive harmonic p-forms Hp
0(O, Q) of the orbifold O is
26
isomorphic to the cokernel of the injective mapping LO : Hp−4(O)֒ →Hp(O),
p ≤2n+2
deﬁned by wedging with the quaternionic K¨ahler 4-form Ω. The injectivity of this mapping
is well-known in the smooth case [Bon, Fuj, Kra] and it extends to the orbifold case. We
deﬁne the primitive Betti numbers b0
p(O) of O as the dimension of Hp
0(O). Proposition
4.3.3 says that the primitive Betti numbers of O are the usual Betti numbers of S. Again,
Proposition 4.3.3 is a consequence of the fact that an r-form on S is harmonic if and only
if it is the lift of a primitive harmonic form on O, 0 ≤r ≤2n + 1.
