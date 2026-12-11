---
doc_id: bar-natan-1995-vassiliev
doc_title: "On the Vassiliev knot invariants"
section_id: sec-046-kontsevichs-integral-invariants-page-50
section_title: "Kontsevich’s integral invariants (page 50)"
section_number: null
pages: 50-50
source_pdf: bar-natan-1995-vassiliev.pdf
source_sha256: 16c9299481b99ed1
toc_source: inferred
doc_brief: "On the Vassiliev knot invariants — The theory of knot invariants of ﬁnite type (Vassiliev invariants) is described."
---
7.1.4. Higher products. On B (and therefore also on A) there is a second grading: by the
number of external vertices in a Chinese character.
Furthermore, B has various higher
products; for a positive integer j and a pair of Chinese characters C1, C2 deﬁne mj(C1, C2)
to be the sum over all possible ways of sewing C1 and C2 along j external vertices:
m1

,

= 4
;
m2

,

= 8
+ 4
.
Superﬁcially, m1 and the product of A are deﬁned in similar ways. However, there appears
to be no obvious relation between the two — their images are not even in the same degree!
Problem 7.4. Understand the second grading of A and the higher products mj in terms of
knot theory. Investigate the relations between the mj and the other structures introduced
in this paper.
7.2. Some bad news. The algebra A has a natural involution — simply map every chord
diagram D ∈Dc into the same diagram, only with the orientation of its circle reversed. In
the language deﬁnition 3.11, this is just the operation ψ−1, and therefore by exercise 3.14 it
corresponds to the operation of orientation reversal for knots (reversal of the orientation of
the knot itself, not of the ambient space!). Being an involution, ψ−1 ((ψ−1)∗) decomposes
A (A∗) into a sum of a +1 eigenspace and a −1 eigenspace. Call a diagram D ∈A (a
functional W ∈A∗) even if it satisﬁes ψ−1D = D ((ψ−1)∗W = W) in A (A∗), and call it
odd if it satisﬁes ψ−1D = −D ((ψ−1)∗W = −W).
Problem 7.5. Are there any odd diagrams? (This question was ﬁrst raised by J. Birman)
A computer search has shown that all diagrams are even up to degree 9. This is rather
disturbing because it means that all Vassiliev invariants up to degree 9 are even, i.e., cannot
tell a knot from its inverse (its orientation reversed version). Even worse than that is true —
if conjecture 2 or even conjecture 1 is true, then all Vassiliev invariants are even, contradicting
the hope implicitly expressed in problem 1.1:
Exercise 7.6. Show that via the isomorphism A ↔B, an even (odd) diagram is carried to a
Chinese character with an even (odd) number of external vertices.
Exercise 7.7. Without using theorems 11 or 12, show that if C ∈B is a Chinese character
with an odd number of external vertices, then Φ(C) = 0.
Exercise 7.8. Show that if g is a semi-simple Lie algebra and R is an arbitrary representation
of g, then Wg,R,m is even for every m.
Hint 7.9. Use exercise 6.32 and the fact that every Lie algebra over the complex numbers
has a conjugate-linear involution (The Cartan involution) that carries every representation
to its complex conjugate.
7.3. Bibliographical remarks. In addition to the works mentioned in the body of this
paper, the following papers also discuss Vassiliev invariants: J. C. Baez [4] (Vassiliev invari-
ants for braids, relations with Chern-Simons theory and with quantum gravity) C. Day [14]
(Vassiliev invariants of links), M. Gusarov [18], A. B. Sossinsky [38], T. Stanford [39] (Vas-
siliev invariants of links and graphs), and T. Stanford [40] (Vassiliev invariants for braids,
examples for knots that cannot be separated apart by Vassiliev invariants of a ﬁxed type).
50
