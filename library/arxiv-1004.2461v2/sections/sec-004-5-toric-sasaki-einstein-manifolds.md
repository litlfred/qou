---
doc_id: arxiv-1004.2461v2
doc_title: "Sasaki-Einstein Manifolds"
section_id: sec-004-5-toric-sasaki-einstein-manifolds
section_title: "Toric Sasaki-Einstein manifolds"
section_number: 5
pages: 38-45
source_pdf: 1004.2461v2.pdf
source_sha256: 102fe1d693aa6c10
toc_source: outline
doc_brief: "Sasaki-Einstein Manifolds — 9 sections: Front matter; Sasakian geometry; Regular Sasaki-Einstein manifolds"
---
number b2(S) = 1.
5. Toric Sasaki-Einstein manifolds
5.1. Toric Sasakian geometry. We begin with the following:
Deﬁnition 5.1. A Sasakian manifold (S, g) is said to be toric if there is
an eﬀective, holomorphic and Hamiltonian action of the torus Tn on the
corresponding K¨ahler cone (C(S), ¯g, ω, J) with Reeb vector ﬁeld ξ ∈tn =
Lie algebra of Tn.
Here we have used the same symbol for an element of the Lie algebra
tn and the corresponding vector ﬁeld on C(S) induced by the group action.
The abuse of notation should not cause confusion as the meaning should
always be clear. The Hamiltonian property means that Tn acts on constant
r surfaces in C(S). This in turn implies that there exists a Tn-invariant
moment map
(5.1)
µ : C(S) →t∗
n ,
where
⟨µ, ζ⟩= 1
2r2η(ζ) ,
∀ζ ∈tn .
Deﬁnition 5.1 is taken from [74], and is compatible with the earlier deﬁnition
of toric contact manifold appearing in [16] (up to a factor of 1
2 in the moment
map deﬁnition).
The condition on the Reeb vector ﬁeld, ξ ∈tn, implies that the image
µ(C(S)) ∪{0} is a strictly convex rational polyhedral cone C∗⊂t∗
n [44, 66].
(Toric symplectic cones with Reeb vector ﬁelds not satisfying this condition
form a short list and have been classiﬁed [66].) By deﬁnition this means
that C∗may be presented as
(5.2)
C∗= {y ∈t∗
n | ⟨y, va⟩≥0 ,
a = 1, . . . , d} ⊂t∗
n .
Here the rationality condition means that va ∈ZTn ≡ker{exp : tn →Tn}.
On choosing a basis this means that we may think of va ∈Zn ⊂Rn ∼= tn, and
without loss of generality we assume that the {va} are primitive. We also
assume that the set {va} is minimal, in the sense that removing any va from
the deﬁnition in (5.2) would change the polyhedral cone C∗. The strictly
convex condition means that C∗is a cone over a compact convex polytope
of dimension n −1.
It follows that necessarily the number of bounding
hyperplanes is d ≥n.
We denote by Int C∗the open interior of C∗. The Tn action on µ−1 (Int C∗)
is free, and moreover the latter is a Lagrangian torus ﬁbration over Int C∗.
On the other hand, the bounding faces (called facets) {⟨y, va⟩= 0} ∩C∗lift
to Tn−1-invariant complex codimension one submanifolds of C(S) that are
ﬁxed point sets of the U(1) ∼= T ⊂Tn subgroup speciﬁed by va ∈ZTn.
The image µ(S) = µ({1} × S ⊂C(S)) is easily seen from (5.1) to be
µ(S) = {y ∈C∗| ⟨y, ξ⟩= 1
2} .
SASAKI-EINSTEIN MANIFOLDS
39
Here the hyperplane {y ∈t∗
n | ⟨y, ξ⟩= 1
2} ⊂t∗
n is called the characteristic
hyperplane [16]. This intersects the moment cone C∗to form a compact
n-dimensional polytope ∆(ξ) = µ({r ≤1}), bounded by ∂C∗and a (n −1)-
dimensional compact convex polytope H(ξ) which is the image µ(S) of the
Sasakian manifold S in t∗
n. Since µ(ξ) = 1
2r2 > 0 on C(S) this immediately
implies that the Reeb vector ﬁeld ξ ∈Int C where
C = {ξ ∈tn | ⟨y, ξ⟩≥0 ,
∀y ∈C∗} ⊂tn
is the dual cone to C∗. This is also a convex rational polyhedral cone by
Farkas’ Theorem.
Recall that in section 1.4 we explained that the space X = C(S)∪{r = 0}
can be made into a complex analytic space in a unique way. For a toric
Sasakian manifold in fact X is an aﬃne toric variety; that is, X is an aﬃne
variety equipped with an eﬀective holomorphic action of the complex torus
Tn
C ∼= (C∗)n which has a dense open orbit. The aﬃne toric variety X may
be constructed rather explicitly as follows. Given the polyhedral cone C∗
one deﬁnes a linear map A : Rd →Rn via A(ea) = va, where {ea} denotes
the standard orthonormal basis of Rd. The strictly convex condition on C∗
implies that A is surjective. This induces a corresponding map of tori ˜A :
Td →Tn. The kernel ker ˜A is a compact abelian subgroup of Td of rank d−n
and π0(ker ˜A) ∼= ZTn/spanZ{va}. Then the aﬃne variety X is simply X =
Spec C[z1, . . . , zd]ker ˜
A, the ring of invariants. This is a standard construction
in toric geometry [46], and goes by the name of Delzant’s Theorem. The fact
that X is toric is also clear via this construction: the torus Tn
C ∼= Td
C/ ker ˜AC
acts holomorphically on X with a dense open orbit. In this algebro-geometric
language the cone C is precisely the fan for the aﬃne toric variety X.
Let ∂φi, i = 1, . . . , n, be a basis for tn, where φi ∈[0, 2π) are coordinates
on the real torus Tn. We then have the following very explicit description
of the space of toric Sasakian metrics [74]:
Proposition 5.2. The space of toric K¨ahler cone metrics on C(S) is a
product
Int C × H1(C∗)
where ξ ∈Int C ⊂tn labels the Reeb vector ﬁeld and H1(C∗) denotes the
space of homogeneous degree one functions on C∗that are smooth up to the
boundary (together with the convexity condition below).
Explicitly, on the dense open image of Tn
C we have
(5.3)
¯g =
n
X
i,j=1
Gijdyidyj + Gijdφidφj ,
where Gij = ∂yi∂yjG with matrix inverse Gij, and the function
(5.4)
G(y) = Gcan(y) + Gξ(y) + ψ(y)
40
JAMES SPARKS
is required to be strictly convex with ψ(y) ∈H1(C∗) and
Gcan(y)
=
1
2
d
X
a=1
⟨y, va⟩log⟨y, va⟩,
Gξ(y)
=
1
2⟨y, ξ⟩log⟨y, ξ⟩−1
2
 d
