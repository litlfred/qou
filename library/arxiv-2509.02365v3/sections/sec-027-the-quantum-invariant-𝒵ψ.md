---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-027-the-quantum-invariant-𝒵ψ
section_title: "The quantum invariant 𝒵ψ"
section_number: null
pages: 36-37
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
N
35
Iψ(T, ρ′, u′, µ) = Iψ(T, ρ, u, µ) . It depends on choice of the log-meridians as
(4.10)
Iψ(T, ρ, u, µ′) = Iψ(T, ρ, u, µ) .
Y
i
ℓ2∆µi
i
(T, ρ, u)
where ∆µi = µ′
i −µi.
⌟
Proof. The claim about log-meridian dependence follows from Theorem 4.3 and the deﬁnition of
ℓ2
i . By Corollary 3.14 the other claims follow from showing that Iψ is a model of T. It is obviously
regular and simple, so we need to prove it sends the Reidemeister move diagrams to identity maps.
It is elementary to check this for the Rfr
1 , R2, and R+−
2
diagrams.
The R3 diagram is nontrivial and follows from the ﬁve-term relation for the lifted dilogarithm.
For any shadow coloring (ρ, u) of R3 we have ℓ2
i = 1 for every component, so Iψ is independent
of the choice of log-meridian. Suppose that (ρ, u) is not pinched. Using the same reasoning as in
the proof of Proposition 4.5 we conclude that log Iψ(R3, ρ, u) is equal to the sum of dilogarithms
equation (4.5) associated to the octahedral decomposition τR3. Because the underlying tangle of
the R3 diagram is isotopic to three unlinked strands there is a series of 3-2 moves (which the lifted
dilogarithm (4.5) is invariant under) that cancel all of these. We conclude that Iψ(R3, ρ, u) = 1
for every non-pinched shadow coloring (ρ, u) of R3.
As discussed above Iψ(R3, ρ, u, µ) is independent of the choice of µ. Its value at each (ρ, u)
is an endomorphism of a one-dimensional vector space, so we can canonically identify it with
a scalar and thus identify (ρ, u) 7→Iψ(R3, ρ, u) with a holomorphic function on A(R3). By
Lemma 2.17 this space is path-connected. Furthermore Iψ(R3) is constant and equal to 1 on the
full-dimensional subset of non-pinched shadow colorings. By analytic continuation we conclude
(ρ, u) 7→Iψ(R3, ρ, u) is the constant function 1, which is the same as saying Iψ(R3) is the
identity map for every coloring of R3.
5. The quantum invariant Zψ
N
In this section we deﬁne Zψ
N and Zψ
N using the representation theory of the quantum group Uω(sl2).
We use the relationship between the braiding of Uω(sl2), our presentation of it in terms of a Weyl
algebra, and the octahedral coordinates (i.e. the segment and region parameters) in an essential way.
These are discussed in greater detail in [McP22b; McP25; MR25]. Here we emphasize the parts
of the story needed to understand the deﬁnition of Zψ
N and its relationship with Chern-Simons
theory.
We begin by deﬁning the quantum group Uω(sl2) and an embedding of a Weyl algebra ϕ :
W →Uω(sl2). All the Uω(sl2)-modules used in this paper are W-modules with the Uω(sl2)
action deﬁned by X · v := ϕ(X) · v. At q = ω a Nth root of unity W has a natural family
(a, b, µ) 7→ΓN(a, b, µ) of N-dimensional modules with action given by ω-diﬀerence operators.
The elements of ΓN are quasi-periodic functions.
We deﬁne the value of Zψ
N on a point to be one of the modules ΓN(a, b, µ) with parameters
determined by the coloring. Braidings between these modules were previously deﬁned by the
author and Reshetikhin [MR25]. The braidings admit a simpler description in terms of the modules
ΓN(a, b, µ) because quasi-periodic functions naturally capture the algebraic behavior of quantum
dilogarithms. This perspective also shows how to recover (the inverse of) Iψ by setting N = 1. In
this section we focus on the braidings at geometrically nondegenerate crossings: the pinched case is
described in Section 7.
The values of Zψ
N on points and crossings and the pivotal structure of CN show how to associate
a morphism Uω(sl2)-modules to any admissible colored tangle diagram. To show that this is an
5. The quantum invariant Zψ
N
36
17 Our normalization is diﬀerent from the stan-
dard one but is equivalent over a ring where
(q1/2 −q−1/2) is invertible. It could also be
called the quantized function algebra of SL2(C)
because in this normalization q = 1 recovers
the algebra of functions on the Poisson dual
group SL2(C)∗. In the standard normaliza-
tion q = 1 recovers the enveloping algebra
U(sl2).
[Oht02] T. Ohtsuki, Quantum invariants. A
study of knots, 3-manifolds, and their sets
invariant we need to prove Zψ
N respects colored Reiemeister moves (i.e. is a model of T). We
delay the proof to Section 9. In the remainder of this section we discuss the properties of the
tangle invariants Zψ
N and their associated link invariants Zψ
N. Section 6.1 works out some concrete
examples.
