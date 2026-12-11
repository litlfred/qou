---
doc_id: arxiv-1205.4003v1
doc_title: "TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEOREM"
section_id: sec-007-5-random-matrix-models
section_title: "Random Matrix Models"
section_number: 5
pages: 15-16
source_pdf: arxiv-1205.4003v1.pdf
source_sha256: 2c7376be07762b15
toc_source: outline
doc_brief: "TWO-PARAMETER NON-COMMUTATIVE CENTRAL LIMIT THEOREM — The non-commutative Central Limit Theorem (CLT) introduced by Speicher in 1992 states that given a sequence (bi)i≥1 of non-commutative random"
---
Considering some prescribed sequence {µϵ,ϵ′(i, j)}ϵ,ϵ′∈{1,∗},i,j∈N,i̸=j of real-valued commmutation
coeﬃcients satisfying (A)–(B), Lemma 1 exhibits a set of elements of a matrix algebra that satisfy
the corresponding commutativity structure.
The construction is analogous to the one given in
Lemma 1 and the latter is in fact stated in a form that renders the present generalization natural.
Proof of Lemma 2. To show that bϵ′
j = µϵ′,ϵ(j, i) bϵ′
j bϵ
i, it suﬃces to consider the deﬁnitions in (15)
and commute 2 × 2 matrices. Speciﬁcally, let i < j and, by elementary manipulations on tensor
products, note that
bibj =
(σµ(1,i)
⊗
. . .
⊗
σµ(i−1,i)
⊗
γ
⊗
σ1
⊗
. . .
⊗
σ1
⊗
σ⊗(n−j)
1
)
×
(σµ(1,j)
⊗
. . .
⊗
σµ(i−1,j)
⊗
σµ(i,j)
⊗
σµ(i+1,j)
⊗
. . .
⊗
γ
⊗
σ⊗(n−j)
1
)
=
(σµ(1,i)σµ(1,j)) ⊗. . . ⊗(γσµ(i,j)) ⊗(σ1σµ(i+1,j)) ⊗. . . ⊗(σ1γ) ⊗(σ1σ1)⊗(n−j)
(40)
Now note that σxσy = σyσx for all x, y ∈R. Moreover, γσx =
√
tx σxγ. Thus,
γσµ(i,j) =
√
tµ(i, j)σµ(i,j)γ
and
σ1γ = (
√
t)−1γσ1,
and, therefore,
bibj =
√
tµ(i, j)
√
t
bjbi = µ∗,∗(i, j)bjbi = µ1,1(j, i)bjbi.
Next, in commuting b∗
i with bj, the only non-trivial commutations are that of γ∗with σµ(i,j) and
σ∗
1 = σ1 with γ. Since γ∗σx = (
√
tx)−1 σxγ∗, it follows that
b∗
i bj = 1
√
t
1
√
tµ(i, j)bjb∗
i =
1
t µ(i, j)bjb∗
i =
1
t µ∗,∗(i, j)bjb∗
i =
1
µ∗,1(i, j)bjb∗
i = µ1,∗(j, i)bjb∗
i .
The remaining relations now follow by taking adjoints, and the result is that bϵ
ibϵ′
j
= µϵ′,ϵ(j, i) bϵ′
j bϵ
i.
It remains to show that, in addition to the commutation relation, the resulting matrix sequences
also satisfy the assumptions (1)-(4) of Theorem 2.
Start by noting that for a1, . . . , ak ∈M2,
ϕ(a1 ⊗. . . ⊗ak) = (a1)11 . . . (ak)11, where (a)11 := ⟨e1a, e1⟩2. It therefore immediately follows
that for all i ∈N, ϕ(bi) = ϕ(b∗
i ) = 0. By the same token, it is also clear that for all i, j ∈N,
15
ϕ(bib∗
i ) = ϕ(bjb∗
j) = 1 and ϕ(bϵ
ibϵ′
i ) = ϕ(bϵ
ibϵ′
i ) = 0 for ϵ, ϵ′ ∈{1, ∗} with (ϵ, ϵ′)̸ = (1, ∗), and,
furthermore, |ϕ(Qn
i=1 bϵ(i)
j(i))| ≤1 for all n and all choices of exponents and indices. The factoring
over naturally ordered products also follows immediately, completing the proof.
□
Finally, combining Theorem 2 with Lemma 2, and comparing the resulting moments with those
given in Section 2.2, immediately yields the desired asymptotic models for the creation, annihilation,
and ﬁeld operators on the (q, t)-Fock space. For instance, the mixed moments of SN converge to
those of the annihilation operator a(e1), where e1 is an element of the orthonormal basis of H .
More generally, the expressions of Section 2.2 in fact consider systems of operators, e.g. they specify
the joint mixed moments of annihilation operators a(e1), . . . , a(en) associated with basis elements
e1, . . . , en. In order to asymptotically realize the joint moments of a(e1), . . . , a(en) rather than the
moments of a(e1) alone, it suﬃces to consider a sequence SN,1, . . . , SN,n of partial sums built from
non-intersecting subsets of {bi}i∈N. For instance, the fact that ei and ej are orthogonal for i̸ = j
and that the moment ϕq,t(a(ei)a(ej)) vanishes follows (in this asymptotic setting) from the fact
that ϕ(bibj) = 0 for i̸ = j. The general formulation is found in Corollary 1.
Acknowledgements
The author would like to thank her thesis advisors: Todd Kemp for the conver-
sation that gave rise to the idea of revisiting the non-commutative Central Limit Theorem and his encour-
agement to pursue that idea further, and Philippe Biane for his advice and for his hospitality at the Institut
Gaspard Monge during the ﬁnal year of the author’s Ph.D. The author also gratefully acknowledges the
encouragement and advice received from Roland Speicher.
