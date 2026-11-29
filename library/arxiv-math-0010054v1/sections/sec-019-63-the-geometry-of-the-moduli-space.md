---
doc_id: arxiv-math-0010054v1
doc_title: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000"
section_id: sec-019-63-the-geometry-of-the-moduli-space
section_title: "The geometry of the moduli space"
section_number: 6.3
pages: 27-28
source_pdf: arxiv-math-0010054v1.pdf
source_sha256: 8c24b3314c27dccb
toc_source: inferred
doc_brief: "arXiv:math/0010054v1 [math.DG] 5 Oct 2000 — We study the special algebraic properties of alternating 3-forms in 6 and 7 dimensions and introduce a diﬀeomorphism-invariant functional on the space of"
---
The geometry of the moduli space
We can now apply the implicit function theorem for Banach spaces to deduce that in
a suﬃciently small neighbourhood U′ of Ω, the subspace f −1(0) ∩U′ is diﬀeomorphic
to a neighbourhood of H(Ω) ∈E1, the space of harmonic 3-forms. Equivalently, the
natural projection p : E →H3(M, R) identiﬁes f −1(0) ∩U′ with a neighbourhood U
of the cohomology class [Ω].
Taking k > 4 for the Sobolev space L2
k(Λ3), we have enough regularity to use the proof
of the Newlander-Nirenberg theorem in [11] to deduce that the critical points of Φ on
U′ ⊂E deﬁne a family of complex structures with trivial canonical bundle on M. We
now have what we need: a family of critical points parametrized by U ⊂H3(M, R).
In this real approach to Calabi-Yau manifolds, the ﬁrst thing we reach is a moduli
space which is an open set in the real vector space H3(M, R). We expect to see a
complex structure on this (though the reader might also appreciate Kodaira’s recol-
lection in [8] “At ﬁrst we did not take notice of the fact that the parameter appearing
in the deﬁnition of a complex manifold is in general a complex one...”). We shall see
next how a complex structure arises in our formalism.
Proposition 17 The open set U ⊂H3(M, R) has the structure of a special pseudo-
K¨ahler manifold of Hermitian signature (1, h2,1 −1).
Proof:
The construction is essentially induced from that on Λ3W ∗of Section 3. In
fact if M is a 6-torus the two are exactly the same.
We made use of the symplectic form
ω(Ω1, Ω2)ǫ = Ω1 ∧Ω2
27
on Λ3W ∗and here we use its integrated form to deﬁne a ﬂat symplectic structure on
H3(M, R): take closed forms Ω1, Ω2 with cohomology classes [Ω1], [Ω2] and deﬁne
ω([Ω1], [Ω2]) =
Z
M
Ω1 ∧Ω2 = ([Ω1] ∪[Ω2])[M].
By Poincar´e duality this is non-degenerate.
If Ωdeﬁnes a complex structure then so does cos θ Ω+ sin θ ˆΩso we may as well
assume that the neighbourhood U is invariant by the circle action
[Ω] 7→cos θ [Ω] + sin θ [ˆΩ].
This vector ﬁeld preserves the symplectic form and has Hamiltonian function
Ψ = ([Ω] ∪[ˆΩ])[M].
From (16) this is essentially the critical value of the functional Φ at the critical point
Ω.
The derivative of the map [Ω] 7→[ˆΩ] on U deﬁnes an almost complex structure since
ˆˆΩ= −Ω, and it is integrable just as in Proposition 5.
All that remains is to determine the signature. Here we use the fact that the ∂¯∂-
lemma implies that the cohomology has a (p, q) decomposition. This is the argument
we used in proving surjectivity: each ¯∂-closed form can be made closed by adding on
a ¯∂-exact form. The determination of the sign is then just as in Proposition 7.
✷
This special pseudo-K¨ahler structure (see [2] for its origins) again has the property
that the circle action is an isometry giving the quotient by the C∗action the structure
of a projective special K¨ahler manifold. This quotient forgets the choice of holomor-
phic 3-form and is a complex manifold of dimension h2,1 which by our construction
parametrizes a family of complex structures on M. Since from Proposition 6, J acts
as i on H2,1, this is, as a complex manifold, the usual Kuranishi moduli space.
