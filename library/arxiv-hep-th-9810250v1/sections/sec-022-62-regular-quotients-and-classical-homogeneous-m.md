---
doc_id: arxiv-hep-th-9810250v1
doc_title: "3-Sasakian Manifolds"
section_id: sec-022-62-regular-quotients-and-classical-homogeneous-m
section_title: "Regular Quotients And Classical Homogeneous Metrics"
section_number: 6.2
pages: 35-36
source_pdf: 9810250v1.pdf
source_sha256: 6fa5866a408150bc
toc_source: inferred
doc_brief: "3-Sasakian Manifolds — 34 sections: Front matter; Deﬁnitions and Basic Properties; Sasakian Manifolds"
---
We now apply the reduction procedure given in Theorem 6.1.4 to the round unit
sphere S4n+3 to explicitly construct the Riemannian metrics for the 3-Sasakian homoge-
neous manifolds arising from the simple classical Lie algebras. These metrics are precisely
the ones associated to the three inﬁnite families appearing in Theorem 3.2.6. The quo-
tient construction applied to ♦(S4n+3) explicitly describes all metrics in the fundamental
diagrams ♦(G/H), where G is either the special unitary SU(n + 1) or the orthogonal
group SO(n + 1). To carry out this reduction we must set some conventions. We de-
scribe the unit sphere S4n+3 by its embedding in ﬂat space and we represent an element
u = (u1, · · ·, un+1) ∈Hn+1 as a column vector. The quaternionic components of this
vector are denoted by u0 for the real component and by ua for the three imaginary com-
ponents so that we can write u = u0+iu1+ju2+ku3 using the quaternionic units {i, j, k}.
We also deﬁne quaternionic conjugate ¯u = u0 −iu1 −ju2 −ku3.
Now, the inﬁnitesimal generators of the subgroup Sp(1) ⊂H∗acting by the right
multiplication on u are the deﬁning vector ﬁelds ξa for the Sasakian 3-structure. These
vector ﬁelds are given by
6.2.1
ξa
r = u0 ·
∂
∂ua −ua ·
∂
∂u0 −ǫabcub ·
∂
∂uc ,
where the dot indicates sum over the vector components ui and the subscript r means
that these vector ﬁelds are the generators of the right action.
We will ﬁrst consider G = U(1) acting on the sphere S4n+3 as follows
6.2.2
ϕt(u) = τu,
τ = e2πit,
u ∈S4n+3.
Note that this action is actually free on S4n+3 and hence it will be automatically free on
the level set of the moment map. To compute the moment map we identify the imaginary
quaternions R3 with the Lie algebra sp(1) in equation 6.1.1 and the Lie algebra of U(1)
with R, so the moment map is µS : S4n+3 −−→R ⊗sp(1) and it can easily be computed
6.2.3
µS(u) =
n+1
X
α=1
¯uαiuα.
One can easily identify the zero-level set of the moment map with the Stiefel manifold of
complex 2-frames in Cn+1, and the following proposition is then an immediate consequence
of Theorem 6.1.5.
Proposition 6.2.4: Let N = µ−1
S (0) and ι : N֒ →S4n+3 be the inclusion.
Then ι
is an embedding and (N, ι∗gcan) is the complex homogeneous Stiefel manifold V C
2,n+1 =
SU(n+1)/SU(n−1) of 2-frames in Cn+1. Hence, the 3-Sasakian quotient S4n+3///U(1) =
35
V C
2,n+1/U(1) = SU(n + 1)/S(U(n −1) × U(1)) with the 3-Sasakian metric ˇg given by
inclusion ι and submersion π : N −−→N/U(1), i.e., ι∗gcan = π∗ˇg.
Remark 6.2.5: A similar construction can be carried out for the Sp(1)-action on S4n+3
deﬁned by the left multiplication of u by a unit quaternion σ, i.e.,
6.2.6
ϕσ(u) = σu,
σ¯σ = 1,
u ∈S4n+3.
This action is free on S4n+3 and the zero-level set of the corresponding moment map can
be easily identiﬁed with the real Stiefel manifold V R
4,n+1 ≃SO(n+1)/SO(n−3) of 4-frames
in Rn+1 with n ≥4. Hence, the reduced space S4n+3///Sp(1) =
SO(n+1)
SO(n−3)×Sp(1). For the
more detailed and uniform description of the geometry of these two quotients see [B-G-M
2].
