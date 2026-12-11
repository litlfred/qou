---
doc_id: arxiv-math-0311245v7
doc_title: "Cluster ensembles, quantization and the dilogarithm"
section_id: sec-023-conjecture-ssentially-implies-conjecture-43
section_title: "Conjecture ??ssentially implies Conjecture 4.3"
section_number: null
pages: 42-43
source_pdf: arxiv-math-0311245v7.pdf
source_sha256: 0a82a34efa08d4cb
toc_source: outline
doc_brief: "Cluster ensembles, quantization and the dilogarithm — 36 sections: Front matter; Introduction and main definitions ; Positive schemes and positive spac"
---
Conjecture 4.1 is an algebraic cousin of Conjecture 4.3. Rou ghly speaking, it is obtained by replacing
in the pairings (67) the tropical semiﬁeld Rt by its integral version Zt, and the real manifolds X ∨(R>0)
and A∨(R>0) by the corresponding cluster varieties X ∨ and A∨. It is handy to think about these
algebraic pairings as of maps from the sets of integral tropi cal points to positive regular functions on
the corresponding scheme. Observe that the positive struct ure of the corresponding schemes has been
used to deﬁne the positive regular functions on them.
One can interpret the map I∗ as a pairing I∗(∗, ∗) between laminations and points of the corresponding
space: I∗(l,z ) := I∗(l)(z). We are going to show how the canonical pairings I(∗, ∗) and I ∗(∗, ∗) emerge
from the one I∗(∗, ∗) in the tropical and scaling limits.
The tropical limit and the intersection pairing I(∗, ∗). Let F (Xi) be a positive integral Laurent
polynomial. Let Ft(xi), where xi belong to a semiﬁeld, be the corresponding tropical polynom ial.
Example. If F (X1,X 2) = X 2
1 + 3X1X2, then Ft(x1,x 2) = max {2x1,x 1 +x2}.
Observe that one has
lim
C→∞
log(eCx 1 +... +eCx n)
C = max{x1,...,x n}. (72)
Therefore the Laurent polynomial F and its tropicalization Ft are related as follows:
lim
C→∞
logF (eCx 1,...,e Cx n )
C =Ft(x1,...,x n), x i ∈ R. (73)
Deﬁnition 4.4 Let us assume that we have the canonical maps I∗ from Conjecture 4.1. Then, for an
integral tropical point l of the ∗-space, where ∗ stands for either A or X , the function I∗(l, •) is the
tropicalization of the positive integral Laurent polynomi al I∗(l):
I∗(l, •) := It
∗(l)(•). (74)
Therefore (73) implies that
I∗(l,m ) = lim
C→∞
log I∗(l)(eC·m)
C .
The scaling limit . Observe that the restriction of IA(l) to X ∨(R>0), as well as IX (l) to A∨(R>0),
are positive valued functions, so the logarithm log I∗(l) makes sense. Recall that the group Q∗
+ acts by
automorphisms of the semiring Qt, and hence acts on the set of Qt-points of a positive space X . Namely,
if l ∈ X (Qt) and C ∈ Q∗
+, we denote by C ·l the element obtained by multiplying all coordinates of l
byC, in any of the coordinate systems. Let us deﬁne pairings
IA : A(Qt) × X ∨(R>0) − →R, IX : X (Qt) × A∨(R>0) − →R (75)
by taking the scaling limit, where, as usual, ∗ stands for either X or A.
I∗(l,u ) := lim
C→∞
log I∗(C ·l)(u)
C . (76)
Conjecture 4.5 The scaling limit (76) exists for both ∗ = A and ∗ = X .
Theorem 4.6 Let us assume Conjectures 4.1 and 4.5. Then the pairings I∗(l,u ) and I(l,m ) satisfy all
conditions of Conjecture 4.3.
Proof. Deﬁnition 4.4 and (76) provide the pairings for integral tr opical laminations l. First of all
we have to extend them to rational and real tropical points.
Lemma 4.7 Under the assumptions of Theorem 4.6, I∗(l,u ) enjoys the following properties:
i) It is homogeneous in l.
ii) It is convex in the l-variable, and it is convex in the u-variable.
Proof. The property i) is clear. To check ii) for the Teichm¨ uller, u-variable, observe that
I∗(l,ex) · I∗(l,ey) ≥ I∗(l,ex+y)
Indeed, ( ∑ aIexI )(∑ aIeyI ) ≥ (∑ aIexI +yI ) since aI are positive integers. So taking the logarithm we
get a convex function, and a limit of convex functions is conv ex. Similarly the property ii) for the tropical,
l-variable, follows from I∗(l1)I∗(l2) ≥ I∗(l1 +l2), which is an immediate corollary of c∗(l1,l 2;l1 +l2) = 1
and the property (65) in Conjecture 4.1. The lemma is proved.
Using homogeneity in l we extend the pairings to rational tropical points l. Then convexity of the
pairings (75) implies that they are continuous in the natura l topology on the set of rational tropical
points, and thus can be uniquely extended to real pairings (6 7). So we get the pairings I ∗ and I deﬁned
for any real tropical point l of the corresponding space, which satisfy Properties 1 and 2 . Property 6
is evidently valid. Properties 3 and 4 follow immediately fr om Properties 3 and 2 in Conjecture 4.1.
Finally, Property 5 follows from the very deﬁnition:
lim
C1,C2→∞
log I∗(C1 ·l)(C2 ·u)
C1C2
= lim
C1→∞
i∗(C1 ·l)(uL)
C1
1.= I∗(l,uL).
The theorem is proved.
