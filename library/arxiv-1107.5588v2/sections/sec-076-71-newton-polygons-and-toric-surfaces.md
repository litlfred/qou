---
doc_id: arxiv-1107.5588v2
doc_title: "Dimers and cluster integrable systems"
section_id: sec-076-71-newton-polygons-and-toric-surfaces
section_title: "Newton polygons and toric surfaces"
section_number: 7.1
pages: 64-65
source_pdf: arxiv-1107.5588v2.pdf
source_sha256: 7117944a18d0e833
toc_source: outline
doc_brief: "Dimers and cluster integrable systems — We show that the dimer model on a bipartite graph Γ on a torus gi ves rise to a quantum integrable system of special type, which we call a cluster integrable"
---
Let us brieﬂy recall this well known connection. See [Fult] for more d etails. Let T = ( C∗)2.
Denote by X ∗(T) the group of its characters, isomorphic to Z2.
A Newton polygon N is a convex polygon in the real plane X∗(T)R :=X ∗(T)⊗R = R2
with vertices at the lattice X ∗(T). It gives rise to a polarized projective toric surface N ,
possibly singular. The polarization is given by a T-equivariant line bundle L onN .
Shifting the Newton polygon by a lattice vector l ∈ X ∗(T) amounts to changing the
equivariant structure of the line bundle L by multiplying it by the trivial line bundle with
the torus T action given by the character χl assigned to l.
Each edge E of N gives rise to a ray ρE in the dual space X∗(T)R, consisting of the
normals to the edge E looking inside of N. These rays form a fan ∆ N . It subdivides the
plane X∗(T)R into a disjoint union of cones. Each cone σ provides the dual cone σ∨, and
hence a semigroup Rσ :=σ∨∩X ∗(T) and an aﬃne surface Uσ := Spec Z[Rσ]. Gluing the
surfaces Uσ so that Uσ1∩σ2 =Uσ1∩Uσ2 we get the surface N .
64
The torus T acts on N . There is a unique 2-dimensional orbit, U0, where 0 is
the origin, denoted below by N0. Its complement is the divisor at inﬁnity N∞, whose
shape is described by the polygon N: the irreducible components DE are projective lines
parametrized by the edges E of N, and their intersections match the vertices of N. The
kernel of the action of the torus T on the component DE is the cocharacterχ∨
E : C∗→ T(C)
assigned to the conormal line to the edge E.
There is a canonical isomorphism, serving as a deﬁnition of the line bun dleL:
iN :L
∼
−→O (D), D =
∑
E
aEDE.
where the coeﬃcient aE∈ Z is the distance from the origin to the edge E.8 The torus
T action on L comes from the natural T-action on O(D), provided by the action on N
preserving the divisor D. Shifting the polygon N by a vector l∈ X ∗(T) amounts to
multiplication of the isomorphism iN by the character χl, i.e. iN +l = iNχl. Using the
isomorphism iN , we have
H 0(N,L)
∼
−→H 0(N,O(D))⊂ C(T)
∼
= C(z1,z 2), (63)
where (z1,z 2) is a basis in the group of characters of T. It is identiﬁed with the spa ce of
all Laurent polynomials with the Newton polygon N.
So given a pair ( N,L), the polygon N is recovered as the convex hull of the set of
characters of the action of the torus T on H 0(N,L).
Denote by ω the canonical up to a sign invariant 2-form on N−N ∞. Given a basis
(z1,z 2) of characters of the torus T, it can be written as
ω =d logz1∧d logz2.
So it is a 2-form on N with logarithmic singularities at N∞.
