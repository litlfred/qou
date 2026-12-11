---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-012-decorated-representations
section_title: "Decorated representations"
section_number: null
pages: 12-14
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
Deﬁnition 2.2. A decorated representation ρ of a tangle T is a representation ρ : π(T) →SL2(C)
with a choice of invariant line for each meridian of T. More formally, each component i of the
oriented tangle has a conjugacy class of meridians [xi] ⊂π(T). For a representative xi ∈π(T)
we choose a line Li ⊂C2 (thought of as a set of row vectors) with
Liρ(xi) = Li.
We frequently write Li = [vi] = Span(vi) to indicate vi is an eigenvector spanning Li and call
the pair (gi, [vi]) a decorated matrix.
This deﬁnition does not depend on the choice of representative meridian: if x′
i = y−1xiy is
any other representative of the conjugacy class we assign it the line Liρ(y), since
Liρ(y)ρ(y−1xiy) = Liρ(y).
2. Tangles, octahedral decompositions, and coordinates for representations
12
6 The minus sign here is unfortunately correct:
it matches the conventions of [MR25], which
were chosen before the connection with deco-
rations was fully understood.
[FR92] R. Fenn and C. Rourke, “Racks and links
in codimension two”. doi
7 In [MR25] a log-decoration also includes a
choice of logarithm λ of the distinguished lon-
gitudes deﬁned in Section 2.5. Our invariants
are normalized to remove the dependence on
λ, so we drop it from the deﬁnition.
This choice is called a decoration of component i, and a decoration of ρ is a decoration of each of
the components of T. A decoration of ρ induces an equivalent decoration of any conjugate g−1ρg
in a similar way.
Generically a representation ρ of knot exterior has two decorations, as a diagonalizable matrix
has two eigenspaces. When tr ρ(x) = ±2 but ρ̸ = ±1 is nontrivial (i.e. when ρ is boundary-
parabolic) there is only one decoration, and when ρ(x) = ±1 is trivial there are inﬁnitely many.
As such R(K) is a branched 2-sheeted covering space of the usual SL2(C) representation variety
of K, ramiﬁed over parabolic and trivial representations. Similar statements apply to links and
tangles.
Deﬁnition 2.3. A decorated matrix is a pair (g, [v]) of a matrix g ∈SL2(C) and a left eigenspace
[v] = Span{v} of g. We call the m ∈C× with6
(2.3)
v · g = m−1v
the distinguished eigenvalue of (g, [v]). We frequently write g for (g, [v]). Decorated matrices are
not a group, but we can generalize conjugation to them by
(2.4)
(g1, [v1]) ◁(g2, [v2]) := (g−1
2 g1g2, [v1g2])
The binary operation ◁deﬁnes a quandle [FR92] because it is invertible and satisﬁes
(x ◁y) ◁z = (x ◁z) ◁(y ◁z)
(2.5)
x ◁x = x
(2.6)
Deﬁnition 2.4. Let D be a diagram of a tangle T. A decorated SL2(C)-coloring of D assigns each
arc of D a decorated matrix subject to the rules
(2.7)
g2
g2 ◁g1
g1
g1
g1
g2
g2
g1 ◁−1 g2
We write R(D) for the set of decorated SL2(C)-colorings of D and R(T) = R(D) for some
possibly unspeciﬁed diagram of T. This is well deﬁned by the following lemma:
Lemma 2.5. For any two diagrams D, D′ of the same tangle there is a bijection R(D) →R(D′).
⌟
Proof. Because ◁is invertible colorings are preserved by R2 moves, (2.5) corresponds to R3 moves,
and (2.6) corresponds to R1 moves. Some relevant diagrams occur in the proof of Proposition 3.20.
Deﬁnition 2.6. A log-decorated matrix is a decorated matrix g = (g, [v]) along with a choice
of logarithm µ of the distinguished eigenvalue of g. Our convention is that e2πiµ = m. The
operation ◁extends to log-decorated matrices in the obvious way (by preserving µ). A log-decorated
SL2(C)-coloring7 of a tangle diagram D is a coloring of D by log-decorated matrices satisfying
(2.7).
If D has c components then the space eR(D) of log-decorated SL2(C)-colorings of D is a
Zc-covering of R(D).
Remark 2.7. A decorated representation ρ whose images lies in the diagonal subgroup of SL2(C)
is completely determined by its meridian eigenvalues, so we can identify it with the cohomology
class
σ ∈H1ML; C×
, σ([mi]) = mi
2. Tangles, octahedral decompositions, and coordinates for representations
13
where [mi] is the homology class of the meridian of component i. These are the cohomology
classes used by [CGP14; Bla+16]. From this perspective a log-decoration of ρ is the same thing as a
lift of σ to H1(ML; C).
