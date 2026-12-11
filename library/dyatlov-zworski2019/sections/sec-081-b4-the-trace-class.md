---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-081-b4-the-trace-class
section_title: "B.4. The trace class"
section_number: null
pages: 500-505
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
We now discuss operators of trace class.
First of all, if A : H →H is
bounded and has ﬁnite rank, then the trace, tr A ∈C, can be deﬁned as
the trace of the restriction of A to any ﬁnite-dimensional subspace V ⊂H
containing the range of A. In fact, if
A =
N−1
X
j=0
aj(uj ⊗vj),
where aj ∈C, uj, vj ∈H, then
(B.4.1)
tr A =
N−1
X
j=0
aj⟨vj, uj⟩.
This gives a linear functional on the space of all ﬁnite-rank operators, and
moreover, as seen directly from (B.4.1),
tr(AB) = tr(BA),
A : H1 →H2, B : H2 →H1,
rank A < ∞.
To extend the notion of trace to inﬁnite rank operators, we give the following
DEFINITION B.17. Let A : H1 →H2 be a compact operator. We say
that A is of trace class, and write A ∈L1(H1; H2), if the trace norm
(B.4.2)
∥A∥1 :=
∞
X
j=0
sj(A)
is ﬁnite. When H1 = H2 = H we write A ∈L1(H).
Proposition B.13 gives the following alternative expression for the trace
class norm:
(B.4.3)
∥A∥1 =
max
{ek},{fℓ}
X
k,ℓ
⟨Aek, fℓ⟩,
where the maximum is taken over all pairs of orthonormal bases of H1 and
H2.
We note that ∥A∥H1→H2 = s0(A) ≤∥A∥1.
For ﬁnite rank opera-
tors (B.4.1) applied to (B.3.3) gives
(B.4.4)
| tr A| ≤∥A∥1.
The partial sums in the deﬁnition of ∥A∥1 can be characterized by the fol-
lowing result of Ky Fan:
B.4. THE TRACE CLASS
501
PROPOSITION B.18. Let A : H1 →H2 be compact. Then for each n,
n−1
X
j=0
sj(A) = max{| tr(QA)| | ∥Q∥H2→H1 ≤1, rank Q ≤n}.
Proof. 1. If ∥Q∥H2→H1 ≤1, then by (B.3.6), sj(QA) ≤sj(A) for all j. On
the other hand, since rank(QA) ≤n, we see that sj(QA) = 0 for j ≥n.
Therefore, by (B.4.4) we have
| tr(QA)| ≤
n−1
X
j=0
sj(QA) ≤
n−1
X
j=0
sj(A).
2. If we consider the decomposition (B.3.3) for A and put Q := Pn−1
j=0 fj⊗ej,
then ∥Q∥H2→H1 ≤1, rank Q ≤n, and by (B.4.1),
tr(QA) = tr
n−1
X
j=0
sj(A)(ej ⊗ej) =
n−1
X
j=0
sj(A).
□
To see that ∥· ∥1 is in fact a norm, it suﬃces to prove
PROPOSITION B.19. For A, B : H1 →H2 compact operators, we have
∥A + B∥1 ≤∥A∥1 + ∥B∥1.
Proof. It suﬃces to prove that for each n,
n−1
X
j=0
sj(A + B) ≤
n−1
X
j=0
sj(A) +
n−1
X
j=0
sj(B).
This follows immediately from Proposition B.18, as for each Q : H2 →H1
with ∥Q∥H2→H1 ≤1 and rank Q ≤n, we have tr(Q(A + B)) = tr(QA) +
tr(QB).
□
The space L1(H1; H2) equipped with the norm ∥• ∥1 is a Banach space,
but we do not prove or use this fact here.
Finite rank operators are dense in L1(H1; H2) since for each A ∈L1(H1; H2),
using (B.3.3) we have
(B.4.5)
n−1
X
j=0
sj(ej ⊗fj) →A
in L1(H1; H2).
Another way of demonstrating this fact, which will be more convenient for
families of operators later, is given by
502
B. THE TRACE CLASS
PROPOSITION B.20. Assume that A ∈L1(H1; H2), H2 is inﬁnite di-
mensional, and (uj)∞
j=1 is a Hilbert basis of H2 respectively. Let ΠN : H2 →
H2 be the orthogonal projection onto the subspace spanned by u1, . . . , uN.
Then
(B.4.6)
∥A −ΠNA∥1 →0
as N →∞.
Proof. 1. Since A is compact and ΠN →I in the strong operator topology
(∥(ΠN −I)u∥H2 →0 for all u ∈H1),
f(N) := ∥(I −ΠN)A∥H1→H2 →0,
N →∞.
(We can for instance use (B.3.3) and sj →0.)
2. From sj((I −ΠN)A) ≤f(N), (B.3.6) and the dominated convergence
theorem we see that
X
j
sj((I −ΠN)A) ≤
X
j
min(sj(A), f(N)) →0,
N →∞
which proves (B.4.6).
□
By (B.3.6) and the fact that sj(A∗) = sj(A), we see that for A ∈L1.
(B.4.7)
∥AB∥1 ≤∥A∥1∥B∥H1→H2,
∥A∥1 = ∥A∗∥1.
In particular, L1(H; H) is a two-sided ideal in the algebra of closed operators
on H.
By (B.4.4), the trace functional on ﬁnite-dimensional operators extends
uniquely to a bounded linear functional tr : L1(H; H) →C, and for each
Hilbert basis uj of H,
(B.4.8)
tr A =
X
j
⟨Auj, uj⟩,
A ∈L1(H; H).
Indeed, this follows immediately from Proposition B.20, since tr(ΠNA) =
PN
j=1⟨Auj, uj⟩.
By approximation by ﬁnite rank operators, we see that for each A ∈
L1(H1; H2) and bounded B : H2 →H1, we have
(B.4.9)
tr(AB) = tr(BA),
A ∈L1(H1; H2), B ∈L(H2; H1).
The fundamental example of trace class operators is given by the following
proposition (see also the example at the end of §B.3).
PROPOSITION B.21. Let X be a manifold of dimension m and A :
Hs(X) →Hs′(X) be bounded, where s′ > s + m. Assume also that the
Schwartz kernel of A has compact support. Then A ∈L1(Hs(X); Hs(X)).
B.4. THE TRACE CLASS
503
Proof. 1. Using coordinate charts and a partition of unity, we can reduce to
the case when X is the m-dimensional torus: X = (R/2πZ)m. By (B.4.7),
it is enough to show that the inclusion operator ι : Hs′(X) →Hs(X) is of
trace class.
2. An orthogonal basis of Hs(X) and Hs′(X) is given by eikx, where k ∈Zm;
we have ι(eikx) = eikx and
∥eikx∥Hs ≤C⟨k⟩s−s′∥eikx∥Hs′.
This gives a decomposition (B.3.3) of ι, and we see that the singular value
corresponding to eikx is bounded by C⟨k⟩s−s′. It remains to note that
X
k∈Zm
⟨k⟩s−s′ < ∞
for s′ > s + m.
□
To compute the trace of an operator on L2, the following formula is
particularly useful:
PROPOSITION B.22. Let X be a manifold with a ﬁxed volume form
d Vol (so that Schwartz kernels – see §A.7 – can be regarded as functions)
and A : D′(X) →C∞
c (X) be an operator with Schwartz kernel KA(x, y) ∈
C∞
c (X × X). Then A : L2(X) →L2(X) is of trace class and
(B.4.10)
tr A =
Z
KA(x, x) d Vol(x).
Proof. 1. We start with the case when A has the form
(B.4.11)
A =
N
X
j=1
aj(uj ⊗vj)
where uj, vj ∈C∞
c (X) and uj ⊗vj is deﬁned by (B.3.2). Note that
KA(x, y) =
N
X
j=1
ajvj(x) uj(y).
Then by (B.4.1),
tr A =
N
X
j=1
aj⟨vj, uj⟩=
N
X
j=1
aj
Z
X
vj(x) uj(x) d Vol(x)
=
Z
X
KA(x, x) d Vol(x)
which proves (B.4.10).
504
B. THE TRACE CLASS
2. For general A, using coordinate charts and a partition of unity, we reduce
to the case when X = (R/2πZ)m. We write the Fourier series of KA,
KA(x, y) =
X
ℓ,r∈Zm
aℓreiℓx+iry
and the series converges in C∞. If eℓ(x) = eiℓx, then we can write
A =
X
ℓ,r∈Zm
aℓre−r ⊗eℓ,
and since the coeﬃcients aℓr are rapidly decreasing, the series converges
in the trace class norm ∥• ∥1. Since the partial sum of the series has the
form (B.4.11), the proof is ﬁnished by the continuity of the trace with respect
to the trace class norm.
□
EXAMPLE. Suppose that (M, dx), and (N, dω) are measure spaces and
that ej(x, ω) ∈L2(M × N). Then
Ku(x) :=
Z
M
Z
N
e1(x, ω)e2(y, ω)u(y)dωdy,
deﬁnes
(B.4.12)
K ∈L1(L2(M)),
tr K =
Z
M×N
e1(x, ω)e2(x, ω)dxdω.
In fact, K = E1E∗
2 where Ej : L2(N) →L2(M) are deﬁned by Ejg(x) =
R
N ej(x, ω)g(ω)dω. If {ψk} is an orthonormal basis of L2(M, dx), then
X
k
∥E∗
j ψk∥2
L2(N) =
Z
M×N
|ej(x, ω)|2dxdω.
Using (B.4.3),
∥K∥L1 =
max
{ϕℓ},{ψk}
X
k,ℓ
⟨Kϕℓ, ψk⟩L2(M)
≤
max
{ϕℓ},{ψk}
X
k,ℓ
∥E∗
1ψk∥2
L2(N)∥E∗
2ϕℓ∥2
L2(N)
= ∥e1∥2
L2(M×N)∥e2∥2
L2(M×N),
and
tr K =
X
k
⟨E∗
2ψk, E∗
1ψk⟩
=
Z
N
X
k
⟨ψk, e2(•, ω)⟩L2(M)⟨e1(•, ω), ψk⟩L2(M)dω
= ⟨e1, e2⟩L2(M×N),