X
a=1
⟨y, va⟩
!
log
 d
X
a=1
⟨y, va⟩
!
.
The coordinates (yi, φi) are called symplectic toric coordinates. The yi
are simply the Hamiltonian functions for ∂φi:
yi = ⟨µ, ∂φi⟩= 1
2r2η(∂φi) ,
ω =
n
X
i=1
dyi ∧dφi .
The function G(y) is called the symplectic potential. Setting G(y) = Gcan(y)
gives precisely the K¨ahler metric on C(S) induced via K¨ahler reduction of
the ﬂat metric on Cd. That is, C(S) equipped with the metric given by (5.3)
and G(y) = Gcan(y) is isomorphic to the K¨ahler quotient (Cd, ωﬂat)// ker ˜A
at level zero. The origin of Cd here projects to the singular point {r = 0} in
X. The function Gcan(y) has a certain singular behaviour at the boundary
∂C∗of the polyhedral cone. This is required precisely so that the metric
compactiﬁes to a smooth metric on C(S).
By construction, the K¨ahler
metric ¯g in (5.3) is a cone with respect to r∂r = Pn
i=1 2yi∂yi. On the other
hand, the complex structure in these coordinates is
J =

0
−Gij
Gij
0

,
and one easily checks that J(r∂r) = Pn
i,j=1 2Gijyj∂φi = ξ, with ξ determined
by Gξ(y) in (5.4). Proposition 5.2 extends earlier work of Guillemin [57] and
Abreu [1] from the K¨ahler case to the Sasakian case.
The following topological result is from [67]:
Proposition 5.3. Let S be a toric Sasakian manifold.
Then π1(S) ∼=
ZTn/spanZ{va}, π2(S) ∼= Zd−n.
In particular, S is simply-connected if and only if the vectors {va} that
deﬁne the moment polyhedral cone C∗form a Z-basis of ZTn ∼= Zn. Using
the Hurewicz Isomorphism Theorem and Smale’s Theorem 2.7 then gives:
Corollary 5.4. Let S be a simply-connected toric Sasakian 5-manifold.
Then S is diﬀeomorphic to #k
S2 × S3
where k = d −n.
Finally, we note that an aﬃne toric variety is ℓ-Gorenstein in the sense
of Deﬁnition 1.11 if and only if there is a basis for the torus Tn for which
va = (ℓ, wa) for each a = 1, . . . , d, and wa ∈Zn−1.
In particular, for a
simply-connected toric Sasaki-Einstein manifold the aﬃne toric variety X
will be Gorenstein, and hence there will exist a basis such that va = (1, wa).
SASAKI-EINSTEIN MANIFOLDS
41
Example 5.5. The Sasaki-Einstein manifolds in Theorem 4.8 are toric, and
in fact the proof makes it evident that the corresponding aﬃne toric varieties
are X = Spec C[z1, z2, z3, z4]C∗(a,b,c), where C∗(a, b, c) is the 1-dimensional
subgroup of (C∗)4 speciﬁed by the lattice vector (a, b, −c, −a −b + c). The
fact that the entries in this vector sum to zero is equivalent to X being
Gorenstein.
5.2. Sasaki-Einstein metrics. Proposition 5.2 gives a rather explicit
description of the space of toric Sasakian metrics on the link of an aﬃne toric
singularity. We may then ask which of these are Sasaki-Einstein. In fact a
rather more basic question is for which Reeb vector ﬁelds ξ ∈Int C is there
a Sasaki-Einstein metric.
Notice there was no analogous question in the
approach of section 3: there we had a ﬁxed aﬃne variety, namely a weighted
homogeneous hypersurface singularity, with a ﬁxed choice of holomorphic
Reeb vector ﬁeld ξ−iJ(ξ), namely that associated to the weighted C∗action.
Without any essential loss of generality, we consider simply-connected
Sasakian manifolds. Then we know that the corresponding aﬃne toric va-
riety must be Gorenstein if the cone is to admit a Ricci-ﬂat K¨ahler cone
metric, and hence there is a basis such that va = (1, wa). We assume we
have chosen such a basis.
The key idea in [74] was that an Einstein metric g on S with Ricci
curvature Ricg = 2(n −1)g is a critical point of the Einstein-Hilbert action
(5.5)
I[g] =
Z
S
[Scalg + 2(n −1)(3 −2n)] dµg ,
where dµg is the Riemannian volume form associated to the metric g and
as earlier Scalg denotes the scalar curvature.
We may then restrict this
functional to the space of toric Sasakian metrics. The insight in [74] was
that this functional in fact depends only on the Reeb vector ﬁeld ξ of the
Sasakian structure. Direct calculation gives:
Proposition 5.6. The Einstein-Hilbert action (5.5), restricted to the space
of toric Sasakian metrics on the link of an aﬃne toric Gorenstein singular-
ity, induces a function I : Int C →R given by
(5.6)
I(ξ) = 8n(n −1)(2π)n [⟨e1, ξ⟩−(n −1)] vol(∆(ξ)) .
Here e1 = (1, 0, 0, . . . , 0) and vol(∆(ξ)) denotes the Euclidean volume of the
polytope ∆(ξ) = µ ({r ≤1}).
A toric Sasaki-Einstein metric is a critical point of I deﬁned in (5.6).
Of course C is itself a cone, and one may ﬁrst take the derivative of I
along the Euler vector ﬁeld of this cone. Using the fact that vol(∆(ξ)) is
homogeneous degree −n one easily checks that this derivative is zero if and
only if ⟨e1, ξ⟩= n.
Thus a critical point of I lies on the interior of the
intersection of this plane with C. Call the latter compact convex polytope
P ⊂tn. It follows that the Reeb vector ﬁeld for a Sasaki-Einstein metric is
42
JAMES SPARKS
a critical point of
I |Int P = 8n(n −1)(2π)nvol(∆) .
This is, up to a constant of proportionality, also just the Riemannian volume
of (S, g). If we write ξ = Pn
i=1 ξi∂φi then it is simple to compute
∂vol(∆)
∂ξi
=
n
X
k=1
1
2ξkξk
Z
H(ξ)
yi dσ ,
(5.7)
∂2vol(∆)
∂ξi∂ξj
=
n
X
k=1
2(n + 1)
ξkξk
Z
H(ξ)
yiyj dσ .
(5.8)
Here dσ is the standard measure induced on the (n −1)-polytope H(ξ) =
µ(S) ⊂C∗. Uniqueness and existence of a critical point of I now follows
from a standard convexity argument: vol(∆) is a strictly convex (by (5.8))
positive function on the interior of a compact convex polytope P. Moreover,
vol(∆) diverges to +∞at ∂P. This can be seen rather explicitly from the
formula for the volume of the polytope vol(∆), but more conceptually for
ξ ∈∂C the vector ﬁeld ξ in fact vanishes somewhere on C(S). Speciﬁcally,
the bounding facets of C correspond to the generating rays of C∗under the
duality map between cones; ξ being in a bounding facet of C implies that
the corresponding vector ﬁeld then vanishes on the inverse image, under
the moment map, of the dual generating ray of C∗. It follows from these
comments that I must have precisely one critical point in the interior of P,
and we have thus proven:
Theorem 5.7. There exists a unique Reeb vector ﬁeld ξ ∈Int C for which the
toric Sasakian structure on the link of an aﬃne toric Gorenstein singularity
can be Sasaki-Einstein.
Having ﬁxed the Reeb vector ﬁeld, the problem of ﬁnding a Sasaki-
Einstein metric now reduces to deforming the transverse K¨ahler metric to a
transverse K¨ahler-Einstein metric. As in the regular and quasi-regular cases,
this is a Monge-Amp`ere problem. To analyze this it is more convenient to
introduce complex coordinates. Recall that the complex torus Tn
C is a dense
open subset of C(S). Introducing log complex coordinates zi = xi + iφi on
Tn
C, the K¨ahler structure is
ω = 2i∂¯∂F ,
¯g =
n
X
i,j=1
Fijdxidxj + Fijdφidφj .
Here the K¨ahler potential is F(x) = 1
4r2 and Fij = ∂xi∂xjF. This is related
to the symplectic potential G by Legendre transform
F(x) =
 n
X
i=1
yi∂yiG −G
!
(y = ∂xF) .
SASAKI-EINSTEIN MANIFOLDS
43
Having ﬁxed the holomorphic structure on C(S) (this being determined
uniquely up to equivariant biholomorphism by C∗) and ﬁxing the Reeb vector
ﬁeld to be the unique critical point of I, we may set ψ = 0 in (5.4) to obtain
an explicit toric Sasakian metric g0 that is a critical point of I. This is our
background metric. We are then in the situation of Proposition 1.4: any
other Sasakian metric with the same holomorphic structure on the cone and
same Reeb vector ﬁeld is related to this metric via a smooth basic function
φ ∈C∞
B (S). Thus, if g is a Sasaki-Einstein metric with this property then
ωT −ωT
0 = i∂B ¯∂Bφ ,
where ωT
0 and ωT are the transverse K¨ahler forms associated to g0 and g,
respectively. The holomorphic volume form on C(S) is [74]
(5.9)
Ω= ex1+iφ1 (dx1 + idφ1) ∧· · · ∧(dxn + idφn) ,
and the critical point condition ⟨e1, ξ⟩= n is equivalent to LξΩ= inΩ. Thus
using Proposition 1.10 and the transverse ∂¯∂lemma again we may also write
(5.10)
ρT
0 −2nωT
0 = i∂B ¯∂Bf ,
with f ∈C∞
B (S) smooth and basic.
Then Proposition 2.8 goes through
in exactly the same way in the transverse sense, with resulting transverse
Monge-Amp`ere equation
(5.11)
det

