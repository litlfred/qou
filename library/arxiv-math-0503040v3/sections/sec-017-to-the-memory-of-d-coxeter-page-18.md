---
doc_id: arxiv-math-0503040v3
doc_title: "arXiv:math/0503040v3 [math.RT] 20 Apr 2005"
section_id: sec-017-to-the-memory-of-d-coxeter-page-18
section_title: "To the memory of D. Coxeter (page 18)"
section_number: null
pages: 18-18
source_pdf: 0503040v3.pdf
source_sha256: bf19d2e52303f20f
toc_source: inferred
doc_brief: "arXiv:math/0503040v3 [math.RT] 20 Apr 2005 — The present paper is a revised Russian translation of the paper “A new approach to representation theory of symmetric groups,” Selecta Math., New Series"
---
Lemma 5.2. Let α = (a1, . . . , an) and ai = ai+2 = ai+1 −1 for some i, i.e., α
contains a fragment of the form (a, a + 1, a). Then
α /∈Spec (n) .
Proof. Let α ∈Spec (n). By claim (2) of Proposition 4.1,
sivα = vα,
si+1vα = −vα ,
i.e., sisi+1sivα = −vα, but si+1sisi+1vα = vα, contradicting the Coxeter relations
sisi+1si = si+1sisi+1 .
□
Proof of Theorem 5.1. Let α = (a1, . . . , an) ∈Spec (n). Since X1 = 0, we have
a1 = 0.
Let us verify conditions (2) and (3) by induction on n. The case n = 2 is trivial.
Assume now that {an −1, an + 1} ∩{a1, . . . , an−1} = ∅. Then the transposition of
n −1 and n is admissible and
(a1, . . . , an−2, an, an−1) ∈Spec (n) .
Hence (a1, . . . , an−2, an) ∈Spec (n −1) and, clearly,
{an −1, an + 1} ∩{a1, . . . , an−2} = ∅,
contradicting the induction hypothesis. This proves the necessity of (2).
Assume that ap = an = a for some p < n, and let
a −1 /∈{ap+1, . . . , an−1} .
We may assume that p is the largest possible, that is, the number a does not occur
between ap and an:
a /∈{ap+1, . . . , an−1} .
Then, by the induction hypothesis, the number a+1 occurs in the set {ap+1, . . . , an−1}
at most once. Indeed, if it occurred at least twice, then, by the induction hypothesis,
the number a would also occur. Thus we have two possibilities: either
(ap, . . . , an) = (a, ∗, . . . , ∗, a) ,
or
(ap, . . . , an) = (a, ∗, . . . , ∗, a + 1, ∗, . . . , ∗, a) ,
where ∗, . . . , ∗stands for a sequence of numbers diﬀerent from a −1, a, a + 1.
In the ﬁrst case, applying n −p −1 admissible transpositions, we obtain
α ∼α′ = (. . . , a, a, . . . ) ,
which contradicts claim (1) of Proposition 4.1.
18
