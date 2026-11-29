---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-021-shadow-cocycles
section_title: "Shadow cocycles"
section_number: null
pages: 29-31
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
Lemma 3.19 (Folk theorem). Any two cut presentations of (L, K) are isotopic as tangles.
⌟
I learned the idea behind this proof from Johnson-Freyd [Joh], which he learned from John H.
Conway.
Proof. Consider T as being inside a 3-ball B inside S3. After closing up T outside B we obtain a
link isotopic to L. Invert S3 across the boundary of B. We now have a link ˜L with a bead (the image
of the ball under the inversion) on a distinguished component ˜K, and inside the bead is a single
untangled strand. Applying the same construction to T ′ gives a similar link (˜L′, ˜K′). Because T
and T ′ have isotopic closures (˜L, ˜K) and (˜L′, ˜K′) must be isotopic as well; here we are using the
fact that bead lies on the same component of each. Furthermore we can choose this isotopy to
avoid the beads, which means that after inverting again we have the required isotopy between T
and T ′.
In general the invariant F(L, K; ρ, µ) will depend on the choice of component K, as for the
Hopf links in Section 6.3. In many circumstances this can be eliminated by using modiﬁed dimensions
[GPT09]. These are a family of scalars d(F(g, u, µ)) parametrized by the objects assigned to points.
Set
eF(L; ρ, µ) := d(F(g, u, µ)) ⟨F(D)⟩
where D is a diagram of some cut presentation of (L, K) and (g, u, µ) is the color of the boundary
segments of D. The modiﬁed dimensions can be chosen so that this quantity is independent of the
component K. Usually they are determined solely by the gauge class of (g, u, µ) or simply by µ,
and gauge-independence of d is a necessary condition for eF to be gauge-independent.
Modiﬁed dimensions for the category used to compute Zψ
N are known [GP17], and we can
re-derive these results by using the Hopf link computations in Section 6.3. However, they only
make sense for certain values of µ. To simplify the statement of Theorem 1 we do not use modiﬁed
dimensions in the deﬁnition of Zψ
N. We discuss modiﬁed dimensions further in Section 7.2.
3.5. Shadow cocycles
We can construct simple examples of models from shadow quandle cocycles.16 Here it is convenient
to take a slightly diﬀerent labeling convention. Let A2 ⊂U × Q2 be the subset of colors (u, x, y)
for which the crossing diagram
x
y
u
is admissible. Let ϕ: A2 →C× be any function. We can deﬁne a pre-model Fϕ valued in Vect by
assigning every point C or its dual. Identifying HomC(C ⊗C, C ⊗C) with C, we deﬁne
Fϕ :
x
y
u
7→ϕ(u, x, y)
Fϕ :
x
y
u
7→ϕ(u, y, x)−1
3. Invariants from models of T
29
These values are chosen so that Fϕ satisﬁes the Ra
2 and Rb
2 moves. Because the pivotal structure
on Vect is trivial Fϕ will also satisfy the sideways moves R−+
2
and R+−
2
. We say that ϕ is a generic
2-cocycle if it satisﬁes
ϕ(u, x, y ◁x)ϕ((y ◁x)u, x, z ◁x) = ϕ(xu, y, z ◁y)ϕ(((z ◁y) ◁x)u, x, y ◁x)
(3.6)
ϕ(u, x, x) = ϕ(x−1u, x, x)
(3.7)
Proposition 3.20. Fϕ is a model of T if and only if ϕ is a generic 2-cocycle.
⌟
Proof. The deﬁnition of Fϕ on negative crossings ensures it takes the value 1 on the R2 diagrams.
It is convenient to split the R3 diagram into two parts. One half is sent to
Fϕ :
x
y
z
z ◁x
y ◁x
(z ◁y) ◁x
u
(y ◁x)u
7→ϕ(u, x, y ◁x)ϕ((y ◁x)u, x, z ◁x)ϕ(u, x, (z ◁y) ◁x)
where we used the quandle relation equation (2.5) to simplify the coloring of the top-right segment.
On the other hand,
Fϕ :
x
y
z
z ◁y
y ◁x
(z ◁y) ◁x
u
xu
((z ◁y) ◁x)u
7→ϕ(u, x, (z ◁y) ◁x)ϕ(xu, y, z ◁y)ϕ(((z ◁y) ◁x)u, x, y ◁x)
and canceling the common factor of ϕ(u, x, (z ◁y) ◁x) gives (3.6).
Similarly for Rfr
1 we have
Fϕ :
x
x
u
7→ϕ(u, x, x)
and
Fϕ :
x
x
u
x−1u
7→ϕ(x−1u, x, x)
because the shadow color inside the loop is x−1u.
Example 3.21. It is easy to see that M(u, g1, g4) = m1m2 is a generic 2-cocycle.
