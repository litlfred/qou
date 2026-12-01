---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-041-34-the-matching-polytope
section_title: "The matching polytope"
section_number: 3.4
pages: 33-34
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
Let Ω be the matching polytope of Γ. By deﬁnition this is the subset
Ω⊂ [0, 1]{edges of Γ }
consisting of functions ω on edges of Γ with values in [0 , 1] such that the sum of the values
at every vertex is 1. The subset Ω is a convex polyhedron.
Lemma 3.10 ([LP]). The vertices of Ω are the perfect matchings of Γ .
Proof. To make the paper self-contained, we give a proof. Let ω be a vertex of Ω. Let us
show that for every vertex v of Γ there is just one edge E incident to v with ω(E)⁄= 0.
Indeed, otherwise there is a vertex of v1 incident to edges E1,E 2 with the weights in (0, 1).
Letv2 be another vertex of E2. It is incident to another edge E3 with the weight in (0 , 1)
– otherwise the sum of the weights at v2 will be less then 1. Let v3 be another edge of E3,
and so on. We get a closed path on Γ whose edges have the weights in ( 0, 1). Let us add
ε to the weight of each of these edges, where |ε| is very small, and the signs alternate.
The sign condition does not lead to a problem since Γ is a bipartite graph . Then we still
get an element ωε∈ Ω. So ω is inside of a segment in Ω. Thus it is not a vertex of Ω.
It follows that the values of ω at the edges are either 1 or 0. The edges where the
value is 1 give a matching.
Elements of Ω are called fractional matchings .
Lemma 3.11. Let Γ be a minimal bipartite graph on a torus. Then Γ has a perfect
matching.
Proof. It suﬃces to show that Ω is nonempty. Indeed, by Lemma 3.10 any ve rtex of the
polyhedron Ω provides a perfect matching. Any minimal bipartite gra ph Γ is obtained
from some polygon N. The function ϕα from Theorem 3.3 is then a fractional matching
by (21).
Let ω0 ∈ Ω be a ﬁxed fractional matching. Then for any ω ∈ Ω the diﬀerence
[ω]− [ω0] is a 1-cycle on Γ. Taking its homology class we get a map Ω → H1(Γ, R). Its
image is a convex polyhedron [Ω] ⊂ H1(Γ, R). Its projection under the canonical map
π :H1(Γ, R)→H1(T, R) is a convex polygon
π[Ω]⊂H1(T, R)∼= R2,
which depends on ω0 only through a translation.
33
Recall the space X of order-preserving maps from {e1,...,e n} to R/Z. The image of
X under the map α→ ϕ(α) is a subpolyhedron Ω 0⊂ Ω. It is in fact a simplex: the
simplex of order-preserving maps from the strands to R/Z, modulo rotation.
Let αi∈ X be the map which sends all Ei to 0 and assigns 1 to the arc between Ei
and Ei+1 and 0 to all other arcs. The matching ϕ(αi) maps to a vertex of Ω 0, and every
vertex of Ω 0 is of this type.
