---
doc_id: arxiv-1404.1354v2
doc_title: "Principal minors and rhombus tilings"
section_id: sec-004-41-matrices-to-networks
section_title: "Matrices to networks"
section_number: 4.1
pages: 8-9
source_pdf: arxiv-1404.1354v2.pdf
source_sha256: 09a117f125bf8364
toc_source: outline
doc_brief: "Principal minors and rhombus tilings — The algebraic relations between the principal minors of a generic n× n matrix are somewhat mysterious, see e.g. [LS09]."
---
Let A∈ M∗
n(C) be a matrix and T a tiling of the 2 n-gon. For a vertex v of T , deﬁne
σ(v) = (−1)⌊d/2⌋ where d is the graph distance in the tiling from v to v0. Recall that U(T )
denotes the union of the vertices and faces of T . Deﬁne a function F = FA,T on U(T ) as
follows. Each vertex v of T is naturally associated with a point in Bn, that is, a subset
S⊆ [n]. Let F (v) = σ(v) detAS
S where AS
S is the principal minor of A indexed by S. On a
rhombusRij with vertices v,v +ei,v +ei +ej,v +ej and i<j we assign the value
F (Rij) =σ(v) detKS∪{i}
S∪{j} or σ(v) detKS∪{j}
S∪{i} , whichever is the odd minor; (5)
here again S is the subset of [n] corresponding to v.
Theorem 4.1. For any tilingsT andT′ the networks (T,F A,T ) and (T′,FA,T′) are equivalent.
Consequently the map (A,T )↦→ (T,F A,T ) induces a function Φ mapping each matrix A∈
M∗
m(C) to the equivalence class of (T,F A,T ), which does not depend on T .
Proof. Suppose T and T′ diﬀer by a cube move. The functions FA,T and FA,T′ label the
vertices and faces according to the diagrams in Figure 2 (the matrix is now named A rather
thanM and we use the convention that [S,S∪D] is mapped in the order preserving way to
B3). By Lemma 2.1, these two functions are related by a hexahedron relation and are thus
by deﬁnition equivalent. Any two tilings are connected by a ﬁnite sequence of cube moves,
hence (T,F A,T ) and (T′,FA,T′) are equivalent for any T,T ′. Genericty of A implies FA,T is
nowhere zero, which proves genericity of the equivalence class of ( T,F A,T ).
Remark. This implies Proposition 3.1 for networks in the range of Φ.
8
