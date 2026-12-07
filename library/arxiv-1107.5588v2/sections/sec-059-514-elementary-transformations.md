---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-059-514-elementary-transformations
section_title: "Elementary transformations."
section_number: 5.1.4
pages: 48-50
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
Elementary transformations are local rearrangements of a resis tor network which preserve
electrical equivalence. There are four types: Y− ∆ transformations, parallel and series
reductions, and removal of dead branches. The Y− ∆ transformations appeared ﬁrst in
1899 in the work of Kennelly [Kenn1899]
48
Recall that a Y-∆- transformation of a resistor network is given by replacing a triangle
∆ with conductances α,β,γ by the graph Y with conductances a,b,c , see Figure 24,
related as follows:
Α
Β
Γ
a
b
c
Figure 24: An example of a Y-∆-transformation.
α = bc
a +b +c, β = ac
a +b +c, γ = ab
a +b +c. (49)
a = αβ +βγ +γα
α , b = αβ +βγ +γα
β , c = αβ +βγ +γα
γ , (50)
The graph transformation induced by moving a zig-zag strand acro ss a crossing of two
other zig-zag strands is a Y-∆ move.
Two more elementary transformations of graphs with conductanc es, called parallel and
series reductions, are shown in Figure 25.
c1 c2 c1 /Plusc2
c1
c2 c1 c2
c1 /Plusc2
Figure 25: Parallel and series reductions.
A last elementary transformation is removing a dead branch , which consist of con-
tracting to a vertex any subgraph which is attached to the rest of the graph by a single
vertex.
A torus graph is said to be minimal if the lifts of any zig-zag path to the plane (the
universal cover of the torus) does not intersect itself, and the lif t of two zig-zag paths to
the plane intersect at most once.
Theorem 5.4. Every torus graph G with conductances c can be reduced to a minimal
torus graph by a sequence of elementary transformations.
Two minimal torus graphs G1,G 2 are topologically equivalent if and only if G2 is related
to G1 or to its dual graph G′
1 by Y- ∆ -moves.
We prove this at the end of Section 5.2.4. The corresponding statem ent for electrical
equivalence is false: there are minimal graphs which are electrically eq uivalent but not
related by Y− ∆ moves. In fact the electrical equivalence class is a subvariety of t he
Hamiltonian dynamical system; see below.
49
