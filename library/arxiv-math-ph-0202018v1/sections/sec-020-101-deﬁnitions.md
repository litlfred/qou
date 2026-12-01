---
doc_id: arxiv-math-ph-0202018v1
doc_title: "arXiv:math-ph/0202018v1 13 Feb 2002"
section_id: sec-020-101-deﬁnitions
section_title: "Deﬁnitions"
section_number: 10.1
pages: 22-23
source_pdf: arxiv-math-ph-0202018v1.pdf
source_sha256: 4546c8d54c10b8aa
toc_source: inferred
---
The dimer model on planar graphs was initiated by Fisher, Kas teleyn and Temperley
[6, 13], who “solved” the model on Z2 by ﬁnding a closed-form expression for the
partition function.
A dimer covering, or perfect matching, of a graph G is a set of edges M of G which
covers every vertex exactly once, that is every vertex is an e ndpoint of exactly one
element of M . Let ν : E → [0, ∞) be a weight function on the edges of G. To an
edge e we associate an energy − log ν(e); this deﬁnes a natural probability measure µ,
the Boltzman measure, on the set of all dimer coverings M, where the probability of
a conﬁguration is proportional to the product of its dimer we ights (the exponent of
minus the sum of the energies), µ(C) =∏
e∈C ν(e). The dimer model is the study of
this measure.
The dimer partition function is by deﬁnition
Z(G, ν) =
∑
M ∈M
ν(M ).
The partition function per site is by deﬁnition Z = Z(G, ν)1/ |G| , where |G| is the
number of vertices of G.
For inﬁnite graphs one can deﬁne the partition function per s ite by taking limits of
the partition functions per site on ﬁnite pieces: if {Gn} is an exhaustion of G by ﬁnite
subgraphs, one can deﬁne
Z = lim
n→∞
Z(Gn, ν)1/ |Gn|,
when this limit exists. Usually this limit will depend on the sequence {Gn}: see e.g.
[3].
One can also deﬁne a probability measure µ on M(G) which is a weak limit µ =
limn→∞ µn where µn is the Boltzmann measure on M(Gn), assuming this limit exists.
This limit is even more dependent on the sequence than the par tition function per site.
One general situation where these limits are known to exist i s when GD is of the
form GT ∪ G ∗
T as described in section 6. For a periodic GT the Green’s functions are
known to converge to the corresponding Green’s function on t he plane as deﬁned in
section 7, see [2]. From corollary 15 we can compute the ¯∂−1 operator from the Green’s
function. In fact in this situation one can exhibit a measure -preserving isomorphism
from the dimer model on GD to the corresponding spanning tree model on GT [12, 8].
In particular the partitions functions are equal.
The utility of the ¯∂ operator in the dimer model is the subject of the next section .
