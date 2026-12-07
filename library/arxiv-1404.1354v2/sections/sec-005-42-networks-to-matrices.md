---
doc_id: arxiv-1404.1354v2
doc_title: "Principal minors and rhombus tilings"
section_id: sec-005-42-networks-to-matrices
section_title: "Networks to matrices"
section_number: 4.2
pages: 9-10
source_pdf: arxiv-1404.1354v2.pdf
source_sha256: 09a117f125bf8364
toc_source: outline
doc_brief: "Principal minors and rhombus tilings — The algebraic relations between the principal minors of a generic n× n matrix are somewhat mysterious, see e.g. [LS09]."
---
Conversely, let us explain how to go from an equivalence class of generic networks to a matrix
in M∗
n(C). A network (T,F ) is called standard if T =T0 and F (v0) = 1. The key step is to
construct the map Ψ taking a standard network (T0,F ) to a matrixA such thatFT0,A agrees
with F on U(T0).
Our strategy will be to assign matrix entries Aij in a particular order so that we can
check inductively that the assigned entries forceFA,T0 to agree with F on ever larger subsets
of T0 no matter what the values of the yet unassigned entries of A. In this way we both
construct A and verify that FA,T0 =F . Visualization is easy when working with T0 because
each vertex and rhombus corresponds to a contiguous subdeterminant, the values of FA,T0
at vertices being principal minors of the form det Ai,i+1,...,j
i,i+1,...,j and the values at rhombi being
odd almost-principal minors of the form Ai±1,...,j±1
i,...,j .
Before giving a formal description we illustrate with an example where n = 4. Figure 3
shows the standard tiling of P8 with vertices and rhombi labeled by indeterminates. If A is
a matrix with FT0,A = F then reading values of F on U(T0) along successive dotted paths,
starting from the lower right, determines successive minors of A as follows. The ﬁrst dotted
path contains 1× 1 minors, therefore dictating the matrix entries A11,A 21,A 22,A 32,A 33,A 43
and A44 (notation: two subscripts for matrix entries, whereas one subscript and one super-
script for the corresonding 1 × 1 minor). The second dotted path, read right to left, gives
the negatives of the minorsA12
12,A 12
23,A 23
23,A 23
34 thereby determiningA12,A 23,A 34,A 31 andA42.
The third dotted path, read right to left, gives the negatives of the minors A123
123,A 123
234 and
A234
234, thereby determing A13,A 24 and A41. The last value is det A, which now determines
A14, all other entries of A already having been determined. Explicitly, in terms of the
indeterminates labeling the vertices and faces in Figure 3, the matrix is given by


a ac
b + h
b
he
bd + ace
bd + hj
bcd + aj
bd + hj
ci + m
i X
b c ce
d + j
d
jg
df + ceg
df + jl
def + cl
df + jl
ek + o
k
bd
c + i
c d e eg
f + l
f
if
ce + bdf
ce + ik
cde + bk
ce + ik
dj + n
j
df
e + k
e f g


where X =
aceg
bd f + acl
bd f+ ajl
bdef + agj
bd f + ajl
bek + ao
bk + hjl
bcdef + ghj
bcd f+ hjl
bcek + ho
bck + egh
bd f
+ hl
bd f+ dhjl
ceik + dho
cik + hjl
cef i + ghj
cf i + dlm
eik + dmo
ijk + lm
ef i + gm
f i + mo
jn + p
n .
To see why this works in general, divide U(T0) into disjoint paths, each alternating
between vertices and rhombi. The zeroth path is the vertex v0; the ﬁrst path contains the
9
vertices at distance 1 from v0 and the rhombi Ri,i+1 between them. The jth path contains
the vertices at distancej fromv0 and the rhombi between them. This partition is illustrated
by the dotted paths in Figure 3.
Vertices on thejth path,j≥ 1, will induce assignments of elements of A on the (j− 1)st
superdiagonal, where the zeroth superdiagonal is the main diagonal. Rhombi on the jth path
will induce assignments of elements of A on the jth subdiagonal. The zeroth path always
contains the element 1, so provides no new information and does not induce an assignment.
Inductively, we check that for each vertex or rhombus, the equation thatFA,T0 agrees with
F at each new face or vertex, which is the equation detAT
S =c for someS,T ⊆ [n] and some
numberc. This is a multilinear equation with precisely one unassigned variable. Indeed, for
vertices in thejth path it is a speciﬁcation of a contiguous subdeterminant spanning from the
diagonal to the (j− 1)st superdiagonal while for rhombi on this path it is a speciﬁcation of a
contiguous subdeterminant spanning from the ﬁrst subdiagonal down to thejth subdiagonal.
One of these linear equations is degenerate if and only if the cofactor of that determinant
vanishes. The cofactor is the value of F at a position one row closer to the main diagonal.
Genericity of (T0,F ) implies that this is nonzero. This completes the induction. We conclude
there is a unique matrix A for which FA,T0 agrees with F ; we call this Ψ( T0,F ). We have
now proved the ﬁrst and only nontrivial statement in the following theorem.
Theorem 4.2. If (T0,F ) is generic then there is a unique A∈M∗
n(C) such that FA,T0 =F
on U(T0). The map A↦→ (T0,FA,T0) and the map Ψ mapping (T0,F ) to A are two-sided
inverses.
Proof. The construction always produces a matrix A such that FA,T0 agrees with the given
F . If (T,F ) and (T′,F′) are related by a cube move and FA,T =F then FA,T′ =F′ because
the hexahedron hold for the minors of A. Therefore, if ( T,F ) is equivalent to (T,F ′) then
F = F′. This proves there is only one network ( T,F ) in each equivalence class, implying
Proposition 3.1, ensuring that Ψ is well deﬁned, and proving that A↦→ (T0,FA,T0) and Ψ are
inverses.
