---
doc_id: arxiv-math-0503040v3
doc_title: "arXiv:math/0503040v3 [math.RT] 20 Apr 2005"
section_id: sec-016-to-the-memory-of-d-coxeter-page-17
section_title: "To the memory of D. Coxeter (page 17)"
section_number: null
pages: 17-17
source_pdf: 0503040v3.pdf
source_sha256: bf19d2e52303f20f
toc_source: inferred
doc_brief: "arXiv:math/0503040v3 [math.RT] 20 Apr 2005 — The present paper is a revised Russian translation of the paper “A new approach to representation theory of symmetric groups,” Selecta Math., New Series"
---
Recall that the transpositions si from claim (3) of Proposition 4.1 are Coxeter
transpositions. In order to emphasize their role in the context of this section (as
operations on weights α), we call them admissible transpositions. Admissible trans-
positions preserve the set Spec (n) and the set Cont (n) deﬁned in the next section.
The two cases of this proposition correspond to the cases of chain and square from
Sec. 7.
Note that if ai+1̸ = ai ± 1, then in the basis

vα, ci(si −diI)vα

,
where ci = (ai+1 −ai)−1, di = (1 −c2
i )−1/2, the matrix of the transposition si is
orthogonal:
si =

1/r
p
1 −1/r2
p
1 −1/r2
−1/r

,
where r = ai+1−ai. In Young’s papers, this diﬀerence was called the axial distance;
it is the diﬀerence of the contents (see Sec. 5) of the corresponding boxes of Young
tableaux.
5. Main theorems
In this section, we describe the set Spec (n) introduced in Sec. 2 and the equiv-
alence relation ∼. Let us introduce the set Cont (n) of content vectors of length
n.
Deﬁnition. We say that α = (a1, . . . , an) is a content vector,
α = (a1, . . . , an) ∈Cont (n),
if α satisﬁes the following conditions:
(1) a1 = 0;
(2) {aq −1, aq + 1} ∩{a1, . . . , aq−1}̸ = ∅for all q > 1 (i.e., if aq > 0, then
ai = aq −1 for some i < q; and if aq < 0, then ai = aq + 1 for some i < q);
(3) if ap = aq = a for some p < q, then
{a −1, a + 1} ⊂{ap+1, . . . , aq−1}
(i.e., between two occurrences of a in a content vector there should also be occur-
rences of a −1 and a + 1).
It is clear that
Cont (n) ⊂Zn .
Theorem 5.1.
Spec (n) ⊂Cont (n) .
(5.1)
We need the following lemma.
17
