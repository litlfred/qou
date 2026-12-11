---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-097-66-ordinals
section_title: "Ordinals"
section_number: 6.6
pages: 153-155
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
of wi’s where all terms in these expressions are non-decreasing. This proves that
6.28
the set of values of v is well-ordered.
Furthermore, our subsequence has a limit
w = vα1 +· · ·+vαk, which is expressed as a sum of limits of non-decreasing sequences
of volumes. Each vαj is the volume of a hyperbolic manifold Mj with at least as many
cusps as the limiting number of cusps of the corresponding hyperbolic piece of Mi.
Therefore, the ¯
Mj’s may be glued together to obtain a manifold M with v(M) = w.
This shows the set of values of v is closed. The fact that the order type is ωω can
be deduced easily by showing that every value of v is not in the k-th derived set, for
some integer k; in fact, k ≤v/C, where C is the constant just discussed.
□
6.7. Commensurability
Definition 6.7.1. If Γ1 and Γ2 are two discrete subgroups of isometries of Hn,
then Γ1 is commensurable with Γ2 if Γ1 is conjugate (in the group of isometries of
Hn) to a group Γ′
1 such that Γ′ ∩Γ2 has ﬁnite index in Γ′
1 and in Γ2.
Definition 6.7.2. Two manifolds M1 and M2 are commensurable if they have
ﬁnited sheeted covers ˜
M1 and ˜
M2 which are homeomorphic.
Commensurability in either sense is an equivalence relation, as the reader may
easily verify.
6.29
Labelled 6.7.3.ex
Example 6.7.3. If W is the Whitehead link and B is the Borromean rings, then
S3 −W has a four-sheeted cover homeomorphic with a two sheeted cover of S3 −B:
140
Thurston — The Geometry and Topology of 3-Manifolds
6.7. COMMENSURABILITY
The homeomorphism involves cutting along a disk, twisting 360◦and gluing back.
Thus S3 −W and S3 −B are commensurable. One can see that π1(S3 −W) and
π1(S3 −B) are commensruable as discrete subgroups of PSL(2, C) by considering the
tiling of H3 by regular ideal octahedra. Both groups preserve this tiling, so they are
contained in the full group of symmetries of the octahedral tiling, with ﬁnite index.
Therefore, they intersect each other with ﬁnite index.
π1(S3 −B) ⊂Symmetries (octahedral tiling) ⊃π1(S3 −W)
π1(S3 −B) ⊃π1(S3 −B) ∩π1(S3 −W) ⊂π1(S3 −W)
6.30
Warning. Two groups Γ1 and Γ2 can be commensurable, and yet not be conju-
gate to subgroups of ﬁnite index in a single group.
Proposition 6.7.3. If M1 is a complete hyperbolic manifold with ﬁnite volume
and M2 is commensurable with M1, then M2 is homotopy equivalent to a complete
hyperbolic manifold.
Proof. This is a corollary of Mostow’s theorem. Under the hypotheses, M2 has
a ﬁnite cover M3 which is hyperbolic. M3 has a ﬁnite cover M4 which is a regular
Thurston — The Geometry and Topology of 3-Manifolds
141
6. GROMOV’S INVARIANT AND THE VOLUME OF A HYPERBOLIC MANIFOLD
cover of M2, so that π1(M4) is a normal subgroup of π1(M2). Consider the action
of π1(M2) on π1(M4) by conjugation. π1(M4) has a trivial center, so in other words
the action of π1(M4) on itself is eﬀective. Then for every α ∈π1(M2), since some
power of αk is in π1(M4), α must conjugate π1(M4) non-trivially. Thus π1(M2) is
isomorphic to a group of automorphisms of π1(M4), so by Mostow’s theorem it is a
discrete group of isometries of Hn.
□
In the three-dimensional case, it seems likely that M1 would actually be hyper-
bolic. Waldhausen proved that two Haken manifolds which are homotopy equivalent
are homeomorphic, so this would follow whenever M1 is Haken. There are some sorts
of properties of three-manifolds which do not change under passage to a ﬁnite-sheeted
cover. For this reason (and for its own sake) it would be interesting to have a better
