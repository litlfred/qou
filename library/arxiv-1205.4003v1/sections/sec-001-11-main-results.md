---
doc_id: arxiv-1205.4003v1
doc_title: "TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEOREM"
section_id: sec-001-11-main-results
section_title: "Main Results"
section_number: 1.1
pages: 3-5
source_pdf: arxiv-1205.4003v1.pdf
source_sha256: 2c7376be07762b15
toc_source: outline
doc_brief: "TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEOREM — The non-commutative Central Limit Theorem (CLT) introduced by Speicher in 1992 states that given a sequence (bi)i≥1 of non-commutative random"
---
Theorem of [9]. The setting now concerns a sequence {bi}i∈N of non-commutative random variables
satisfying the commutation relation
bϵ
ibϵ′
j
= µϵ′,ϵ(j, i) bϵ′
j bϵ
i
with ϵ, ϵ′ ∈{1, ∗}, µϵ′,ϵ(i, j) ∈R,
(7)
for i̸ = j. The consistency of the above commutation relation is ensured by requiring that for all
i < j and ϵ, ϵ′ ∈{1, ∗}
µ1,1(i, j) =
1
µ∗,∗(i, j),
µ1,∗(i, j) =
1
µ∗,1(i, j),
(8)
µ∗,1(i, j) = t µ∗,∗(i, j),
µϵ′,ϵ(j, i) =
1
µϵ,ϵ′(i, j),
(9)
where t > 0 is a ﬁxed parameter that will appear explicitly in the limits of interest. The reader is
referred to the beginning of Section 3 and the Remark 3 of Section 4 for a discussion of the relations
(8)–(9). The conditions underlying the extended non-commutative CLT are now the following.
Condition 2. Given a ∗-algebra A and a state ϕ : A →C, consider a sequence {bi}i∈N of elements
of A satisfying the following:
(1) for all i ∈N, ϕ(bi) = ϕ(b∗
i ) = ϕ(bibi) = ϕ(b∗
i b∗
i ) = ϕ(b∗
i bi) = 0;
(2) for all i, j ∈N and ϵ, ϵ′ ∈{1, ∗}, ϕ(bϵ
ibϵ′
i ) = ϕ(bϵ
jbϵ′
j );
(3) for all n ∈N and all j(1), . . . , j(n) ∈N, ϵ(1), . . . , ϵ(n) ∈{1, ∗}, the corresponding mixed
moment is uniformly bounded, i.e. |ϕ(Qn
i=1 bϵ(i)
j(i))| ≤αn for some non-negative real αn;
(4) ϕ factors over the naturally ordered products in {bi}i∈N, in the sense of Deﬁnition 2.
Assume that for all i̸ = j and all ϵ, ϵ′ ∈{1, ∗}, bϵ(1)
i
and bϵ(2)
j
satisfy the commutation relation
bϵ
ibϵ′
j
= µϵ′,ϵ(j, i) bϵ′
j bϵ
i,
µϵ′,ϵ(j, i) ∈R .
(10)
Theorem 2 (Extended Non-commutative CLT). Consider a noncommutative probability space
(A, ϕ) and a sequence of elements {bi}i∈N in A satisfying Condition 2. Fix q ∈R, t > 0 and
let {µ(i, j)}1≤i<j be drawn from a collection of independent, identically distributed, non-vanishing
random variables, with
E(µ(i, j)) = qt−1 ∈R,
E(µ(i, j)2) = 1.
(11)
Letting µ∗,∗(i, j) = µ(i, j) for 1 ≤i < j, populate the remaining µϵ,ϵ′(i, j), for ϵ, ϵ′ ∈{1, ∗} and
i̸ = j (i, j ∈N), by (8) and (9).
3
Then, for almost every sequence {µ(i, j)}i≤j, the following holds: for every n ∈N and all
ϵ(1), . . . , ϵ(2n) ∈{1, ∗},
lim
N→∞ϕ(Sϵ(1)
N
. . . Sϵ(2n−1)
N
) = 0,
(12)
lim
N→∞ϕ(Sϵ(1)
N
. . . Sϵ(2n)
N
) =
X
V ∈P2(2n)
qcross(V )tnest(V )
n
Y
i=1
ϕ(bϵ(wi)bϵ(zi))
(13)
with SN ∈A as given in (1), V = {(w1, z1), . . . , (wn, zn)}, and where cross(V ) denotes the number
of crossings in V and nest(V ) the number of nestings in V (cf. Deﬁnition 1).
The generalized commutation structure of Theorem 2, compared to Theorem 1, generates a
second combinatorial statistic in the limiting moments – that of nestings in pair partitions. This
reﬁnement also extends to the Fock-space level, with the above limits realized as moments of
creation and annihilation operators on the (q, t)-Fock space [3], brieﬂy overviewed in Section 2.
Compared to (5), the operators of interest now satisfy the commutation relation
aq,t(f)aq,t(g)∗−q aq,t(g)∗aq,t(f) = ⟨f, g⟩H tN,
(14)
where N is the number operator. Note that (11), together with the fact that t > 0, recovers the
fundamental constraint that |q| < t in order for the (q, t)-Fock space to be a bona ﬁde Hilbert
space.
The extended non-commutative CLT of Theorem 2 requires that ϕ(bibi) = ϕ(b∗
i b∗
i ) = ϕ(b∗
i bi) = 0
(cf. Condition 2), not generally needed in Speicher’s setting (Condition 1) except in the asymptotic
models for the q-commutation relation (5). Remark 1 of Section 3 and Remark 4 of Section 4 discuss
the existence of the limits (12) and (13) and the form they take in the absence of this requirement.
Nevertheless, this additional condition is in fact consistent with the natural choice of matrix models
– speciﬁcally, extending Lemma 1, the following is a generalized Jordan-Wigner construction. The
underlying probability space (An, ϕn) remains that of the previous section.
Lemma 2 (Two-parameter Jordan-Wigner Transform). Fix q ∈R, t > 0 and let {µϵ,ϵ′(i, j)}i̸=j,ϵ,ϵ′∈{1,∗}
be a sequence of commutation coeﬃcients, i.e. a sequence of non-zero real numbers satisfying (8)
and (9). Consider the 2 × 2 matrices {σx}x∈R, γ given by
σx =
 1
