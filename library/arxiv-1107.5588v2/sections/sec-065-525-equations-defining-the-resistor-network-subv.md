---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-065-525-equations-defining-the-resistor-network-subv
section_title: "Equations defining the resistor network subvariety."
section_number: 5.2.5
pages: 52-53
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
Denote by VG, EG, FG the number of vertices, edges and faces of the graph G, and
similarlyVΓ ,EΓ ,FΓ those for Γ G. Then FΓ = 2EG. Indeed, every edge E ofG is incident
to four faces of Γ G, and each face of Γ G is counted twice. So one has
dimLΓ =FΓ + 1 = 2EG + 1.
So the codimension of the resistor network subvariety RG isEG. On the other hand, a line
bundle with connection on Γ G which belongs to the subvariety RG satisﬁes the following
conditions:
1. The monodromies around the faces of the graph G and the graph G′ are equal to 1.
2. Given a loop α on the graph G and a loop α′ on the graph G′ whose homology
classes in H1(T, Z) coincide, the monodromies around these loops also coincide.
Remarks. The ﬁrst condition tells that for each black vertex b on Γ G, the product of
the face weights for the faces adjacent to b is equal to 1.
Secondly, the second condition implies the ﬁrst: to see this, alter a lo op α by adding
to it a loop going around a face of the graph G, and similarly for G′.
Finally, given the ﬁrst condition, the second condition imposes only tw o more equations
on the connection: one for each generator of H1(T, Z), since the ﬁrst condition already
implies that the monodromies around homologous paths, both in G or both in G′, are
equal.
Since the product of the monodromies over all faces of G, as well as over all faces of
G′, is 1, we get EG equations for the subvariety RG⊂L Γ G:
(VG +FG− 2) + 2 = EG.
These conditions characterize the subvariety RG inLΓ :
Lemma 5.7. A line bundle with connection on ΓG arises from a resistor network on G
if and only if it satisﬁes the conditions 1 and 2 above.
52
Proof. We have seen already that the line bundle with connection on Γ G arising from a
resistor network satisﬁes the conditions 1 and 2.
Let us prove the converse. Notice that the condition 1 says that w e have a ﬂat line
bundle on the torus T assigned to the graph G, and another ﬂat line bundle on the torus
assigned to the graph G′. The condition 2 then says that these two ﬂat line bundles are
isomorphic. So, untwisting by a ﬂat line bundle on the torus, we can as sume that our line
bundle has trivial monodromy around any loop on G and around any loop on G′.
Let us trivialize the line bundle on Γ G on the dual graph G′. Take an edge E0 ofG and
assign it conductance 1. Recall that the medial graph ofG is the graph with a vertex for
every edge of G and an edge whenever two edges of G share a vertex of G. The parallel
transports on Γ G determine a curl-free ﬂow on the medial graph of G; the value of the
conductance of an edge E is then the integral of this ﬂow along a path in the medial
graph from E0 to E. So we have reconstructed conductances up to a non-zero comm on
factor.
