---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-027-452-partial-order-on-networks
section_title: "Partial order on networks"
section_number: 4.5.2
pages: 30-32
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
By allowing some conductances to go to zero and others to tend to ∞ a
network degenerates (topologically, we remove edges of conduct ance zero
and contract edges of conductance ∞).
There is a partial order on networks under this degeneration. We d eﬁne
G ≤ G ′ if a network equivalent to G can be obtained from a network equivalent
to G′ by contraction and deletion of edges.
One can show that every minimal network is a minor (in the sense of
contraction and/or deletion of edges) of a well-connected networ k. So the
well-connected network is the unique maximal element in this partial o rder.
If we allow disconnected networks, the networks which are minimal a re those
whose stub involution is a non-crossing matching; see Figure 10.
Lemma 4.11. If G, G′ are minimal circular planar networks and G ≤ G ′
then there is a sequence G1 ≤ G 2 ≤ · · · ≤ Gk = G′ of minimal networks where
G1 is equivalent to G and Gi is obtained from a network equivalent to Gi+1 by
deletion or contraction of a single edge.
Proof. First suppose that G is obtained from G′ by deleting a single edge e
(the case of contraction is equivalent by duality). Here is how one min imizes
the resulting network: let a,b,c,d in cclw order be the stubs of the strands
ac and bd crossing at edge e. Let U1,U 2,U 3,U 4 be the four arcs of the circle
separated by a,b,c,d , so that U1 is the arc from a to b, etc. Using Y-Delta
moves we can ﬁrst comb strands so that strands connecting stub s from U1
to U3 cross “left” of e, that is, do not enter the region delimited by the
pathbec, and strands connecting stubs from U2 andU4 cross “below” e, that
is, do not enter the region delimited by the path ced. See the Figure 9.
Now we resolve the crossing at e, creating a strand connecting a and b and
another connecting c and d. The strand ab forms a bigon with any strand
from U2 to U4. To minimize the resulting network we resolve all crossings
of these strands with the semi-strand from b to e as indicated in Figure 9.
30
The resulting network is now minimized (and any minimization results in a
network equivalent to this one). If we perform this sequence of re solutions
a b
cd
e
a b
cd
e
Figure 9: When a conductance e goes to zero, comb strands left and down
(left ﬁgure); then resolve strand crossings between b and e (right ﬁgure).
in order of the crossings along the semistrand be from the boundary towards
the center, (resolving the crossing at e last) the intermediate networks are
all minimal. This completes the proof in the case when G is obtained from
G′ by resolution of a single crossing.
In the general case, we contract and delete multiple edges of G′, then
minimize to get G. Take a path in the space of conductances which sends the
desired conductances to zero or inﬁnity, one after another, in an y order. Let
L(t) be the corresponding path in the space of response matrices. Wh en we
minimize the resolution of a single crossing as above, the resulting L matrix
does not change (in the sense that no additional minors become zer o), since
minimization leavesL invariant. Thus the sequence of resolutions is replaced
with a sequence of “minimal” resolutions, that is, resolutions which pr eserve
minimality.
This partial order on networks induces a partial order on ﬁxed-po int free
involutions of {1,..., 2n}. This partial order is graded by the number of
crossings in the involution, that is, the number of pairs i < j < k < ℓwith
i paired with k and j paired with ℓ. Moving one level down in the partial
order corresponds to resolving exactly one crossing which is adjac ent to the
boundary (in the sense that there is a path in the disk from the cros sing to
the boundary circle which does not meet any strand). Algebraically, moving
31
up one level corresponds to the operation of conjugating the invo lution by a
transposition in such a way as to increase the number of crossings b y 1.
See Figure 10 for the Hasse diagram of the partial order in the case n = 3.
Figure 10: The partial order on circular planar networks with three nodes.
Only the medial graphs are shown.
This partial order describes the cell structure of the space of ne tworks.
