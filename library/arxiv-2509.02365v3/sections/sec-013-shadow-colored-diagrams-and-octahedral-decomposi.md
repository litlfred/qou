---
doc_id: arxiv-2509.02365v3
doc_title: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors"
section_id: sec-013-shadow-colored-diagrams-and-octahedral-decomposi
section_title: "Shadow-colored diagrams and octahedral decompositions"
section_number: null
pages: 14-17
source_pdf: 2509.02365v3.pdf
source_sha256: a6ec49b1d8cc3b2e
toc_source: outline
doc_brief: "A quantization of the SL 2 ( C ) Chern-Simons invariant of tangle exteriors — We deﬁne a sequence of invariants Zψ N of tangles with ﬂat sl2 connections (i.e."
---
[CGP14] F. Costantino, N. Geer, and B.
Patureau-Mirand, “Quantum invariants of 3-
manifolds via link surgery presentations and
non-semi-simple categories”. arXiv doi
[Bla+16] C. Blanchet, F. Costantino, N. Geer,
and B. Patureau-Mirand, “Non-semi-simple
TQFTs, Reidemeister torsion and Kashaev’s in-
variants”. arXiv doi
One way to study hyperbolic structures on tangles is to use ideal triangulation of the tangle
complement: this is a triangulation whose 0-skeleton (which we think of as being removed) lies
on the tangle. Because our method for constructing invariants depends on a choice of diagram
D it is convenient to use the octahedral decomposition associated to D.8 It assigns a (twisted) ideal
octahedron to each crossing, as shown in Figure 4. We divide this octahedron into four tetrahedra,
one for each corner of the crossing.
1
P1
1′
P ′
P−
To put a hyperbolic structure on an ideal tetrahedron we can place its vertices on the boundary
at inﬁnity of hyperbolic space, i.e. CP 1. Such geometric ideal tetrahedra are determined up to
congruence by the cross-ratio of their vertices, usually called the shape parameter.9 Strictly speaking
a shape parameter z0 is assigned to a pair of opposite edges, and the other edge pairs are assigned
+
z1 =
1
1 −z0 and z2 = 1 −1
z0 =
1
1 −z1 .
P ′
−
P+
2′
P2
2
Kim, Kim, and Yoon [KKY18] give a detailed discussion of the geometry and combinatorics of
the octahedral decomposition. In particular, they explain how to solve Thurston’s gluing equations
in terms of parameters assigned to the segments and regions of the tangle diagram, which we call
octahedral coordinates.
To discuss invariance of Zψ
Figure 4: A side view of the ideal octahedron at
a positive crossing. The dashed edges indicate
identiﬁcations of P± with P ′
±.
N under Reidemeister moves we need to consider the algebraic
properties of the octahedral coordinates. They correspond to a generalization of a quandle (itself
a generalization of the conjugation structure of a group) called a generically deﬁned biquandle by
[Bla+20]; similar structures were used in [KR05] and studied systematically by Lebed and Vendramin
[LV17]. Using such colorings introduces some technical complications, so we prefer a diﬀerent
method. In [McP25] we show how to determine octahedral colorings using SL2(C) colored tangle
diagrams with an additional choice of gauge data called a shadow coloring.
Deﬁnition 2.8. Write U = C2 \ {0}. A shadow coloring of a decorated SL2(C) colored diagram
D is an assignment j 7→uj of an element uj ∈U to each region j subject to the rule in Figure 5.
Here we think of the shadow colors uj as column vectors.
8 Strictly speaking it is a semi-ideal triangula-
tion because there are two material points; we
can also think of it as a triangulation of the tan-
gle exterior minus two points. Kim, Kim, and
Yoon [KKY18] explain in detail why the usual
geometric tools like developing maps still work
in this case.
9 For details see [McP22b]. Note that we are
using a diﬀerent convention on negatively ori-
ented tetrahedra.
[LV17] V. Lebed and L. Vendramin, “Homology
of left non-degenerate set-theoretic solutions
to the Yang-Baxter equation”. arXiv doi
Lemma 2.9 ([McP25, Lemma 2.9]). Every decorated SL2(C)-colored diagram has a shadow coloring.
For ﬁxed (D, ρ) the space of shadow colorings is parametrized by the color of a single region.
⌟
(g, [v])
u
Proof idea. Once you pick the shadow of a single region the rule in Figure 5 determines the shadows
of every other region.
gu
Figure 5: Rule for shadow colorings
Using the lemma we identify a shadow coloring of a tangle diagram (D, ρ) with the shadow
of its topmost region and thus write R(D) × U for the space of shadow-colored, decorated
representations of π(D).
Remark 2.10. Any group G has a conjugation quandle C(G) deﬁned by g ◁h := h−1gh. If Q is a
quandle, φ is a quandle homomorphism φ : Q →C(G), and X is a set with left G-action then
one can consider colorings of tangle diagrams by (Q, X) as above: across a strand with color x the
region color u becomes ϕ(x)u. Shadow colorings closely related to ours were used by Inoue and
Kabaya to compute complex volumes of boundary-parabolic representations of links [IK14]. In
Section 4 we extend their work to general representations and tangles.
[IK14] A. Inoue and Y. Kabaya, “Quandle ho-
mology and complex volume”. arXiv doi
2. Tangles, octahedral decompositions, and coordinates for representations
14
(g, [v])
u
gu
det(u, e2)
det(gu, e2)
ve2
vu
Figure 6: Segment and region parameters
Deﬁnition 2.11. Let e1 = [ 1
0 ] , e2 [ 0
1 ] be the standard basis of C2 viewed as column vectors. For a
decorated shadow coloring (ρ, u) of a diagram D we deﬁne region parameters for each region j by
(2.8)
aj = eT
1 u = det(u, e2)
segment parameters for each segment i below region i↑by
(2.9)
bi = −vie2
viui↑
and deﬁne the meridian parameter mk of component k to be the distinguished eigenvalue of
equation (2.3):
(2.10)
vigi = m−1
k vi
where i is any segment belonging to component k. A shadow coloring is admissible if the region
and segment parameters are all elements of C \ {0} (i.e. are not 0 or ∞) and we write
A(D) ⊂R(D) × U
for the space of admissible shadow colorings. Because admissibility is independent of the log-
meridians it extends in the obvious way to shadow colorings of log-decorated tangles.
It is possible for some ρ ∈R(D) to not correspond to any admissible shadow coloring; for
example, this will be the case if some distinguished eigenvector vi lies in Span{(1, 0)}. Despite this
the conjugation orbit

