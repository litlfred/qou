---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-029-93-bad-sequences
section_title: "Bad sequences"
section_number: 9.3
pages: 37-39
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
summable for any x ∈∆α+1, by Remark 2.15, one could try to verify that there
is no injective sequence (Ti)i∈N of trees in A(x) such that c(Ti) ⪯c(Ti+1) for all
i ∈N. However, we will actually prove the stronger statement that there are no
bad sequences, which are deﬁned as follows:
Deﬁnition 9.5. Let x ∈∆α+1 and let (Ti)i∈N be a sequence of trees in A(x). We
say that the sequence is bad if it is injective, R(Ti) ⪰R(Ti+1) for each i ∈N, and
 c(Ti)
c(Ti+1)
n
⪯
c(R(Ti))
c(R(Ti+1))
38
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
for all i, n ∈N.
For instance, Lemma 9.2(1) and (3) immediately imply that there are no bad
sequences in A(x) for any x ∈∆2. The non-existence of bad sequences in a given
A(x) quickly implies the desired summability.
Proposition 9.6. Let x ∈∆α+1. If there are no bad sequences in A(x), then
(c(T ) : T ∈A(x)) is summable.
Proof. Suppose that (c(T ) : T ∈A(x)) is not summable. Then there is an injective
sequence of trees (Ti)i∈N in A(x) such that
c(Ti) ⪯c(Ti+1)
for all i ∈N. After extracting a subsequence, we may assume that R(Ti) ⪰R(Ti+1)
for every i ∈N, as all these roots are terms of x. Therefore, c(R(Ti)) ⪰c(R(Ti+1))
for all i ∈N by Proposition 9.3. It follows that for all i, n ∈N we have
 c(Ti)
c(Ti+1)
n
⪯1 ⪯
c(R(Ti))
c(R(Ti+1)),
so the sequence (Ti)i∈N is bad.
□
Remark 9.7. If (Ti)i∈N is a bad sequence, then all its subsequences are bad. This
follows from the fact that for all i, k, n ∈N we have

c(Ti)
c(Ti+k+1)
n
=


k
Y
j=0
c(Ti+j)
c(Ti+j+1)


n
⪯
k
Y
j=0
c(R(Ti+j))
c(R(Ti+j+1)) =
c(R(Ti))
c(R(Ti+k+1)).
We start with a few special cases in which it is easy to prove that sequences of
trees are not bad.
Proposition 9.8. Let x ∈∆α+1. Let (Ti)i∈N be a sequence of distinct trees in
A(x). If R(Ti) ∈∆for all i ∈N, then (Ti)i∈N is not bad.
Proof. Write Ti = ⟨λi, 0, ti⟩, where ti = c(Ti) is a term of c0(λi). Since λi ∈Term(x)
for each i ∈N, after extracting a subsequence, we may assume that (λi : i ∈N)
is either constant or decreasing.
In the former case, all the contributions c(Ti)
are distinct elements of Term(c0(λ)) for some ﬁxed λ ∈∆, so after extracting a
subsequence we may assume c(Ti) ≻c(Ti+1) for all i ∈N, so the sequence is not
bad. In the latter case, by Lemma 9.2, we may extract a further subsequence and
assume that
c(Ti)
c(Ti+1) =
ti
ti+1
≻
c0(λi)
c0(λi+1) =
c(R(Ti))
c(R(Ti+1)).
Therefore, (Ti)i∈N is not bad.
□
Proposition 9.9. Let t be a term in ∆α+1. Then there are no bad sequences in
A(t).
Proof. Let (Ti)i∈N be a sequence of distinct trees in A(t). We want to prove that
(Ti)i∈N is not bad. Since t is a term, by Proposition 5.17 (c(T ) : T ∈A(t)) is
summable. Thus, extracting a subsequence, we can assume that c(Ti) ≻c(Ti+1)
for every i ∈N. Observing that R(Ti) = t for every i ∈N, it follows that
c(Ti)
c(Ti+1) ≻
1 =
c(R(Ti))
c(R(Ti+1)), and therefore (Ti)i∈N is not bad.
□
TRANSSERIES AS GERMS OF SURREAL FUNCTIONS