gT
0 i¯j +
∂2φ
∂zi∂¯zj

det gT
0 i¯j
= ef−2nφ ,
where now z1, . . . , zn−1 are local complex coordinates on the leaf space of
the Reeb foliation Fξ.
This problem was recently studied in detail in [48]. In fact the Monge-
Amp`ere problem is almost identical to the case of toric K¨ahler-Einstein
manifolds studied in [108]. The moment polytope in the latter case is es-
sentially replaced by the polytope H(ξ) in the Sasakian case. The continuity
method is used to prove existence, as in section 3.3, and crucially the work of
[43] on extending Yau’s estimates [110] to transverse Monge-Amp`ere equa-
tions is appealed to to show that the C0 estimate for the basic function φ
is suﬃcient to solve the equation. Thus the main step is to prove the C0
estimate for φ, and this closely follows the proof in the K¨ahler-Einstein case
[108]. The result of [48, 35] is the following:
Theorem 5.8. There exists a unique toric Sasaki-Einstein metric on the
link of any aﬃne toric Gorenstein singularity.
Here uniqueness was proven in [35], and is understood up to automor-
phisms of the transverse holomorphic structure.
Thus the existence and
uniqueness problem for toric Sasaki-Einstein manifolds is completely solved.
We note that in [35] the authors stated this theorem with the weaker require-
ment that the aﬃne toric singularity is ℓ-Gorenstein. For ℓ> 1 the links of
such singularities will not be simply-connected, although the converse is not
44
JAMES SPARKS
true. However, more importantly the existence of a Killing spinor implies
the Gorenstein condition, as discussed in section 1.6, which is why we have
presented Theorem 5.8 this way. If one does not care for the existence of
a Killing spinor, one can weaken the Gorenstein condition to Q-Gorenstein
(ℓ-Gorenstein for some ℓ).
Combining Theorem 5.8 with the topological result of Corollory 5.4 leads
to:
Corollary 5.9. There exist inﬁnitely many toric Sasaki-Einstein structures
on #k
S2 × S3
, for every k ≥1.
In fact we have now done enough to see that the explicit metrics in
Theorem 4.8 are all of the toric Sasaki-Einstein metrics on S2 × S3.
Example 5.10. We comment on two particularly interesting examples. The
Sasaki-Einstein structure on S2 × S3 with p = 2, q = 1 in Theorem 4.1 has
corresponding aﬃne variety X = SpecC[z1, z2, z3, z4]C∗(2,2,−1,−3) [71]. Using
standard toric geometry methods it is straightforward to see that X \ {o} is
the total space of the canonical line bundle over the 1-point blow up of CP2,
minus the zero section. Equivalently, X is obtained from this canonical line
bundle by contracting the zero section. The latter is a Fano surface which
doesn’t admit a K¨ahler-Einstein metric, as discussed in section 2.4. It is
equivalent to say that the canonical choice of holomorphic Reeb vector ﬁeld
ξ −iJ(ξ) that rotates the C∗ﬁbre over the del Pezzo surface cannot be the
Reeb vector ﬁeld for a Sasaki-Einstein metric. Indeed, in this example one
can easily compute the function I in Proposition 5.6 and show that this
choice of ξ is indeed not a critical point.
Instead the critical ξ gives an
irregular Sasaki-Einstein structure of rank 2 [74].
In the latter case this irregular Sasaki-Einstein structure associated to
the 1-point blow-up of CP2 is completely explicit. For the 2-point blow-up
there is no known explicit metric, but Theorem 5.8 implies there exists a
unique toric Sasaki-Einstein metric on the total space of the principal U(1)
bundle associated to the canonical line bundle over the surface. In [74] the
critical Reeb vector ﬁeld was computed explicitly, showing that this is again
irregular of rank 2.
Finally, although Theorem 5.8 settles the existence and uniqueness of
toric Sasaki-Einstein manifolds in general, we point out that prior to this
result van Coevering [105] proved the existence of inﬁnite families of dis-
tinct toric quasi-regular Sasaki-Einstein structures on #k(S2 ×S3), for each
odd k > 1, using a completely diﬀerent method. He ﬁnds certain quasi-
regular toric Sasakian submanifolds of 3-Sasakian manifolds obtained via
the quotient construction mentioned in section 1.5, and then applies an
orbifold generalization of a result of Batyrev-Selivanova [8] to deform the
corresponding K¨ahler orbifold to a K¨ahler-Einstein orbifold. Thus, although
3-Sasakian geometry plays a role in this construction, the Sasaki-Einstein
metrics are not induced from the 3-Sasakian structure.
SASAKI-EINSTEIN MANIFOLDS
