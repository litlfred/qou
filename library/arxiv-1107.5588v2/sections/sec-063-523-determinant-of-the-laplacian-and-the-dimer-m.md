---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-063-523-determinant-of-the-laplacian-and-the-dimer-m
section_title: "Determinant of the Laplacian and the dimer model partition function"
section_number: 5.2.3
pages: 50-51
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
Using the conductances on G to deﬁne the connection on Γ G, we have the following
relation between the dimer partition function and det ∆.
Lemma 5.5. The partition function for the dimer model on ΓG is equal to det∆ G (up to
a monomial factor in z1,z 2).
Proof. Let G′ be the dual graph to G with conductance 1/c on an edge dual to an edge
of conductance c. Recall Lemma 48 relating the Laplacian determinants on G and G′.
These two operators ∆ G, ∆ G′ acting on the black vertices of Γ G are related to the
Kasteleyn matrix K as follows:
( ∆ G 0
0 ∆ G′
)
=−K ∗
2K1, (51)
50
where K1,K 2 are two copies of the black-to-white Kasteleyn matrix with appropr iate
gauge, deﬁned as follows.
Embed G in a Euclidean torus with straight edges; this allows us to associate to each
directed edge b1b2 a unit-modulus complex number ζ(b1,b 2) representing its direction.
Letting w be the vertex of Γ G in the center of this edge we then deﬁne K1(b1,w ) =
c(b1,b 2)ζ(b1,b 2) where c is the conductance of edge b1b2. If b3 is a black vertex of G′ in
a face of G adjacent to edge b1b2 then K1(b3,w ) is 1 times the unit modulus complex
number in the direction from b3 to w and perpendicular to ζ(b1,b 2). One can now check
that the monodromy around a face of Γ G is negative real (for positive conductances) and
thus K1 is a Kasteleyn matrix for Γ G. One deﬁnes K2 similarly but for the dual graph
G′. Now (51) follows by inspection of the various cases: −K ∗
2K1(b,b ) is the sum of the
conductances of edges emanating from b;−K ∗
2K1(b,b ′) = 0 if b∈ G and b′∈ G′ or vice
versa;−K ∗
2K1(b1,b 2) = −c if b1,b 2 are adjacent vertices of G and the edge connecting
them has conductance c; similarly for vertices adjacent in G′.
Finally, detK2, detK1 are both the dimer partition function (up to constants which
depend on our choice of gauge). Thus from (48) and (51) we have d et ∆ = det K1 up to
multiplicative factor which is a monomial in z1,z 2.
It follows from (47) that the Newton polygon of the dimer model on Γ G is centrally
symmetric with respect to the origin.
