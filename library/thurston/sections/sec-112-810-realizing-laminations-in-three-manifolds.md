---
doc_id: thurston
doc_title: "The Geometry and Topology of Three-Manifolds"
section_id: sec-112-810-realizing-laminations-in-three-manifolds
section_title: "Realizing laminations in three-manifolds"
section_number: 8.10
pages: 223-231
source_pdf: Thurston.pdf
source_sha256: 33a111aea30336d9
toc_source: inferred
doc_brief: "The Geometry and Topology of Three-Manifolds — 128 sections: Front matter; Thurston — The Geometry and Topolo; Thurston — The Geometry and Topolo"
---
For a quasi-Fuchsian group Γ, it was relatively easy to “realize” a geodesic lam-
ination of the corresponding surface in MΓ, by using the circle at inﬁnity. However,
not every complete hyperbolic three-manifold whose fundamental group is isomorphic
to a surface group is quasi-Fuchsian, so we must make a more systematic study of
realizability of geodesic laminations.
Definition 8.10.1. Let f : S →N be a map of a hyperbolic surface to a
hyperbolic three-manifold which sends cusps to cusps. A geodesic lamination γ on
S is realizable in the homotopy class of f if f is homotopic (by a cusp-preserving
homotopy) to a map sending each leaf of γ to a geodesic.
Proposition 8.10.2. If γ is realizable in the homotopy class of f, the realization
is (essentially) unique: that is, the image of each leaf of γ is uniquely determined.
Proof. Consider a lift ˜h of a homotopy connecting two maps of S into N. If S
is closed, ˜h moves every point a bounded distance, so it can’t move a geodesic to a
diﬀerent geodesic. If S has cusps, the homotopy can be modiﬁed near the cusps of S
so ˜h again is bounded.
□
8.58
In Section 8.5, we touched on the notion of geometric convergence of geodesic
laminations. The geometric topology on geodesic laminations is the topology of geo-
metric convergence, that is, a neighborhood of γ consists of laminations γ′ which
208
Thurston — The Geometry and Topology of 3-Manifolds
8.10. REALIZING LAMINATIONS IN THREE-MANIFOLDS
have leaves near every point of γ, and nearly parallel to the leaves of γ. If γ1 and
γ2 are disjoint simple closed curves, then γ1 ∪γ2 is in every neighborhood of γ1 as
well as in every neighborhood of γ2. The space of geodesic laminations on S with the
geometric topology we shall denote GL. The geodesic laminations compatible with
train track approximations of γ give a neighborhood basis for γ.
The measure topology on geodesic laminations with transverse measures (of full
support) is the topology induced from the weak topology on measures in the M¨obius
band J outside S∞in the Klein model. That is, a neighborhood of (γ, µ) consists
of (γ′, µ′) such that for a ﬁnite set f1, . . . , fk of continuous functions with compact
support in J,

Z
fi dµ −
Z
fi dµ′

 < ǫ.
This can also be interpreted in terms of integrating ﬁnitely many continuous functions
on ﬁnitely many transverse arcs. Let ML(S) be the space of (γ, µ) on S with the
measure topology. Let PL(S) be ML(S) modulo the relation (γ, µ) ∼(γ, aµ) where
a > 0 is a real number.
Proposition 8.10.3. The natural map ML →GL is continuous.
8.59
Proposition 8.10.4. The map w : U(S, N) →GL(S) which assigns to each
uncrumpled surface its wrinkling locus is continuous.
Proof of 8.10.3. For any point x in the support of a measure µ and any neigh-
borhood UU of x, the support of a measure close enough to µ must intersect U.
□
Proof of 8.10.4. An interval which is bent cannot suddenly become straight.
Away from any cusps, there is a positive inﬁmum to the “amount” of bending of an
interval of length ǫ which intersects the wrinkling locus w(S) in its middle third, and
makes an angle of at least ǫ with w(S). (The “amount” of bending can be measure,
say, by the diﬀerent between the length of α and the distance between the image
endpoints.) All such arcs must still cross w(S′) for any nearby uncrumpled surface
S′.
□
When S has cusps, we are also interested in measures supported on compact
geodesic laminations. We denote this space by ML0(S). If (τ, µ) is a train track
description for (γ, µ), where µ(b)̸ = 0 for any branch of τ, then neighborhoods for
(γ, µ) are described by

(τ ′, µ′)
	
, where τ ⊂τ ′ and