g−1ρg

 g ∈SL2(C)
	
of ρ will always contain a decorated representation
with an admissible shadow coloring. We discuss this further in Section 2.4 and Deﬁnition 2.18.
Admissibility is a relatively weak condition: it still allows geometrically degenerate tetrahedra, but
in a controlled way.
Deﬁnition 2.12. Let ρ ∈R(D) be a decorated representation of a tangle diagram D. A crossing
of the colored diagram (D, ρ) is pinched if [v1] = [v2], that is if the incoming segments have the
same distinguished eigenspace.
Let X be an admissibly shadow-colored crossing of sign ϵ. Deﬁne
z0
N :=
b4
b1
ϵ
z1
N := KX
aN
(2.11)
z0
W :=
 b2
b1m1
ϵ
z1
W := KXmϵ
1
aW
(2.12)
z0
S :=
b2m2
b3m1
ϵ
z1
S := KXmϵ
1
aSmϵ
2
(2.13)
z0
E :=
b4m2
b3
ϵ
z1
E :=
KX
aEmϵ
2
(2.14)
where ϵ ∈{1, −1} is the sign of the crossing and KX = aN/(1 −(b4/b1)ϵ). Using (2.9) it is easy
to see that X is pinched if in some (equivalently, all) shadow coloring of (D, ρ) some (equivalently,
all) of the shape parameters z0
i are equal to 1. In particular if X is not pinched KX and the z1
j are
well-deﬁned.
Theorem 2.13 ([McP22b; McP25]). Let (ρ, u) be an admissible shadow coloring of D. Suppose that
no crossing of D is pinched. Then the shape parameters of (2.11–2.14) give a solution of Thurston’s
gluing equations for the octahedral decomposition associated to D. Furthermore the holonomy
representation induced by this solution agrees with ρ.
⌟
2. Tangles, octahedral decompositions, and coordinates for representations
15
Proof. In [McP22b] we deﬁne an octahedral coloring of a link (or tangle) diagram to be an assignment
of parameters bi, aj, mk satisfying certain equations and show that any octahedral coloring gives
a solution of the gluing equations (at least whenever the coloring is not pinched so the equations
make sense). We then give a formula for the formula for the holonomy ρ of the hyperbolic structure
determined by the gluing. In [McP25] we work in the opposite direction: given ρ and a choice of
admissible shadow coloring we prove that the formulas of Deﬁnition 2.11 determine an octahedral
coloring [McP25, Theorem 2.11] and that the induced holonomy representation recovers ρ [McP25,
Theorem 1].
Corollary 2.14. At any (non-pinched) crossing of sign ϵ the region and segment parameters are
related by
aW
aN
m−ϵ
1
= 1 −z0
W
1 −z0
N
aS
aE
m−ϵ
1
= 1 −z0
S
1 −z0
E
aE
aN
mϵ
2 = 1 −z0
E
1 −z0
N
aS
aW
mϵ
2 = 1 −z0
S
1 −z0
W
so for example
aW
aN
m−ϵ
1
= 1 −(b2/b1m1)ϵ
1 −(b4/b2)ϵ
.
⌟
Proof. Part of the conclusion of Theorem 2.13 is that
z1
j =
1
1 −z0
j
for each corner j. Taking ratios of these relations gives the claim.
Alternatively, observe that for ϵ = 1 the claim is a relation between explicit rational functions
deﬁned by equations (2.8) and (2.9) on the set A(X) of admissible shadow colorings of a positive
crossing X. It can therefore be checked by writing things out in coordinates and doing some
algebra. The same argument works for ϵ = −1.
The papers [McP22b; McP25] establish a connection between the braiding on quantum sl2 at a
root of unity and the octahedral coordinates. This connection was developed to understand the
holonomy R-matrices of [MR25]. In this context we think of the segment and region parameters as
deﬁning central characters of the Weyl algebra W (Section 5.2). The outer R-matrix R (Section 5.3)
acts on these characters, and the lemma below says that the action agrees with the parameters:
Lemma 2.15 ([McP25, Theorem 2.11]). Let X be a shadow-colored, decorated SL2(C)-colored
crossing. If it is positive the segment and region parameters of X are related by
b3 = m2b2
m1

