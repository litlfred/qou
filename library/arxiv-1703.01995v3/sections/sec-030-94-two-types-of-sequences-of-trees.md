---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-030-94-two-types-of-sequences-of-trees
section_title: "Two types of sequences of trees"
section_number: 9.4
pages: 39-39
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
9.4. Two types of sequences of trees. We now distinguish two special types of
sequences of trees, and verify that every injective sequences of trees in some given
A(x) has at least one subsequence of one of the two types.
Deﬁnition 9.10. Let x ∈∆α+1 and let Ti = ⟨rieγi, ni, τi⟩∈A(x) be distinct trees
for i ∈N such that (γi)i∈N is weakly decreasing.
We say that the sequence (Ti)i∈N has type:
(A) if R(τi(j)) ≻γ0 −γi for all i ∈N, j < ni;
(B) if n0 ≥1 and for all i ∈N>0 there is k < ni such that R(τi(k)) ⪯γi−1 −γi.
Note that a sequence (Ti)i∈N may be of neither type. A sequence with ni = 0
for all i ∈N, or with (γi)i∈N constant, is vacuously of type (A). Moreover, for a
sequence of type (B), (γi)i∈N is necessarily strictly decreasing and ni ≥1 for all
i ∈N.
Lemma 9.11. If (Ti)i∈N is a sequence of type (A) or (B), then all its subsequences
have type (A) or (B) respectively.
Proof. Suppose (Ti)i∈N is of type (A) and let (Tij)j∈N be a subsequence. Since
(γi)i∈N is weakly decreasing, for all k < nij we have
R(τij(k)) ≻γ0 −γij ⪰γi0 −γij,
so the subsequence is of type (A).
Now let (Ti)i∈N be a sequence of type (B). Write Ti = ⟨rieγi, ni, τi⟩. Using again
the fact that (γi)i∈N is weakly decreasing, if k is such that R(τi(k)) ⪯γi−1 −γi,
then R(τi(k)) ⪯γj −γi for all j < i, so any any subsequence of (Ti)i∈N is of type
(B).
□
Proposition 9.12. Let x ∈∆α+1 and let Ti = ⟨rieγi, ni, τi⟩∈A(x) be distinct
trees for i ∈N. Then (Ti)i∈N has a subsequence of type (A) or (B).
Proof. After extracting a subsequence, we may assume that (γi)i∈N is weakly de-
creasing. If ni = 0 for every i ∈N, then (Ti)i∈N is of type (A) and we are done.
We can therefore suppose without loss of generality that n0 ≥1.
We proceed by trying to construct a subsequence (Tij)j∈N of type (B), and check
that when the construction fail we ﬁnd a subsequence of type (A). We deﬁne Tij
by induction on j ∈N. For j = 0, we let Tij = Ti0 := T0.
Assuming that Tij has been deﬁned, we have two cases. If R(τi(k)) ≻γij −γi
for all i > ij, k < ni, then the sequence Tij, Tij+1, Tij+2, . . ., has type (A), and we
are done. Otherwise, we let ij+1 be the minimum i for which there exists k such
that R(τi(k)) ⪯γij −γi.
Clearly, either the procedure fails after a ﬁnite number of steps, and we ﬁnd
a subsequence of type (A), or it deﬁnes a subsequence (Tij)j∈N of type (B), as
desired.
□