0
0
√
t x

,
γ =

0
1
0
0

.
For i = 1, . . . , n, let µ(i, j) := µ∗,∗(i, j) and consider the element bn,i ∈M2(R)⊗n given by
bn,i = σµ(1,i) ⊗σµ(2,i) ⊗. . . ⊗σµ(i−1,i) ⊗γ ⊗σ1 ⊗. . . ⊗σ1
|
{z
}
=σ⊗(n−i)
1
.
(15)
Then, for every n ∈N, the non-commutative probablity space (An, ϕn) and the elements bn,1, bn,2,
. . . , bn,n ∈An satisfy Condition 2.
Finally, analogously to [1], Theorem 2 and Lemma 2 together yield an asymptotic random matrix
models for the creation, annihilation, and ﬁeld operators on the (q, t)-Fock space:
Corollary 1. Consider a sequence of commutation coeﬃcients drawn according to Theorem 2 and
the corresponding matrix construction of Lemma 2. Let
SN,k :=
1
√
N
Nk
X
i=N(k−1)+1
bNk,i.
(16)
Then, for any choice of k, i(1), . . . , i(k) ∈N, ϵ(1), . . . , ϵ(k) ∈{1, ∗},
lim
N→∞ϕNk(Sϵ(1)
N,i(1) . . . Sϵ(k)
N,i(k)) = ϕq,t(aq,t(e1)ϵ(1) . . . aq,t(ek)ϵ(k))
(17)
4
and
lim
N→∞ϕNk((SN,i(1) + S∗
N,i(1)) . . . (SN,i(k) + S∗
N,i(k))) = ϕq,t(sq,t(e1) . . . sq,t(ek))
(18)
where ϕq,t is the vacuum expectation state on the (q, t)-Fock space Fq,t(H ), operator aq,t(ei) is the
twisted annihilation operator on Fq,t(H ) associated with the element ei of the orthonormal basis
of H , and sq,t(ei) := aq,t(ei) + aq,t(ei)∗is the corresponding ﬁeld operator.
