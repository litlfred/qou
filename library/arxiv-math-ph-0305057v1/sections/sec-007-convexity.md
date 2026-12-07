---
doc_id: arxiv-math-ph-0305057v1
doc_title: "Rhombic embeddings of planar graphs with faces of degree 4"
section_id: sec-007-convexity
section_title: "Convexity"
section_number: null
pages: 6-7
source_pdf: arxiv-math-ph-0305057v1.pdf
source_sha256: 2370d107757627e4
toc_source: outline
---
Theorem 4.1 proves that the space of rhombic embeddings is parame trized by the choice of an angle for each
wedge, satisfying the above linear conditions. Thus the space of rh ombic embeddings is the intersection of a
cube (0 , π)W with the set of linear subspaces deﬁned by these constraints. Thu s it is a convex set, which we
denote Rh(G).
Given a graph G with faces of degree 4, we will call Tr +(G) the set of oriented train-tracks. So Tr +(G) has
two elements for each train track t ∈ Tr(G), one for each choice of orientation of t. For each t ∈ Tr+(G), we
call −t the oriented train-track which is the same as t but with the opposite orientation.
We consider now only graphs which satisfy the hypothesis of Theore m 3.1. In particular, two oriented
train-tracks t, t′ with t ⁄= ±t′ intersect at most once. Given two distinct oriented train-tracks t, t′ ∈ Tr+(G),
with t′ ⁄= ±t, we will say that t′ has positive intersection with t if t and t′ intersect, and the intersection has
positive orientation, that is, if t′ crosses t from right to left.
Let D be the directed graph whose vertices are the oriented train track s, with an edge going from t to t′ if
and only if t′ intersects t positively. In particular, if t′ intersects t positively, then D has a cycle t → t′ → −t →
−t′ → t.
Let φ ∈ Rh(G) be a rhombic embedding of G. Then each oriented train-track has a transversal, which is a
unit vector, i.e. an element of S1. Thus φ induces a map Tr +(G) → S1, with the property that φ(−t) = φ(t)+ π.
We will see below that this map is strictly order-preserving in the follow ing sense.
Deﬁnition 4.4. 1. We call F (Tr(G), S1) the space of maps θ from Tr+(G) to S1 such that, for all t ∈
Tr+(G), θ(−t) = θ(t) + π.
2. A map θ ∈ F (Tr(G), S1) is strictly order preserving if, for each t, t′ ∈ Tr+(G) such that t′ has positive
intersection with t, θ(t′) ∈ (θ(t), θ(t) + π). We call F>(Tr(G), S1) the space of strictly order-preserving
elements of F (Tr(G), S1).
3. A map θ ∈ F (Tr(G), S1) is order-preserving if:
• For each t, t′ ∈ Tr+(G) such that t′ intersects t positively, θ(t′) ∈ [θ(t), θ(t) + π].
• Each subgraph of D consisting of train tracks having a ﬁxed θ-value is acyclic (has no oriented cycles).
We call F≥(Tr(G), S1) the space of order-preserving elements of F (Tr(G), S1).
Lemma 4.5. A map θ ∈ F (Tr(G), S1) determines a rhombic embedding of G if and only if it is strictly order-
preserving.
Proof. Given a rhombic embedding of φ of G, we have already mentioned that it induces a map u ∈ F (Tr(G), S1).
If two oriented train-tracks t, t′ ∈ Tr+(G) intersect, then the intersection rhombus has positive orienta tion and
this means that, if t′ has positive intersection with t, then u(t′) ∈ (u(t), u(t) + π). Thus u is strictly order-
preserving.
Conversely, let u ∈ F>(Tr(G), S1). Let w = (f, v) be a wedge in G, where f is a face and v is a vertex of f .
Let t1 and t2 be the two oriented train-tracks such that the oriented edges e1 and e2 of f starting from v are
the oriented transverse directions of t1 and t2, respectively. Deﬁne a map α : W → R by setting α(w) equal to
the oriented angle between u(t1) and u(t2). Since u is strictly order-preserving, α takes its values in (0 , π). It
is clear that α satisﬁes the two linear conditions in Theorem 4.1.
Thus Theorem 4.1 shows that α : W → (0, π) is obtained on a rhombic embedding of G, for which — up to
an isometry in R2 — the transverse direction of each oriented train-track t is given by u(t).
Clearly two maps θ, θ′ ∈ F>(Tr(G), S1) determine the same rhombic embedding, up to a global isometry, if
and only if there exists a constant θ0 such that, for all t ∈ Tr+(G), θ′(t) = θ(t) + θ0. Therefore, Rh(G) is the
quotient of F>(Tr(G), S1) by S1.
Lemma 4.6. The closure of F>(Tr(G), S1) is F≥(Tr(G), S1).
Proof. Let θ ∈ F (Tr(G), S1). We want to show that the following statements are equivalent:
1. θ is order-preserving.
2. for all ǫ > 0, there exists θ′ ∈ F>(Tr(G), S1) which is strictly order-preserving and such that, for all
t ∈ Tr+(G), |θ′(t) − θ(t)| < ǫ.
It is clear that (2) implies (1), so we only have to prove the converse . Let θ ∈ F (Tr(G), S1) be order-
preserving.
We can partition the set of train tracks into sets which are the maxim al components of D having the same
θ-value. Without loss of generality we assume that the value of θ is diﬀerent on each component. Enumerate
the components C1, C2, . . .; we can further assume by perturbing θ slightly (keeping the value constant on each
Ci) that for i < j the θ values of Ci and Cj are at least ǫ/2j apart.
We now perturb the θ-values within each Ci so that the new values lie in ( θ − ǫ/2i+1, θ + ǫ/2i+1). But D
restricted to Ci is an acyclic connected graph; as such it represents a partial orde r of its (at most countably
many) vertices. Assign values in ( θ − ǫ/2i, θ + ǫ/2i) to the train tracks in a way which is compatible with this
(strict) partial order. This completes the construction.
Lemma 4.7. The natural map from F>(Tr(G), S1) to Rh(G) extends continously to a map from F≥(Tr(G), S1)
to the closure of Rh(G) (for its aﬃne structure). The induced map from F≥(Tr(G), S1)/S1 to Rh(G) is one-to-
one.
Proof. It is clear that the map from F>(Tr(G), S1) to Rh(G) extends continously to a map from F≥(Tr(G), S1)
to Rh(G), which is surjective by construction.
Given u ∈ F>(Tr(G), S1), u is uniquely determined — up to an isometry in R2 — by the angles at the
wedges, which are now in [0 , π], i.e. by the image of u in Rh(G). So the induced map from F≥(Tr(G), S1)/S1
to Rh(G) is injective.
As a consequence, the aﬃne structure on Rh(G) can be obtained f rom the parametrization by the wedge
angles, but also from the aﬃne structure on F>(Tr(G), S1) through the quotient by S1. This second description
will be useful below to understand the extreme points of this conve x set.
