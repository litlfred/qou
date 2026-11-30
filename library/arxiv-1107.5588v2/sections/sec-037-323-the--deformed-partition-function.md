---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-037-323-the--deformed-partition-function
section_title: "The -deformed partition function"
section_number: 3.2.3
pages: 27-29
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
For every edge of an oriented ribbon graph there are exactly two z ig-zag paths containing
the edge (one in which the edge is traversed in either orientation). L etE be an edge of Γ.
Denote by zr (respectivelyzl) the zig-zag path containing E in which the white vertex of
E precedes the black (respectively follows the black). Let us conside r a map
α :{zig-zag paths on Γ }−→ R/Z. (19)
It provides a function
ϕα =ϕ :{Edges of Γ}−→ R, ϕ (E) := αr−αl. (20)
where αr (respectively αl) is the evaluation of the map α on the zig-zag path zr (re-
spectively zl) crossing the edge E, see Figure 15, and αr−αl denotes the length of the
counterclockwise arc on S1 = R/Z from αl to αr.
The strands, and thus the oriented zig-zag paths, are in bijection with the set{e1,...,e n}
of primitive edges of the boundary ∂N of N, and so inherit a circular order from ∂N .
27
zrzl
Figure 15: The weight is ϕ(E) = αr−αl.
Theorem 3.3. LetX be the set of circular-order-preserving maps
{e1,...,e n}→ R/Z.
For any map α∈X, the function ϕα satisﬁes
dϕα =
∑
v
sgn(v)[v]. (21)
The result is more generally true for arbitrary triple crossing diagra ms in a disk.
Proof. We need to show that dϕα = 1, respectively −1, at a black, respectively white,
vertex. For this it suﬃces to show that at each vertex, the set of adjacent strands (the
strands intersecting edges emanating from the vertex) has the s ame circular order as the
circular order of the edges containing the vertex. This follows from Lemma 3.4 below.
Lemma 3.4. Given a triple-crossing diagram in a disk, at any triple-cro ssing the three
intersecting strands occur in the same circular order as the ir ingoing endpoints on the
boundary of the disk.
Proof. The proof is by induction on the number of strands. Order the stra nds according to
the counterclockwise circular order of their ingoing endpoints. We r ecall the construction
of a triple crossing diagram of [Thur04]: take a strand with the prope rty that on one
side, no other strand has both its endpoints. One can draw this str and following the
boundary as illustrated in Figure 16, crossing the intermediate stra nds in pairs. Each of
these crossings is positive. The remaining region again has the prope rty that the strands
alternate orientation along the boundary and so can be completed t o a triple crossing
diagram with one fewer strands by induction. Moreover the ingoing s trands of the new
region retain their original circular order.
By taking limits in which all points α(ei) collide (but preserve their circular order)
there are circular-order-preserving maps α for which ϕα takes integer values ϕα∈{ 0, 1}.
Given a map α provided by Theorem 3.3, there is a 1-chain
Φα =
∑
E
ϕα(E)[E] with dΦα =
∑
v
sgn(v)[v].
It is an integral 1-chain if φα is integer-valued. Thus [ M]− Φα is an integral cycle. It
provides a monomial function on LΓ
ωα(M) :LΓ−→ C∗, (22)
28
Figure 16:
given by the monodromy around the cycle [ M]− Φα. It is the complex character of the
groupLΓ corresponding to the homology class [ M]− Φα via the isomorphism (1).
Deﬁnition 3.5. Let Γ be a bipartite surface graph. Let α be a map satisfying (21). The
α-deformed partition function Pα of the dimer model on Γ is a function on the space LΓ
given as the sum of monomials ωα(M) over all dimer covers M of Γ , with the same signs
as in (18):
Pα :=
∑
M
sgn(M)ωα(M). (23)
