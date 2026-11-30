---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-003-22-spanning-trees
section_title: "Spanning trees"
section_number: 2.2
pages: 4-5
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
One of the combinatorial tools involved in the study of discrete EIT is the
model of (random) spanning trees, and related objects called cycle-rooted
spanning forests on networks. Kirchhoﬀ [22] was the ﬁrst to see the con-
nection between spanning trees and the Laplacian on a network: he showed
that the Laplacian determinant in fact counts spanning trees.
The random spanning tree measure (or UST, for Uniform Spanning T ree)
has for the past 20 years been a remarkably successful and rich a rea of study
in probability theory. The random spanning tree as a probability mode l
4
goes back to at least work of Temperley [31], who gave a bijection be tween
spanning trees on the square grid and domino tilings. Aldous and Brod er
[1, 2] in the 1980s showed a connection between spanning trees and random
walk, giving an algorithm for sampling a UST based on the simple random
walk on the network. Pemantle [28] showed that the unique path bet ween
two points in a UST has the same distribution as the loop-erased random
walk (LER W) between those two points1. Wilson [32] extended this to give a
quick and elegant method of sampling a uniform spanning tree in any gr aph.
Burton and Pemantle [4] proved that the edges of the uniform span ning tree
form a “determinantal process”, that is there is a matrix T indexed by the
edges such that the probability that some set of edges {e1,...,e k} is in the
UST is det(T (ei,ej)1≤i,j≤k). The matrix T is built from the Green’s function
of ∆.
The UST on the grid Z2 received particular attention due to the confor-
mal invariance properties of its scaling limit (limit when the mesh size of t he
grid goes to zero). In particular in [13] we showed that the “winding ﬁ eld”
of the UST on Z2 (which measure the winding of the branches around faces)
converges in the scaling limit to the Gaussian free ﬁeld, a conformally in vari-
ant random function on R2. In [25] Lawler, Schramm and Werner showed
the convergence of the branches of the UST on Z2 in the scaling limit to the
conformally invariant process SLE 2.
As mentioned above, Temperley [31] gave a bijection between spann ing
trees and the dimer model on the square grid; this was later genera lized to
arbitrary graphs in [17] and [18], pointing to a very close relation betw een the
UST and the dimer model. Many of the results discussed below are insp ired
by the corresponding results in the dimer model.
