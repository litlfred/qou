---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-032-tangle-and-link-invariants
section_title: "Tangle and link invariants"
section_number: null
pages: 44-46
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
Above we showed how to interpret the colored segments and crossings of T as maps of Uω-
modules. In other words, we have deﬁned a pre-model Zψ
N of T in CN, hence a 2-functor (as in
Deﬁnition 3.10)
Zψ
N : T →BCN.
Our claim is that Zψ
N(D) depends only on the isotopy class of the colored diagram D = (D, ρ, u, µ).
By Corollary 3.14 this follows from showing that Zψ
N is a model of T valued in CN. We do this in
Section 9, which gives our ﬁrst main result:
Theorem 1. Let T be a oriented, framed tangle, ρ ∈R(T) a decorated representation, and µ a
choice of log-meridians for ρ.
(a) Let D, D′ ∈T be any two decorated SL2(C)-colored diagrams of (T, ρ). Suppose that the
shadow colorings of D and D′ induced by coloring their topmost region by the same vector
u are both admissible. Then
Zψ
N(D, ρ, u, µ) = Zψ
N(D′, ρ′, u, µ)
so Zψ
N(T, ρ, u, µ) := Zψ
N(D, ρ, u, µ) is a colored isotopy invariant, and in particular is
independent of the choice of representative diagram. This invariant is functorial: it respects
disjoint union and composition of tangles.
(b) Suppose that µ, µ′ are two diﬀerent log-meridians for ρ. Assume that each ki = µ′
i −µi is a
multiple of N. Then
(5.17)
Zψ
N(T, ρ, u, µ′) = Zψ
N(T, ρ, u, µ)
Y
i
ℓ−2ki
i
(T).
for the ℓ2
i (T) of Deﬁnition 2.22.
5. The quantum invariant Zψ
N
44
24 The trace of the identity map is called a
quantum dimension, just as the trace of the
identity map on an ordinary vector space is
the dimension.
(c) Suppose T ′ is the same tangle as T but with the framing of component i increased by k, with
the convention that the right-hand twist of (9.4) has framing +1. Then if that component
has log-meridian µi,
Zψ
N(T ′, ρ, u, µ) = ωµi(µi+1−N)Zψ
N(T, ρ, u, µ) .
⌟
Proof. (a) By Corollary 3.14 it suﬃces to show Zψ
N is a model of T. We do this in Section 9.
(b) This follows immediately from Lemma 5.11 and the deﬁnition of ℓ2
i in Section 2.5.
(c) This follows from the computation in Section 9.5 used to show Rfr
1 invariance.
Our invariant is deﬁned not just for tangles with SL2(C) representations ρ but requires the
extra data of a decoration (a trivialization of the bundle deﬁned by ρ near the boundary components)
and log-meridians (more boundary data for a ﬂat connection representing ρ). Part (b) shows that
Zψ
N depends nontrivially on the log-meridians, but in a simple way. We have a similar conjecture
for the dependence on the decoration.
Deﬁnition 5.13. Let (T, ρ, u, µ) be a colored tangle. Let x be a meridian of the ith component
of T, and suppose ρ(x) has eigenspaces [v], [w], with [v] the space determined by the decoration.
The opposite log-decoration of the ith component has eigenspace [w] and log-meridian N −1 −µ.
Conjecture 2. Zψ
N is unchanged when taking the opposite log-decoration. That is, if (T, ˜ρ, u, ˜µ)
is the tangle with the opposite log-decoration on some components, then Zψ
N(T, ˜ρ, u, ˜µ) =
Zψ
N(T, ρ, u, µ) .
⌟
The statement makes sense because Zψ
N(g, [v], µ) and Zψ
N(g, [w], N −1 −µ) are isomorphic
as Uω-modules, so if we change decoration on an open component both sides of the equation have
the same source and target. In Section 6.3 we show that this conjecture holds for Hopf links.
The deﬁnition of Zψ
N(T) makes sense when T is a link, but it vanishes uniformly. This is
a consequence of an algebraic fact: the quantum dimensions24 of the modules Zψ
N(χ) vanish.
Concretely, consider the diagram
g, [v], µ
Its value under Zψ
N is the linear map C →C
1 7→
N−1
X
n=0
|β + n⟩⊗⟨β + n| 7→
N−1
X
n=0
⟨β + n|β + n + 1 −N⟩= 0
i.e. the scalar 0. As a consequence Zψ
N(L, ρ, u) will be 0 for any link L. We can follow the procedure
in Section 3.4 to produce nontrivial link invariants.
Theorem 2. Let L be a (framed, oriented) link, ρ a decorated representation of ML, µ a choice
of log-meridians for ρ, and K a component of L. Choose a diagram D of a cut presentation of
(L, K) (i.e. an open tangle diagram whose closure is L and whose open component is K.)
(a) Let ρ′ be any representation gauge-equivalent to ρ and u any admissible shadow coloring of
(D, ρ). Then
Zψ
N(L, K; ρ, µ) :=
D
Zψ
N(T, ρ′, u, µ)
E
∈C
is an isotopy invariant of (L, K; ρ, µ) that depends only on the gauge class of ρ.
