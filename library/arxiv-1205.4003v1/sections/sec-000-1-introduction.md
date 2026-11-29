---
doc_id: arxiv-1205.4003v1
doc_title: "TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEOREM"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-3
source_pdf: arxiv-1205.4003v1.pdf
source_sha256: 2c7376be07762b15
toc_source: outline
doc_brief: "TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEOREM — The non-commutative Central Limit Theorem (CLT) introduced by Speicher in 1992 states that given a sequence (bi)i≥1 of non-commutative random"
---
In non-commutative probability, probabilistic interpretations of operator algebraic frameworks
give rise to non-commutative analogues of classical results in probability theory.
The general
setting is that of a non-commutative probability space (A, ϕ), formed by a ∗-algebra A, containing
the non-commutative random variables, and a positive linear functional ϕ : A →C, playing the
role of expectation. A particularly rich non-commutative probabilistic framework is Voiculescu’s
free probability [10], which has been found to both parallel and complement the classical theory
(see in-depth treatments in [2, 8, 11]). Whereas free probability can be seen as characterized by the
absence of commutative structure, a parallel – albeit somewhat slower – development has targeted
non-commutative settings built around certain types of commutation relations.
In [9], Speicher showed a non-commutative version of the classical Central Limit Theorem (CLT)
for mixtures of commuting and anti-commuting elements. Speicher’s CLT concerns a sequence of
elements b1, b2 . . . ∈A whose terms pair-wise satisfy the deformed commutation relation bibj =
s(j, i)bjbi with s(j, i) ∈{−1, 1}. It is not a priori clear that the partial sums
SN := b1 + . . . + bN
√
N
(1)
should converge in some reasonable sense, nor that the limit should turn out to be a natural
reﬁnement of the Wick formula for classical Gaussians, but that indeed turns out to be the case. The
following theorem is the “almost sure” version of the Central Limit Theorem of Speicher, presented
as an amalgamation of Theorem 1 of [9] and Lemma 1 of [9]. Throughout this paper, P2(2n)
will denote the collection of pair-partitions of [2n], with each V ∈P2(2n) uniquely written as
This research was supported by the Claude E. Shannon Research Assistantship at MIT and the Chateaubriand
Fellowship, held at the Institut Gaspard Monge of the Univerist´e Paris-Est.
1
arXiv:1205.4003v1  [math.PR]  17 May 2012
V = {(w1, z1), . . . , (wn, zn)} for w1 < . . . < wn and wi < zi (i = 1, . . . , n). For further prerequisite
deﬁnitions, the reader is referred to Section 2.
Condition 1. Given a ∗-algebra A and a state ϕ : A →C, consider a sequence {bi}i∈N of elements
of A satisfying the following:
(1) for all i ∈N, ϕ(bi) = ϕ(b∗
i ) = 0;
(2) for all for all i, j ∈N with i < j and ϵ, ϵ′ ∈{1, ∗}, ϕ(bϵ
ibϵ′
i ) = ϕ(bϵ
jbϵ′
j );
(3) for all n ∈N and all j(1), . . . , j(n) ∈N, ϵ(1), . . . , ϵ(n) ∈{1, ∗}, the corresponding mixed
moment is uniformly bounded, viz. |ϕ(Qn
i=1 bϵ(i)
j(i))| ≤αn for some non-negative real αn;
(4) ϕ factors over the naturally ordered products in {bi}i∈N, in the sense of Deﬁnition 2.
Assume that for all i̸ = j and all ϵ, ϵ′ ∈{1, ∗}, bϵ
i and bϵ′
j satisfy the commutation relation
bϵ
ibϵ′
j
= s(j, i) bϵ′
j bϵ
i,
s(j, i) ∈{−1, 1}.
(2)
Theorem 1 (Non-commutative CLT [9]). Consider a non-commutative probability space (A, ϕ)
and a sequence of elements {bi}i∈N in A satisfying Condition 1. Fixing q ∈[−1, 1], let the com-
mutation signs {s(i, j)}1≤i<j be drawn from the collection of independent, identically distributed
random variables taking values in {−1, 1} with E(s(i, j)) = q. Then, for almost every sign sequence
{s(i, j)}1≤i<j, the following holds: for every n ∈N and all ϵ(1), . . . , ϵ(2n) ∈{1, ∗},
lim
N→∞ϕ(Sϵ(1)
N
. . . Sϵ(2n−1)
N
) = 0,
(3)
lim
N→∞ϕ(Sϵ(1)
N
. . . Sϵ(2n)
N
) =
X
V ∈P2(2n)
qcross(V )
n
Y
i=1
ϕ(bϵ(wi)bϵ(zi)) ,
(4)
with SN ∈A as given in (1), V = {(w1, z1), . . . , (wn, zn)}, and where cross(V ) denotes the number
of crossings in V (cf. Deﬁnition 1).
The moment expressions in (3) and (4) may seem familiar. Indeed, this stochastic setting with
the average value of the commutation coeﬃcient set to q turns out to be, from the point of view
of limiting distributions, equivalent to the setting of bounded linear operators on the the q-Fock
space Fq(H ) of Bo˙zejko and Speicher [4]. Speciﬁcally, given a real, separable Hilbert space H
and two elements f, g ∈H , the creation and annihilation operators on Fq(H ), aq(f)∗and aq(g)
respectively, satisfy the q-commutation relation:
aq(f)aq(g)∗−q aq(g)∗aq(f) = ⟨f, g⟩H 1.
(5)
The mixed moments with respect to the vacuum expectation state ϕq of these operators are given
by a Wick-type formula which, compared against (3) and (4), yields that for a unit vector e in
H , limN→∞ϕ(Sϵ(1)
N
. . . Sϵ(n)
N
) = ϕq(aq(e)ϵ(1) . . . aq(e)ϵ(n)) for all n ∈N and ϵ(1), . . . , ϵ(2n) ∈{1, ∗}.
As described in [9], Theorem 1 can be used to provide a general asymptotic model for operators
realizing the relation (5), thus providing non-constructive means of settling the conjecture in [6].
Finally, any sequence {bi}i∈[n] satisfying Condition 1 has a ∗-representation on An := M2(R)⊗n,
where M2(R) denotes the algebra of 2 × 2 real matrices. Matricial models for operators satisfying
the canonical anti-commutation relation, i.e. the fermionic case corresponding to q = −1 in (5),
are well known and are provided by the so-called Jordan-Wigner transform (see e.g. [5] for its
appearance in a closely-related context). By extending the transform to the setting where there
are both commuting and anti-commuting elements and by applying Theorem 1 , Biane [1] obtained
a random matrix model for operators satisfying the q-commutation relation (5).
By replacing
2 × 2 matrices with 4 × 4 block-diagonal matrices, Kemp [7] similarly obtained models for the
corresponding complex family (a(f) + ia(g))/
√
2. To describe the extended Jordan-Wigner model,
2
we make the identiﬁcation An ∼= M2n(R) and let the ∗operation be the conjugate transpose on
M2n(R). Furthermore, let ϕn : M2n(R) →C be the positive map a 7→⟨ae0, e0⟩n, where ⟨, ⟩n is the
usual inner product on Rn and e0 = (1, 0, . . . , 0) an element of the standard basis.
Lemma 1 (Extended Jordan-Wigner Transform [1]). Fix q ∈[−1, 1] and consider a sequence of
commutation coeﬃcients {s(i, j)}i≤j drawn from {−1, 1}. Consider the 2 × 2 matrices {σx}x∈R, γ
given as
σx =

1
0
0
x

,
γ =

0
1
0
0

and, for i = 1, . . . , n, let the element bn,i ∈M2(C)⊗n be given by
bn,i = σs(1,i) ⊗σs(2,i) ⊗. . . ⊗σs(i−1,i) ⊗γ ⊗σ1 ⊗. . . ⊗σ1
|
{z
}
=σ⊗(n−i)
1
.
(6)
Then, for every n ∈N, the non-commutative probablity space (An, ϕn) and the elements bn,1, bn,2,
. . . , bn,n ∈An satisfy Condition 1.
