---
doc_id: arxiv-1203.1256v1
doc_title: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗"
section_id: sec-036-52-minimal-networks
section_title: "Minimal networks"
section_number: 5.2
pages: 42-44
source_pdf: arxiv-1203.1256v1.pdf
source_sha256: 12517b72c995e96b
toc_source: outline
doc_brief: "The Laplacian on planar graphs and graphs on surfaces R. Kenyon ∗ — 54 sections: Front matter; Introduction; Background"
---
Here we show that any network on a surface can be “minimized”, tha t is,
made into a minimal network.
While reconstruction is not possible in general even for minimal netwo rks
(see Theorem 7.3 below), the case of the torus teaches us that th e map from
conductances to the reponse matrix has potentially interesting pr eimage.
A network G on a surface Σ is minimal if, when lift to the universal
cover of Σ, the network is minimal, that is, the lifts of the medial stra nds do
not self-intersect and no two lifts intersect more than once.
As an example, see Figure 20 below.
Theorem 5.1. Every network is topologically equivalent to a minimal net-
work.
Proof. Any surface with a boundary (or closed surface of genus ≥ 2) has a
hyperbolic metric (that is, a Riemannian metric of constant curvatu re −1)
since its universal cover is the Poincar´ e disk.
Using this metric we can isotope the strands, ﬁxing the endpoints, u s-
ing a curve-shortening ﬂow until all strands become hyperbolic geo desics.
42
Through this isotopy each singularity encountered either reduces the num-
ber of crossings or is a triple crossing, which corresponds to a Y-De lta move
of the network. In the end strands which touch the boundary will h ave the
property that, when lifted to ˜Σ, they meet other strands at most once. More
generally, strands in diﬀerent homotopy classes meet each other a t most once
in the universal cover.
If two or more intersecting strands with no endpoints (that is, whic h are
closed loops on the surface) have the same homotopy class then we must
be more careful since their geodesic representatives will be identic al. The
situation in the universal cover will resemble that of Figure 13, left, that
is, we have a packet of strands which lie near the same geodesic, and other
strands cross this packet transversely and exactly once each.
It remains to prove that in this situation we can replace the self-inte rsecting
packet with a “combed” version of itself, where all strands are par allel and
non-intersecting (they will still intersect the transversal stran ds). For this it
suﬃces to consider the situation on an annulus in which the packet st rands
wind around the annulus forming closed loops, and a certain number o f other
strands cross this packet transversely. On the universal cover of the annulus,
which is a bi-inﬁnite strip, the situation is as on the left in Figure 13.
We consider, then, a periodic graph on a strip R×[0, 1] with conductances
invariant under x ↦→x + 1. Suppose we now take n large and truncate the
strip, by removing everything far to the left of the origin, say left o f −n,
leaving free boundary conditions there, and removing everything t o the right
of +n, and similarly leaving free boundary conditions there. What remains
is a planar graph on a rectangle [ −n,n ] × [0, 1], and for this planar graph
we can “comb out” the packet, as in Figure 13, from the left to the r ight, so
that the strands of the packet become parallel paths, noninters ecting except
just left of the right endpoint, where they may cross.
We claim that on the resulting combed ﬁnite planar graph, the conduc -
tances are nearly periodic, that is, a periodic function plus an error tending
to zero as the distance to ±n increases. To see this we use the interpretation
of the response matrix entries as ratios of weighted sums of spann ing forests.
In [24] it is proved that for ﬁxed i,j the truncation only changes Li,j by
amounts tending to zero as n → ∞ . It is also shown that Li,j → 0 as the
distance from i to j increases.
Take node i on the top and j on the bottom boundary of the strip. The
numerator of the entry Li,j is the weighted sum of spanning trees wired at
the boundary and with a component connecting i and j (see Theorem 4.3).
43
We claim that for a typical tree the path from i to j does not get near ±n
with high probability, that is, this path does not get far from i or j. If the
path extended far beyond j, then (letting j +k denote the translate of j by
k) for large k Li,j+k would be of the same order as Li,j, since a local change
of the long path from i to j would result in a path from i to j +k. This
contradicts the fact that Li,j+k tends to zero for large k.
Thus Li,j is a function depending less and less (as n → ∞ ) on the con-
ductances far from i and j. This proves convergence of the conductances
as n → ∞ , and the translation invariance of Li,j implies the translation
invariance of the limiting conductances.
Figure 13: Combing a river with three strands.