1 −m2a2

1 −
b2
m1b1
−1
(2.15)
b4 = b1

1 −m1
a1

1 −
b2
m1b1

(2.16)
aE =
1
aW

aNaS −m1b1
b2

aN −aW
m1
 
aS −aW
m2

(2.17)
2. Tangles, octahedral decompositions, and coordinates for representations
16
10 See Appendix A for the examples used in
this paper.
while if it is negative they are related by
b3 = m2b2
m1

1 −a2
m2

1 −m1b1
b2

(2.18)
b4 = b1

1 −
1
m1a1

1 −m1b1
b2
−1
(2.19)
aE =
1
aW

aNaS −
b2
m1b1
(aN −m1aW) (aS −m2aW)

.
(2.20)
⌟
When a shape parameter is 0, 1, or ∞it represents a geometrically degenerate tetrahedron
whose vertices coincide. The admissibility condition ensures that each z0
i is not 0 or ∞, but
pinched with z0
i = 1 and z1
i = ∞are possible. Allowing these is useful both for technical
reasons and to understand Zψ
N in the geometrically degenerate limit. When constructing quantum
hyperbolic invariants (and when computing the Chern-Simons invariant) one frequently encounters
functions10 f : C × Z →C obeying a quasi-periodicity relation
f(z|k + 1) = f(z|k)(1 −z)−1.
Each function f is assigned to a single tetrahedron, so in the degenerate limit z →1 we can en-
counter poles. In the octahedral decomposition such functions always occur in groups f(z3)f(z4)/f(z1)f(z2)
and the zi go to 1 simultaneously so the poles cancel. To do this properly we need to keep track of
how the poles cancel, i.e. we need to blow up along the singular subvariety. We can view Corol-
lary 2.14 as saying that the region variables aj give a blowup of the b-gluing variety BD [McP22b,
Section 5] along the subvariety of pinched colorings of D.
While pinched crossings are geometrically degenerate both the classical and quantum Chern-
Simons invariants Iψ and Zψ
N are still well-deﬁned there: the poles cancel as above. The contribu-
tion of a pinched crossing to the complex Chern-Simons invariant is trivial, but this is not the case
for the quantum invariant. For example, if X is a crossing with g1 = g2 = (−1)N−1 ∈SL2(C)
then Zψ
N(X) recovers Kashaev’s R-matrix [Kas95] (Theorem 7.1).
