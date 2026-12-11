---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-008-cluster-ensembles-revisited
section_title: "Cluster ensembles revisited"
section_number: null
pages: 16-19
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
Cluster transformations of cluster seed tori. A seed mutation µk : i → i′ provides birational
isomorphisms
µx
k : Xi − → Xi′ and µa
k : Ai − → Ai′ (22)
acting on cluster coordinates by formulas (13) and (14), res pectively. Seed isomorphisms provide isomor-
phism of tori, see (15). So a seed cluster transformation c : i → i′ gives rise to birational isomorphisms
ca : Ai − → Ai′, cx : Xi − → Xi′ (23)
Recall the coordinate groupoid G. The following lemma results from the very deﬁnition.
Lemma 2.1 There are well deﬁned functors
ψA : G − →Pos, ψ A(i) := Ai, ψ A(µk) := µa
k,
ψX : G − →Pos, ψ X (i) := Xi, ψ X (µk) := µx
k.
Let A and X be the positive spaces deﬁned by the functors from Lemma 2.1. These spaces are
related as follows. Given a seed i, the map p looks in coordinates as follows:
pi : Ai − → Xi, p ∗
iXi :=
∏
j∈I
Aεij
j . (24)
Proposition 2.2 The maps of the seed tori (24) give rise to a map of positive spa cesp : A − → X.
We will give a proof after a discussion of decomposition of mu tations.
Decomposition of mutations. The seed tori Ai and Ai′ (respectively Xi and Xi′) are canonically
identiﬁed with the torus AΛ (respectively XΛ ). Therefore there are tautological isomorphisms
µ′
k : Ai
∼− → Ai′, µ ′
k : Xi
∼− → Xi′.
These isomorphisms, however, do not respect the cluster coo rdinates on these tori. Therefore there are
two ways to write the mutation transformations:
(i) Using the cluster coordinates assigned to the seeds i and i′, or
(ii) Using the cluster coordinates assigned to the seeds i only.
Equivalently, in the approach (ii) we present mutation bira tional isomorphisms (22) as compositions
µa
k =µ′
k ◦µ♯
k, µ ♯
k : Ai − → Ai, µ ′
k : Ai
∼− → A′
i,
µx
k =µ′
k ◦µ♯
k, µ ♯
k : Xi − → Xi, µ ′
k : Xi
∼− → X′
i,
and then look at the birational isomorphisms µ♯
k only.
We usually use the approach (i). In particular formulas (13) and (14) were written this way. However
the approach (ii) leads to simpler formulas, which are easie r to deal with, especially for the X -space.
What is more important, the conceptual meaning of the map µ♯
k in the X -case becomes crystal clear
when we go to the q-deformed spaces, see Section 4.
Below we work out these formulas, i.e. compute mutation bira tional automorphismsµ♯
k in the cluster
coordinates assigned to the seed i.
It is handy to employ the following notation:
A+
k :=
∏
i|εki>0
Aεki
i , A−
k :=
∏
i|εki<0
A−εki
i .
Then
A+
k
A−
k
=
∏
j
Aεkj
j =p∗Xk. (25)
Proposition 2.3 Given a seed i, the birational automorphism µ♯
k of the seed A-torus (respectively X -
torus) acts on the cluster coordinates {Ai} (respectively {Xi}) related to the seed i as follows:
Ai ↦− →A♯
i :=Ai(1 +p∗Xk)−δik =
{ Ai if i ⁄=k,
Ak(1 + A+
k/A−
k )−1 if i =k. (26)
Xi ↦− →X♯
i :=Xi(1 +Xk)−εik (27)
Proof. Let {A′
i} be the cluster coordinates in the function ﬁeld of AΛ assigned to the mutated seed
i′. They are related to the cluster coordinates {A′
i} assigned to the seed i as follows:
A′
i ↦− →
{ Ai if i ⁄=k,
A−
k/Ak if i =k. (28)
These formulas describe the action of the tautological muta tion isomorphism µ′
k on the cluster coordi-
nates. They reﬂect the action of the seed mutation on the quas idual basis {fi}, see (8).
Then the transformation µ′
k ◦µ♯
k acts on the coordinates A′
i as follows:
(µ♯
k)∗ ◦ (µ′
k)∗ :A′
k ↦− →A−
k/Ak = A−
k (1 + A+
k
A−
k
)A−1
k = A+
k + A−
k
Ak
.
This coincides with the action of the mutation µk on the coordinate A′
k. This proves the A-part of the
proposition.
Similarly, the tautological mutation isomorphism µ′
k acts on the coordinates by
X ′
i ↦− →
{ X −1
k if i =k,
Xi(Xk)[εik]+ if i ⁄=k. (29)
This reﬂects the action of the seed mutation on the basis {ei}.
Therefore the transformation µ′
k ◦µ♯
k acts on the coordinates X ′
i as follows:
X ′
k ↦− →X −1
k ↦− →X −1
k ,
and, if i ⁄=k,
X ′
i ↦− →Xi(Xk)[εik]+ ↦− →Xi(1 +Xk)−εik (Xk)[εik]+ =Xi(1 +X −sgn(εik)
k )−εik.
This coincides with the action of the mutation µk on the coordinate X ′
i. The proposition is proved.
Proof of Proposition 2.2. It is equivalent to the following statement 7: For each mutation µk of the
seed i there is a commutative diagram
AΛ
µ♯
k
− → A Λ
p ↓ ↓ p
XΛ
µ♯
k
− → X Λ.
(30)
Let us prove this statement. Going up and to the left we get
Xi ↦− →
∏
j∈I
Aεij
j ↦− →
∏
j∈I
Aεij
j · (A♯
k/Ak)εik.
Going to the left and up we get the same:
Xi ↦− →Xi(1 +Xk)−εik ↦− →
∏
j∈I
Aεij
j (1 +p∗Xk)−εik.
Deﬁnition 2.4 The space U is the image of the space A under the map p.
We leave to the reader to check that the space U is indeed a positive space.
Corollary 2.5 Assume that det εij ⁄= 0. Let c : i → i be a seed cluster transformation. It gives rise to
cluster transformations ca and cx of the A and X spaces. Then ca = Id implies cx = Id.
Proof. Assume that det εij ⁄= 0. Then the map of algebras p∗ : Z[Xi] − →Z[Ai] is an injection, and
commutes with the cluster transformations thanks to Propos ition 2.2. This implies the claim.
7As pointed out by a referee, relation between p∗Xi and p∗X ′
i is equivalent to Lemma 1.2 in [GSV1].
A Poisson structure on the X -space
Lemma 2.6 Cluster transformations preserve the Poisson structure on the seed X -tori. Therefore the
space X has a Poisson structure.
Proof. This can easily be checked directly, and also follows from a similar but stronger statement
about the q-deformed cluster X -varieties proved, independently of the Lemma, in Lemma 3.3 .
A Poisson structure on the real tropical X -space. Given a seed, we deﬁne a Poisson bracket {∗, ∗}
on the space X (Rt) by {xi,xj} := ˆεij. Since mutations are given by piecewise linear transformati ons,
it makes sense to ask whether it is invariant under mutations – the invariance of the Poisson structure
should be understood on the domain of diﬀerentiability. It i s easy to check that this Poisson bracket
does not depend on the choice of the seed.
