---
doc_id: arxiv-hep-th-9810250v1
doc_title: "3-Sasakian Manifolds"
section_id: sec-025-71-toral-reductions-of-spheres
section_title: "Toral Reductions of Spheres"
section_number: 7.1
pages: 37-38
source_pdf: 9810250v1.pdf
source_sha256: 6fa5866a408150bc
toc_source: inferred
doc_brief: "3-Sasakian Manifolds — 34 sections: Front matter; Deﬁnitions and Basic Properties; Sasakian Manifolds"
---
Using the notation of the previous section we start with the unit (4n+3)-dimensional
sphere embedded in the quaternionic vector space Hn+1. The subgroup of the full isometry
group O(4n + 3) that preserves the quaternionic structure is Sp(n + 1)·Sp(1) acting by
7.1.1
ϕA,σ(u) = Auσ−1,
where A ∈Sp(n + 1) is the quaternionic (n + 1) × (n + 1) matrix of the quaternionic
representation of Sp(n + 1), and σ ∈Sp(1) is a unit quaternion. As the diagonal Z2
acts trivially this is indeed an Sp(n + 1) · Sp(1) action.
The group Sp(n + 1) is the
subgroup of Sp(n + 1)·Sp(1) which preserves the 3-Sasakian structure on S4n+3, so we
have I0(S4n+3, gcan) = Sp(n + 1). We shall consider the maximal torus T n+1 ⊂Sp(n + 1)
and its subgroups. Every quaternionic representation of a k-torus T k on Hn+1 can be
described by an exact sequence 0−−→T k fΩ
−−→T n+1−−→T n+1−k−−→0. The monomorphism fΩ
can be represented by the matrix
7.1.2
fΩ(τ1, . . ., τk) =









k
Y
i=1
τ ai
1
i
. . .
0
...
...
...
0
. . .
k
Y
i=1
τ
ai
n+1
i









,
where (τ1, .., τk) ∈S1 × · · · × S1 = T k are the complex coordinates on T k, and ai
j ∈Z are
the coeﬃcients of a k × (n + 1) integral weight matrix Ω= (al
α)l=1,...,k
α=1,...,n+1 ∈Mk,n+1(Z).
37
Let {el}k
l=1 denote the standard basis for t∗
k ≃Rk. Then the 3-Sasakian moment map
µΩ: S4n+3−−→t∗
k ⊗R3 of the k-torus action deﬁned by ϕ(τ1,...,τk)(u) = fΩ(τ1, . . ., τk)u, is
given by µΩ= P
l µl
Ωel with
7.1.3
µl
Ω(u) =
X
α
¯uαial
αuα.
Let us further denote the triple (T k, fΩ, ϕ(τ1,...,τk)) by T k(Ω).
Definition 7.1.4: N(Ω) = µ−1
Ω(0) and S(Ω) = S4n+3///T k(Ω) = N(Ω)/T k(Ω).
Let S4n+3
H
denote all the points on the sphere where the stability group H ⊂T k is
exactly H. Because T k is Abelian S4n+3
H
= S4n+3
(H) . Furthermore, let KH = T k/H and
denote by S(Ω; H) = S4n+3
H
∩N(Ω)/KH. Following Theorem 6.3.1 we have
Proposition 7.1.5: The quotient S(Ω) = S
H S(Ω; H) is a disjoint union of 3-Sasakian
manifolds, where each stratum S(Ω; H) is smooth.
We will be interested in the case when S(Ω) is a compact orbifold (all stability groups
H for which S4n+3
H
∩N(Ω) are non-empty are discrete) or a compact smooth manifold
(there is only one stratum). Necessary and suﬃcient conditions for this to happen can
be expressed in terms of properties of the matrix Ω. First observe that, without loss of
generality, we can assume that the rank of Ωequals k. Otherwise, one simply has an
action of a torus of lower dimension and the whole problem reduces to considering another
weight matrix Ωwith fewer rows.
We introduce the following terminology: Consider the
n
k

minor determinants
7.1.6
∆α1...αk = det



a1
α1
. . .
a1
αk
...
...
ak
α1
. . .
ak
αk



obtained by deleting n + 1 −k columns of Ω.
Definition 7.1.7: Let Ω∈Mk,n+1(Z) be the weight matrix.
(i) If ∆α1······αk̸ = 0, ∀
1 ≤α1 < · · · < αk ≤n+1, then we say that Ωis non-degenerate.
Suppose Ωis non-degenerate and let g be the kth determinantal divisor, i.e., the gcd
of all the k by k minor determinants ∆α1······αk. Then Ωis said to be admissible if in
addition we have
(ii) gcd(∆α2···αk+1, ..., ∆α1···ˆαs···αk+1, ..., ∆α1···αk) = g for all sequences of length (k+1)
such that 1 ≤α1 < · · · < αs < · · · < αk+1 ≤n + 1.
