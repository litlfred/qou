---
doc_id: arxiv-math-0503040v3
doc_title: "arXiv:math/0503040v3 [math.RT] 20 Apr 2005"
section_id: sec-027-to-the-memory-of-d-coxeter-page-28
section_title: "To the memory of D. Coxeter (page 28)"
section_number: null
pages: 28-28
source_pdf: 0503040v3.pdf
source_sha256: bf19d2e52303f20f
toc_source: inferred
doc_brief: "arXiv:math/0503040v3 [math.RT] 20 Apr 2005 — The present paper is a revised Russian translation of the paper “A new approach to representation theory of symmetric groups,” Selecta Math., New Series"
---
Proposition 8.2. Formula (8.1) is true for µ = ∅.
Proof. It is easy to see (for example, by induction; see also the proof of Theorem 2.1)
that
X2X3 . . . Xk = sum of all k-cycles in Sk .
(8.2)
The eigenvalue of (8.2) on any vector of the Young basis in V λ equals
(−1)bb! (k −b −1)!
if λ is a hook of height b, and vanishes otherwise. Clearly, the number of one-cycle
permutations in Sk equals (k −1)!, and
dim λ =
k −1
b

if λ is a hook of height b. Taking the trace of (8.2) in V λ proves the proposition. □
Proposition 8.3. For any vector v from the Young basis of V λ/µ,
C[Sk] · v = V λ/µ.
Proof. The space V λ/µ is an irreducible module over the degenerate aﬃne Hecke
algebra H(k).
The vector v is a common eigenvector for all Xi.
Thus, by the
commutation relations in H(k), the space
C[Sk] · v
is H(k)-invariant and hence equals V λ/µ.
□
Proposition 8.4. If λ/µ is not connected, then
χλ/µ((12 . . . k)) = 0 .
Proof. Assume that λ/µ = ν1 ∪ν2, where ν1 and ν2 are two skew Young diagrams
that have no common edge.
Let a = |ν1|, b = |ν2|.
Consider the subspace of
V λ/µ spanned by all tableaux of the form λ/µ that have the numbers 1, 2, . . . , a
in the diagram ν1 and the numbers a + 1, . . . , k in the diagram ν2. Obviously, the
numbers of such tableaux equal precisely the number of tableaux of the form ν1 and
ν2, respectively. Consider the action of the subgroup Sa×Sb of Sk on this subspace.
It follows from the Young formulas that it is isomorphic, as an Sa × Sb-module, to
V ν1 ⊗V ν2 .
By Proposition 8.3, we have an epimorphism
IndSk
Sa×SbV ν1 ⊗V ν2 −→V λ/µ.
(8.3)
The dimensions of both sides of (8.3) equal
k
a

dim ν1 dim ν2 .
Hence (8.3) is an isomorphism.
In the natural basis of the induced representation, the matrix of the operator
corresponding to the permutation (12 . . .k) (as well as any other permutation that
is not conjugate to any element of Sa × Sb) has only zeros on the diagonal. This
proves the proposition.
□
28
