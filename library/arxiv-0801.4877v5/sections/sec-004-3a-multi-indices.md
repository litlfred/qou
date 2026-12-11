---
doc_id: arxiv-0801.4877v5
doc_title: "G.A. Edgar, Department of Mathematics, The Ohio State University"
section_id: sec-004-3a-multi-indices
section_title: "3A Multi-Indices"
section_number: null
pages: 11-13
source_pdf: 0801.4877v5.pdf
source_sha256: 695d8978514dce4e
toc_source: outline
doc_brief: "G.A. Edgar, Department of Mathematics, The Ohio State University — From the simplest point of view, transseries are a new kind of ex- pansion for real-valued functions."
---
Multi-Indices
⃝Comment 3.2. The set G of monomials is a group under multiplication.
This group (even the subgroup of monomials xaebx) is not ﬁnitely generated.
But sometimes we will want to consider a ﬁnitely generated subgroup of G. If
µ1, · · · , µn is a set of generators, then the generated group is
n
µk1
1 µk2
2 · · · µkn
n : k1, k2, · · · , kn ∈Z
o
.
We will discuss the use of multi-indices k = (k1, k2, . . . , kn) so that later
µk1
1 µk2
2 · · · µkn
n
can be abbreviated µk and save much writing.
It does no harm to omit the group identity 1 from a list of generators;
replacing some generators by their inverses, we may assume the generators
µj are all small: µj ≺1. (We will think of these as “ratios” between one
term of a series and the next. A ratio set is a ﬁnite set of small monomials.)
Then the correspondence between multi-indices k and monomials µk reverses
the ordering. (That is, if k > p, then µk ≺µp.) This means terminology
that seems right on one side may seem to be backward on the other side.
Even with conventional asymptotic series, larger terms are written to the left,
smaller terms to the right, reversing the convention for a number line.
⃝
Begin with a positive integer n. The set Zn of n-tuples of integers is a group
under componentwise addition. For notation—avoiding subscripts, since we
want to use subscripts for many other things—if k ∈Zn and 1 ≤i ≤n, write
k[i] for the ith component of k. The partial order ≤is deﬁned by: k ≤p iﬀ
k[i] ≤p[i] for all i. And k < p iﬀk ≤p and k̸ = p. Element 0 = (0, 0, · · · , 0)
is the identity for addition.
Deﬁnition 3.3. For m ∈Zn, deﬁne Jm = { k ∈Zn : k ≥m }.
⃝Comment 3.4. For example J(−1,2) =

(k, l) ∈Z2 : k ≥−1, l ≥2
	
. The
sets Jm will be used below (Deﬁnition 3.34) to deﬁne “grids” of monomials.
12
G.A. Edgar
If µ1 = x−1 and µ2 = e−x are the ratios making up the ratio set µ, then

µk : k ∈J(−1,2)
	
=

x−ke−lx : k ≥−1, l ≥2
	
is the corresponding grid.
⃝
Write N = {0, 1, 2, 3, · · ·} including 0.
The subset Nn of Zn is closed
under addition.
Note Jm is the translate of Nn by m.
That is, Jm =
{ k + m : k ∈Nn }. And Nn = J0. Translation preserves order.
The next three propositions explain that the set Jm is well-partially-
ordered (also called Noetherian). These three—which are collectively known
as “Dickson’s Lemma”—are the main reason why many an algorithm in com-
puter algebra (Gr¨obner bases) terminates. Equivalent properties and the use-
fulness in power series rings are discussed in Higman [29] and Erd˝os & Rado
(cited in [29]).
Proposition 3.5. If E ⊆Jm and E̸ = ∅, then there is a minimal element:
k0 ∈E and k < k0 holds for no element k ∈E.
Proof. Because translation preserves order, it suﬃces to do the case of J0 =
Nn. First, { k[1] : k ∈E } is a nonempty subset of N, so it has a least element,
say m1. Then { k[2] : k ∈E, k[1] = m1 } is a nonempty subset of N, so it has
a least element, say m2. Continue. Then k0 = (m1, · · · , mn) is minimal in
E.
Proposition 3.6. Let E ⊆Jm be inﬁnite. Then there is a sequence kj ∈E,
j ∈N, with k0 < k1 < k2 < · · · .
Proof. It is enough to do the case Nn. The proof is by induction on n—it is
true for n = 1. Assume n ≥2. Deﬁne the set eE ⊆Zn−1 by
eE = { (k[1], k[2], · · · , k[n −1]) : k ∈E } .
Case 1. eE is ﬁnite. Then for some p ∈eE, the set
E′ = { k ∈N : (p[1], · · · , p[n −1], k) ∈E }
is inﬁnite. Choose an increasing sequence kj ∈E′ to get the increasing se-
quence in E.
Case 2.
eE is inﬁnite.
By the induction hypothesis, there is a strictly
increasing sequence pj ∈eE. So there is a sequence kj ∈E that is increasing
in every coordinate except possibly the last. If some last coordinate occurs
inﬁnitely often, use it to get an increasing sequence in E. If not, choose a
subsequence of these last coordinates that increases.
Transseries for Beginners
13
Proposition 3.7. Let E ⊆Jm. Then the set Min E of all minimal elements
of E is ﬁnite. For every k ∈E, there is k0 ∈Min E with k0 ≤k.
Proof. No two minimal elements are comparable, so Min E is ﬁnite by Propo-
sition 3.6. If E = ∅, then Min E = ∅vacuously satisﬁes this. Suppose E̸ = ∅.
Then Min E̸ = ∅satisﬁes the required conclusion by Proposition 3.5.
Convergence of sets
Write △for the symmetric diﬀerence operation on sets. We will deﬁne conver-
gence of a sequence of sets Ej ⊆Zn (or indeed any inﬁnite collection (Ei)i∈I
of sets).
Deﬁnition 3.8. Let I be an inﬁnite index set, and for each i ∈I, let Ei ⊆Zn
be given. We say the family (Ei)i∈I is point-ﬁnite iﬀeach p ∈Zn belongs
to Ei for only ﬁnitely many i. Let m ∈Zn. We write Ei
m
−→∅iﬀEi ⊆Jm
for all i and (Ei) is point-ﬁnite. We write Ei →∅iﬀthere exists m such that
Ei
m
−→∅. Furthermore, write Ei
m
−→E iﬀEi ⊆Jm for all i and Ei△E
m
−→∅;
and write Ei →E iﬀEi
m
−→E for some m.
⃝Comment 3.9. Examples in Z = Z1. Let Ei = {i, i+1, i+2, · · ·} for i ∈N.
Then the sequence Ei is point-ﬁnite. And Ei →∅. But let Fi = {−i} for
i ∈N. Again the sequence Fi is point-ﬁnite, but there is no m with Fi ⊆Jm
for all i, so Fi does not converge in this sense.
⃝
This type of convergence is metrizable when restricted to any Jm.
Notation 3.10. For k = (k1, k2, · · · , kn), deﬁne |k| = k1 + k2 + · · · + kn.
Proposition 3.11. Let m ∈Zn. For E, F ⊆Jm, deﬁne
d(E, F) =
X
k∈E△F
2−|k|.
Then for any sets Ei ⊆Jm, we have Ei →E if and only if d(Ei, E) →0. And
d is a metric on subsets of Jm.
