---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-008-31-deﬁnition
section_title: "Deﬁnition"
section_number: 3.1
pages: 5-6
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
Let GD be a bipartite planar graph, that is, the vertices of GD can be divided into two
subsets B ∪ W and vertices in B (the black vertices) are only adjacent to vertices in
W (the white vertices) and vice versa. Suppose that GD has an isoradial embedding.
Let ν be a critical weight function on GD.
We deﬁne a symmetric matrix ¯∂ indexed by the vertices of GD as follows. If v1 and
v2 are not adjacent ¯∂(v1, v2) = 0. If w and b are adjacent vertices, w being white and
b black, then ¯∂(w, b) = ¯∂(b, w) is the complex number of length ν(wb) and direction
pointing from w to b. If w and b have the same image in the plane then the | ¯∂(w, b)| = 2,
and the direction of ¯∂(w, b) is that which is perpendicular to the corresponding dual
edge (which has nonzero length by deﬁnition), and has sign de termined by the local
orientation. Another useful way to say this is as follows. If rhombus R(wb) has vertices
w, x, b, y in counterclockwise (cclw) order then ¯∂(w, b) is i times the complex vector
x − y.
The matrix ¯∂ deﬁnes the ¯∂ operator. The ¯∂ matrix is also called a Kasteleyn
matrix for the underlying dimer model, see section 10. Since ¯∂ maps CB to CW
and CW to CB, it really consists of two operators ¯∂BW : CB → CW and its transpose
¯∂W B : CW → CB.
As an example, note that when GD = Z2 with edge lengths r =
√
2 the ¯∂ operator
has a more recognizable form,
¯∂f (v) :=
√
2 (f (v + r) − f (v − r) + if (v + ri) − if (v − ri)) .
