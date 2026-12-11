---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-027-the-canonical-pairing-between-the-tropical-space
section_title: "The canonical pairing between the tropical spaces"
section_number: null
pages: 46-48
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
Given a seed i, let us consider the following function 8 Pi on A(Rt) × X (Rt):
Pi :=
∑
i∈I
diaixi. (85)
For a ﬁnite type cluster ensemble ( A, X ) we deﬁne a version I ′ of the canonical pairing between the
tropical spaces by maximizing this function over the (ﬁnite ) set of all seeds:
I ′ : A(Rt) × X (Rt) − →R, I ′(a,x ) := max {seeds i}
∑
i
diaixi. (86)
In the duality conjectures, however, we are looking for a can onical pairing involving the tropical points
of the Langlands dual cluster X -variety X ∨:
I : A(Rt) × X ∨(Rt) − →R. (87)
This apparent contradiction is resolved by the following Le mma.
Lemma 5.1 Let x = {xi} ∈ X (Zt). Then the coordinates {dixi} behave under the mutations in the
tropical space X (Zt) just like the coordinates of a point δ(x) of the Langlands dual tropical space X ∨(Zt).
So there is a canonical Γ -equivariant inclusion
δ : X (Zt)֒X ∨(Zt),
given in any cluster coordinate system by {xi} ↦− → {dixi}. The map δ is an isomorphisms for rational
or real tropical points.
Proof. The tropical mutation formulas are
x♯
i =xi − [εik]+max(0,xk), x ′
i =
{ −xk if i =k,
xi + [εik]+xk if i ⁄=k.
So we get the claim by changing xj ↦− →djxj and using positivity of dk as well as the formula (19).
Lemma 5.1 tells that the pairing I ′ determines the restriction of the canonical pairing (87) to the
subsetδ(X (Zt)) of points of X ∨(Zt) with the coordinates {dixi}. Let us check now that the deﬁned this
way canonical pairing I(a,δ (x)) satisﬁes the crucial part 4) of Conjecture 4.3.
The latter tells that if y ∈ X ∨(Zt) has non-negative coordinates {yi} in a cluster coordinate system,
then one should have I(a,y ) = ∑
iaiyi. Theorem 5.2 guarantees that this is the case for the points y
of δ(X (Zt)). Indeed, if y =δ(x) then yi =dixi, so I(a,y ) = ∑
idiaixi.
8 We will see below that it is the tropicalization of the more fu ndamental element (90).
Theorem 5.2 Suppose that (A, X ) a ﬁnite type cluster ensemble. Then, for any (a,x ) ∈ A(Rt)×X (Rt),
there exists a seed i at which the maximum in (85) is attained, such that all coordi nates xi of x at i are
non-negative.
Proof. Let us investigate how the function Pi behaves under mutations. Let {ai} be the coordinates
of a ∈ A(Rt). Set
ϕk(a) := (p∗xk)(a) =
∑
j
εkjaj. (88)
Proposition 5.3 Given a mutation µk : i → i′, we have
(Pi′ −Pi)(a,x ) =
{ dk|xk|ϕk(a) if xkϕk(a)< 0
0 otherwise .
This implies the following:
a) If xk = 0, the mutation at the vertex k does not change the function Pi.
b) If xk > 0, the mutation at the vertex k strictly decreases the function Pi if ϕk(a) < 0, and does
not change it otherwise.
c) If xk < 0, the mutation at the vertex k strictly increases the function Pi if ϕk(a) > 0, and does
not change it otherwise.
We show in Section 6.1 that this is an easy consequence of Basi c Lemma 6.1.
Lemma 5.4 Let X be an arbitrary cluster X -variety. Let i0 → i1 → ... → in → i0 be a sequence of
mutations. Denote by ks the direction of the mutation is → is+1.
Let us assume that there exists a tropical point x ∈ X (Rt) such that for every s = 0,...,n the
xks-coordinate of the point x for the seed is is positive. Then the sequence is trivial, i.e. n = 0.
Proof. Take a point a ∈ A (Rt) with ϕk0(a) < 0. Then, by Proposition 5.3, after the cluster
transformation i0 → i1 → ... → in → i0 the sum ∑ diaixi will strictly decrease. This contradiction
proves the Lemma.
Take a point (a,x ) ∈ A(Rt)×X (Rt). Take a seed i which realizes the maximum of sum (85) evaluated
at this point. If all coordinates xi of x in this seed are non-negative, we are done. If not, there exis ts a
vertexk such thatxk < 0. Let us perform a mutation at k. If the new coordinate system is non-negative
for x, we are done. If not, we perform a mutation at a vertex k′ such that xk′ < 0, and so on. Since X
is of ﬁnite type, after a ﬁnite number of mutations we get to a c ertain coordinate system for the second
time. This contradicts Lemma 5.4, and thus proves the Theore m.
Corollary 5.5 Let X be a ﬁnite type cluster X -variety. Then for every x ∈ X (Rt) there exists a cluster
coordinate system such that the coordinates xi of the point x are non-negative.
The positive part of a tropical space Given a positive space X the set of the points of the tropical
space X (Rt) which have non-negative coordinates in a given coordinate system is a convex cone. We
call it the positive cone assigned to the coordinate system. The union of the positive cones forms the
positive part X (Rt)+ of X (Rt).
Deﬁnition 5.6 A positive space X is of deﬁnite (semi-deﬁnite, indeﬁnite) type if the subset X (Rt)+ is
equal to (respectively dense, not dense) in X (Rt).
Corollary 5.5 tells that a ﬁnite type cluster X -variety is of deﬁnite type.
Conjecture 5.7 A cluster X -variety is of ﬁnite type if and only if it is of deﬁnite type.
Examples. 1. Let S be a surface with holes and marked points on the boundary. Den ote by h the
number of holes without marked points on its boundary. There is an action of the group ( Z/2Z)h by
birational automorphisms of the moduli space XPGL 2,S, see [FG1]. It acts by cluster transformations if
and only if h> 1. Therefore, by Theorem 12.2 in loc. cit. , the cluster atlas on XPGL 2,S is of semi-deﬁnite
type if and only if h> 1.
However even if h = 1, the group Z/2Z acts by positive transformations which leave invariant the
semiring L+(XPGL 2,S) of positive regular functions. Therefore it is natural to e xtend the cluster atlas
on XPGL 2,S by adding the images of the cluster coordinate systems by the action of the group Z/2Z. We
call the obtained positive atlas the extended cluster atlas . The moduli space XPGL 2,S is of semi-deﬁnite
type for this atlas.
2. The canonical pairing I for the cluster ensemble ( ASL2,S, XPGL 2,S) coincides with the intersection
pairing between the A- and X -laminations deﬁned in Section 12 of loc. cit. .
In Section 5.2 we show that for a ﬁnite type cluster X -variety the positive cones give a ﬁnite
decomposition of the space X (Rt). It is dual to the generalized assaciahedron. Combining th is with
the Laurent Phenomenon Theorem [FZ3] we construct the canon ical map IX in the ﬁnite type case. Its
tropicalization provides the canonical pairing (86).
