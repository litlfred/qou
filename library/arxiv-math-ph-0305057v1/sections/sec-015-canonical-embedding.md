---
doc_id: arxiv-math-ph-0305057v1
doc_title: "Rhombic embeddings of planar graphs with faces of degree 4"
section_id: sec-015-canonical-embedding
section_title: "Canonical embedding"
section_number: null
pages: 9-10
source_pdf: arxiv-math-ph-0305057v1.pdf
source_sha256: 2370d107757627e4
toc_source: outline
---
On a torus, there is a “best” rhombic embedding of any given graph; it has a simple geometric characterization
but is also obtained as the rhombic embedding maximizing the area.
Theorem 5.2. On Rh(G) the area function of the torus is a strictly concave function of the rhombus angles.
There is a unique point maximizing the area, it is characteri zed by the fact that the transverse direction of each
train track is orthogonal to its asymptotic direction.
Proof. The area of a rhombus of angle θ is sin θ, which is a strictly concave function of θ ∈ (0, π). This implies
that the total area, which is the sum of the areas of the individual r hombi, is concave as a function of the angles.
To show strict concavity, it suﬃces to show strict concavity under any one-parameter perturbation. But any
perturbation must change the angle of some rhombus, and the con tribution from the area of this rhombus is
strictly concave. So the area has at most one critical point on Rh(G ).
Let R be a rhombic embedding of graph G. The area of R is:
A(R) =
∑
1≤i⁄=j≤t
bi,j ui ∧ uj =
∑
1≤i⁄=j≤t
bi,j sin(θj − θi) , (2)
where t is the number of train-tracks in G, ui = eiθi and the sum runs over all train-tracks in G, with an
orientation chosen for each. As a function of ui it is a constant plus ui ∧ (∑
j bi,j uj) = ui ∧ a(ti). In particular
since ui is a unit vector this quantity is critical if and only if, for each i, ui is orthogonal to a(ti). So, if the
area does have a critical point on Rh(G), it is as described in the theo rem.
For each 1 ≤ i ≤ t, let αi be the angle of the asymptotic direction of ti. We deﬁne a vector ﬁeld V on Rh(G)
by:
∀i ∈ {1, · · ·, t}, dθi(V ) = cos( αi − θi) .
Clearly V vanishes exactly at the critical points of the area. In fact, A is increasing along the integral curves of
V :
dA(V ) =
∑
i
dui(V ) ∧
∑
j
bi,j uj =
∑
i
(− cos(θi − αi)J ui) ∧ v(ti) ,
dA(V ) =
∑
i
cos(θi − αi)⟨ui, v(ti)⟩ =
∑
i
‖v(ti)‖ cos2(θi − αi) ≥ 0 .
To prove that Rh(G) contains a critical point of V , it is therefore suﬃcient to prove that, at any point of
∂Rh(G) where the area is positive, V points towards the interior of Rh(G). Let θ0 = (θ0
i )1≤i≤t ∈ ∂Rh(G); the
face of ∂Rh(G) containing θ0 is characterized by a set of equalities of the form θip = θjp for diﬀerent values of
p, where — without loss of generality — tjp has positive intersection with tip .
For each 1 ≤ i ≤ t, let α0
i be the angle of the asymptotic direction of ti for θ0. Then α0
ip , α0
jp ∈ (θ0
ip − π, θ0
ip )
and α0
jp > α 0
ip (because tj has positive intersection with ti and A > 0). Therefore cos( θ0
jp − α0
jp ) > cos(θ0
ip − α0
ip ),
and thus V points towards the interior of Rh(G).
Corollary 5.3. A rhombic graph on a torus has maximal area if and only if, for e ach train track t, the transverse
direction of t is orthogonal to its asymptotic direction a(t).
