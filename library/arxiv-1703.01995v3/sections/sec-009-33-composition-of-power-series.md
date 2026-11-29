---
doc_id: arxiv-1703.01995v3
doc_title: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS"
section_id: sec-009-33-composition-of-power-series
section_title: "Composition of power series"
section_number: 3.3
pages: 13-14
source_pdf: 1703.01995v3.pdf
source_sha256: e18a00c3f58c395a
toc_source: outline
doc_brief: "TRANSSERIES AS GERMS OF SURREAL FUNCTIONS — We show that Écalle’s transseries and their variants (LE and EL- series) can be interpreted as functions from positive inﬁnite surreal numbers to surreal"
---
No[[X]] to germs at zero of surreal functions deﬁned by evaluating a formal power
series P(x) = P
i∈N aiXi ∈No[[X]] at X = ε for any suﬃciently small ε ∈No.
As for traditional power series, we can show that this morphism behaves well with
respect to composition of power series.
Deﬁnition 3.14. Let R be a subﬁeld of No.
Given two formal power series
P(X) := P∞
n=0 anXn and Q(X) := P∞
m=1 bmXm in R[[X]], where Q(X) has
no constant term, their composition (P ◦Q)(X) is deﬁned as the power series
P
k∈N ckXk ∈R[[X]] where c0 = a0 and, for k > 0,
ck =
k
X
n=1
an
X
m1+...+mn=k
bm1 · · · bmn.
Lemma 3.15. Let R be a truncation closed subﬁeld of No and ε ≺R 1.
Let
(ai,j : (i, j) ∈I × J) be a family of surreal numbers in R such that, for any ﬁxed
j ∈J, P
i∈I ai,j exists. Then P
(i,j)∈I×J ai,jεj exists.
Proof. As in the proof of Corollary 3.9, we may assume that Supp(ai,j) ⊆R for all
(i, j) ∈I×J. For a contradiction, suppose that there is an injective sequence of pairs
(in, jn)n∈N and a weakly increasing sequence of monomials mn ∈Supp(ain,jnεjn).
After extracting a subsequence, we may assume that either limn∈N jn = +∞, in
which case we reach a contradiction by Corollary 3.9, or the sequence (jn)n∈N is
constant, so that there is some j ∈J such that mn ∈ain,jεj for every n ∈N. In
this case, it follows that (ai,jεj)i∈I is not summable, which is absurd since P
i∈I ai,j
exists, hence so does εj(P
i∈I ai,j) = P
i∈I ai,jεj.
□
Proposition 3.16. Let R be a truncation closed subﬁeld of No and ε ≺R 1. Let
P(X) := P∞
n=0 anXn and Q(X) := P∞
m=1 bmXm be two power series in R[[X]]
(where Q(X) has no constant term). Then (P ◦Q)(ε) = P(Q(ε)).
Proof. The three sums P(ε), Q(ε) and (P ◦Q)(ε) exist by Corollary 3.9. Since
Q(ε) ≺R 1, P(Q(ε)) exists as well. Let dn,k =
P
m1+...+mn=k
bm1 · · · bmn for k ∈N∗.
By Corollary 3.6,
P(Q(ε)) =
∞
X
n=0
an
 ∞
X
m=1
bmεm
!n
= a0 +
∞
X
n=1
an
∞
X
k=1
dn,kεk.
14
ALESSANDRO BERARDUCCI AND VINCENZO MANTOVA
Note that dn,k = 0 for k < n, so the family (andn,k : n ∈N) is summable for any
k ∈N∗. By Lemma 3.15, the family (andn,kεk : (n, k) ∈N × N∗) is summable.
Therefore, by Corollary 3.2 we have
a0 +
∞
X
n=1
an
∞
X
k=1
dn,kεk = a0 +
∞
X
k=1
∞
X
n=1
andn,kεk = (P ◦Q)(ε).
□
