---
doc_id: arxiv-math-0503040v3
doc_title: "arXiv:math/0503040v3 [math.RT] 20 Apr 2005"
section_id: sec-020-to-the-memory-of-d-coxeter-page-21
section_title: "To the memory of D. Coxeter (page 21)"
section_number: null
pages: 21-21
source_pdf: 0503040v3.pdf
source_sha256: bf19d2e52303f20f
toc_source: inferred
doc_brief: "arXiv:math/0503040v3 [math.RT] 20 Apr 2005 — The present paper is a revised Russian translation of the paper “A new approach to representation theory of symmetric groups,” Selecta Math., New Series"
---
corresponding to the content vector
α(T ν) = (0, 1, 2, . . ., ν1 −1, −1, 0, . . ., ν2 −2, −2, −1, . . .)
from Cont (n). To this end, consider the last box of the last row of ν. Let i be the
number written in this box of T . Transpose i and i + 1, then i + 1 and i + 2, . . . ,
and, ﬁnally, n −1 and n. Clearly, all these transpositions are admissible, and we
obtain a tableau with the number n written in the last box of the last row. Now
repeat the same procedure for n −1, n −2, . . . , 2.
□
Corollary 5.5. If α ∈Spec (n) and α ≈β, β ∈Cont (n), then β ∈Spec (n) and
α ∼β.
Remark 5.6. Our chain of transpositions from the proof of Lemma 5.4, which
connects T and T ν, is minimal possible in the following sense. Denote by s the
permutation that maps T to T ν, i.e., that associates with the number written in a
given box of T the number written in the same box of T ν. Let ℓ(s) be the number
of inversions in s, that is,
ℓ(s) = #{(i, j) ∈{1, . . ., n} | i < j, s(i) > s(j)} .
It is well known that s can be written as the product of ℓ(s) transpositions si
and cannot be written as a shorter product6 .
It is easy to see that our chain
contains precisely ℓ(s) admissible transpositions.
In other words, Cont (n) is a
“totally geodesic” subset of Zn for the action of Sn. That is, along with any two
vectors Cont (n) contains chains of vectors that realize the minimal path between
them in the sense of the word metric with respect to the Coxeter generators.
In the proof of Lemma 5.4 we used the fact that we can transform every tableau
with a given diagram into any other tableau with the same diagram using only
Coxeter transpositions; it is this fact that guaranteed that vectors of the Young basis
with the same diagram lie in the same representation. Thus with each irreducible
representation we can associate the structure of a graph, whose vertices are vectors
of the Young basis and edges are labelled by Coxeter generators and connect pairs
of vectors that can be transformed into each other by the corresponding generator.
These graphs generalize the Bruhat graph (order) on the group Sn.
Remark 5.7. The ﬁrst author (see [2]) introduced the so-called adic transforma-
tions on the spaces of paths of graded graphs; in particular, the Young transfor-
mation (automorphism) on the space of inﬁnite tableaux (i.e., paths in the Young
graph).
This transformation sends a tableau to the next tableau in the lexico-
graphic order on the set of tableaux with a given diagram. Hence any two ﬁnite
tableaux with the same diagram lie on the same orbit of the Young automorphism.
The interval of the orbit that passes through tableaux with a given diagram starts
from the tableau shown in the above ﬁgure (with horizontal monotone numeration)
and ends by the tableau with vertical monotone numeration. But, of course, these
orbits are not geodesic, unlike the above-deﬁned chain of transformations, which
constitutes only a part of an orbit.
Recall that the Young graph Y is an inﬁnite Z-graded graph of Young diagrams
with obvious grading and set of edges. The graph consisting of the ﬁrst n levels is
denoted by Yn.
We proceed to the proof of the central theorem of the paper.
6Simply because ℓ(sig) = ℓ(g) ± 1 for all i and g ∈Sn.
21