µ(b) −µ′(b)

 < ǫ. (If b is a
branch of τ ′ not in τ, then µ(b) = 0 by deﬁnition.)
In fact, one can always choose a hyperbolic structure on S so that τ is a good
approximation to γ. If S is closed, it is always possible to squeeze branches of τ
Thurston — The Geometry and Topology of 3-Manifolds
209
8. KLEINIAN GROUPS
together along non-trivial arcs in the complementary regions to obtain a new train
track which cannot be enlarged.
8.60
This implies that a neighborhood of (γ, µ) is parametrized by a ﬁnite number of
real parameters. Thus, ML(S) is a manifold. Similarly, when S has cusps, ML(S)
is a manifold with boundary ML0(S).
Proposition 8.10.5. GL(S) is compact, and PL(S) is a compact manifold with
boundary PL0(S) if S is not compact.
Proof. There is a ﬁnite set of train tracks τ1, . . . , τk carrying every possible
geodesic lamination. (There is an upper bound to the length of a compact branch
of τǫ, when S and ǫ are ﬁxed.) The set of projective classes of measures on any
particular τ is obviously compact, so this implies PL(S) is compact. That PL(S) is
a manifold follows from the preceding remarks. Later we shall see that in fact it is
the simplest of possible manifolds.
In 8.5, we indicated one proof of the compactness of GL(S). Another proof goes
8.61
as follows. First, note that
Proposition 8.10.6. Every geodesic lamination γ admits some transverse mea-
sure µ (possibly with smaller support).
Proof. Choose a ﬁnite set of transversals α1, . . . , αk which meet every leaf of
γ. Suppose there is a sequence {li} of intervals on leaves of γ such that the total
number N1 of intersection of li with the αj’s goes to inﬁnity. Let µi be the measure
on S αj which is 1/Ni times the counting measure on li ∩αj. The sequence {µi} has
a subsequence converging (in the weak topology) to a measure µ. It is easy to see
that µ is invariant under local projections along leaves of γ, so that it determines a
transverse measure.
210
Thurston — The Geometry and Topology of 3-Manifolds
8.10. REALIZING LAMINATIONS IN THREE-MANIFOLDS
If there is no such sequence {li} then every leaf is proper, so the counting measure
for any leaf will do.
□
We continue with the proof of 8.10.5. Because of the preceding result, the image
I of PL(S) in GL(S) intersects the closure of every point of GL(S). Any collection
of open sets which covers GL(S) has a ﬁnite subcollection which covers the compact
set I; therefore, it covers all of GL(S).
□
Armed with topology, we return to the question of realizing geodesic laminations.
Let Rf ⊂GL(S) consist of the laminations realizable in the homotopy class of f.
First, if γ consists of ﬁnitely many simple closed geodesics, then γ is realizable
8.62
provided π1(f) maps each of these simple closed curves to non-trivial, non-parabolic
elements.
If we add ﬁnitely many geodesics whose ends spiral around these closed geodesics
or converge toward cusps the resulting lamination is also realizable except in the
degenerate case that f restricted to an appropriate non-trivial pair of pants on S
factors through a map to S1.
To see this, consider for instance the case of a geodesic g on S whose ends spiral
around closed geodesics g1 and g2. Lifting f to H3, we see that the two ends of ˜f(˜g)
are asymptotic to geodesics ˜f(˜g1) and ˜f(˜g2). Then f is homotopic to a map taking
g to a geodesic unless ˜f(˜g1) and ˜f(˜g2) converge to the same point on S∞, which can
only happen if ˜f(˜g1) = ˜f(˜g2) (by 5.3.2). In this case, f is homotopic to a map taking
a neighborhood of g ∪g1 ∪g2 to f(g1) = f(g2).
8.63
Thurston — The Geometry and Topology of 3-Manifolds
211
8. KLEINIAN GROUPS
The situation is similar when the ends of g tend toward cusps.
These realizations of laminations with ﬁnitely many leaves take on signiﬁcance in
view of the next result:
Proposition 8.10.7.
(a) Measures supported on ﬁnitely many compact or
proper geodesics are dense in ML.
(b) Geodesic laminations with ﬁnitely many leaves are dense in GL.
(c) Each end of a non-compact leaf of a geodesic lamination with only ﬁnitely
many leaves spirals around some closed geodesic, or tends toward a cusp.
Proof. If τ is any train track and µ is any measure which is positive on each
branch, µ can be approximated by measures µ′ which are rational on each branch,
since µ is subject only to linear equations with integer coeﬃcients. µ′ gives rise to
geodesic laminations with only ﬁnitely many leaves, all compact or proper. This
8.64
proves (a).
If γ is an arbitrary geodesic lamination, let τ be a close train track approximation
of γ and proceed as follows. Let τ ′ ⊂τ consist of all branches b of τ such that there
exists either a cyclic (repeating) train route or a proper train route through b.
212
Thurston — The Geometry and Topology of 3-Manifolds
8.10. REALIZING LAMINATIONS IN THREE-MANIFOLDS
(The reader experienced with toy trains is aware of the subtlety of this question.)
There is a measure supported on τ ′, obtained by choosing a ﬁnite set of cyclic and
proper paths covering τ ′ and assigning to a branch b the total number of times these
paths traverse. Thus there is a lamination λ′ consisting of ﬁnitely many compact or
proper leaves supported in a narrow corridor about τ ′. Now let b be any branch of
τ −τ ′. A train starting on b can continue indeﬁnitely, so it must eventually come
to τ ′, in each direction. Add a leaf to λ′ representing a shortest path from b to τ ′
in each direction; if the two ends meet, make them run along side by side (to avoid
8.65
crossings). When the ends approach τ, make them “merge”—either spiral around a
closed leaf, or follow along close to a proper leaf. Continue inductively in this way,
adding leaves one by one until you obtain a lamination λ dominated by τ and ﬁlling
out all the branches. This proves (b).
Thurston — The Geometry and Topology of 3-Manifolds
213
8. KLEINIAN GROUPS
If γ is any geodesic lamination with ﬁnitely many (or even countably many)
leaves, then the only possible minimal sets are closed leaves; thus each end e of a
non-compact must either be a proper end or come arbitrarily near some compact leaf
l. By tracing the leaves near l once around l, it is easy to see that this means e spirals
around l.
□
8.66
Thus, if f is non-degenerate, Rf is dense. Furthermore,
Theorem 8.10.8. If π1f is injective, and f satisﬁes (np) (that is, if π1f preserves
non-parabolicity), then Rf is an open dense subset of GL(S).
Proof. If γ is any complete geodesic lamination which is realizable, then a train
track approximation τ can be constructed for the image of γ in N 3, in such a way that
all branch lines have curvature close to 0. Then all laminations carried by τ are also
realizable; they form a neighborhood of γ. Next we will show that any enlargement
γ′ ⊃γ of a realizable geodesic lamination γ is also realizable. First note that if γ′ is
obtained by adding a single leaf l to γ, then γ′ is also realizable. This is proved in
the same way as in the case of a lamination with ﬁnitely many leaves: note that each
end of l is asymptotic to a leaf of γ. (You can see this by considering S −γ.) If f is
8.67
homotoped so that f(γ) consists of geodesics, then both ends of ˜f(l) are asymptotic
to geodesics in ˜f(γ). If the two endpoints were not distinct on S∞, this would imply
the existence of some non-trivial identiﬁcation of γ by f so that π1f could not be
injective.
214
Thurston — The Geometry and Topology of 3-Manifolds
8.10. REALIZING LAMINATIONS IN THREE-MANIFOLDS
By adding ﬁnitely many leaves to any geodesic lamination γ′ we can complete it.
This implies that γ′ is contained in the wrinkling locus of some uncrumpled surface.
By 8.8.5 and 8.10.1, the set of uncrumpled surfaces whose wrinkling locus contains
γ is compact. Since the wrinkling locus depends continuously on an uncrumpled
surface, the set of γ′ ∈Rf which contains γ is compact. But any γ′ ⊃γ can be
approximated by laminations such that γ′ −γ consists of a ﬁnite number of leaves.
This actually follows from 8.10.7, applied to d(S −γ). Therefore, every enlargement
γ′ ⊃γ is in Rf.
8.68
Since the set of uncrumpled surfaces whose wrinkling locus contains γ is compact,
there is a ﬁnite set of train tracks τ1, . . . , τk such that for any such surface, w(S) is
closely approximated by one of τ1, . . . , τk. The set of all laminations carried by at
least one of the τi is a neighborhood of γ contained in Rf.
□
Corollary 8.10.9. Let Γ be a geometrically ﬁnite group, and let f : S →NΓ be
a map as in 8.10.8. Then either Rf = GL(S) ( that is, all geodesic laminations are
realizable in the homotopy class of f), or Γ has a subgroup Γ′ of ﬁnite index such that
NΓ′ is a three-manifold with ﬁnite volume which ﬁbers over the circle.
Conjecture 8.10.10. If f : S →N is any map from a hyperbolic surface to a
complete hyperbolic three-manifold taking cusps to cusps, then the image π1(f)(π1(S))
is quasi-Fuchsian if and only if Rf = GL(S).
Proof of 8.10.9. Under the hypotheses, the set of uncrumpled surfaces homo-
topic to f(S) is compact. If each such surface has an essentially unique homotopy to
f(S), so that the wrinkling locus on S is well-deﬁned, then the set of wrinkling loci
of uncrumpled surfaces homotopic to f is compact, so by 8.10.8 it is all of GL(S).
Otherwise, there is some non-trivial ht : S →M such that h1 = h0 ◦φ, where
φ : S →S is a homotopically non-trivial diﬀeomorphism. It may happen that φ has
Thurston — The Geometry and Topology of 3-Manifolds
215
8. KLEINIAN GROUPS
ﬁnite order up to isotopy, as when S is a ﬁnite regular covering of another surface in
M. The set of all isotopy classes of diﬀeomorphisms φ which arise in this way form
a group. If the group is ﬁnite, then as in the previous case, RF = GL(S). Otherwise,
there is a torsion-free subgroup of ﬁnite index (see
), so there is an element φ of
inﬁnite order. The maps f and φ ◦f are conjugate in Γ, by some element β ∈Γ.
The group generated by β and f(π1S) is the fundamental group of a three-manifold
which ﬁbers over S1.
□
8.69
We shall see some justiﬁcation for the conjecture in the remaining sections of
chapter 8 and in chapter 9: we will prove it under certain circumstances.
