---
doc_id: arxiv-1004.2461v2
doc_title: "Sasaki-Einstein Manifolds"
section_id: sec-000-1-sasakian-geometry
section_title: "Sasakian geometry"
section_number: 1
pages: 3-16
source_pdf: 1004.2461v2.pdf
source_sha256: 102fe1d693aa6c10
toc_source: outline
doc_brief: "Sasaki-Einstein Manifolds — 9 sections: Front matter; Sasakian geometry; Regular Sasaki-Einstein manifolds"
---
Einstein manifolds; section 3 describes the construction of quasi-regular
Sasaki-Einstein structures, focusing in particular on links of weighted homo-
geneous hypersurface singularities; in section 4 we describe what is known
about explicit constructions of Sasaki-Einstein manifolds; section 5 covers
toric Sasakian geometry and the classiﬁcation of toric Sasaki-Einstein man-
ifolds; section 6 describes obstructions; and section 7 concludes with some
open problems.
Acknowledgements. I would like to thank Charles Boyer for comments
on the ﬁrst version of this article.
1. Sasakian geometry
1.1. Sasakian basics. We begin with an introduction to Sasakian ge-
ometry. Many of the results here are elementary and follow almost imme-
diately from the deﬁnitions. The reader is referred to [14, 48, 75] or the
recent monograph [21] for detailed proofs.
Deﬁnition 1.1. A compact Riemannian manifold (S, g) is Sasakian if and
only if its metric cone
C(S) = R>0 × S, ¯g = dr2 + r2g

is K¨ahler.
It follows that S has odd dimension 2n−1, where n denotes the complex
dimension of the K¨ahler cone. Notice that the Sasakian manifold (S, g) is
naturally isometrically embedded into the cone via the inclusion S = {r =
1} = {1} × S ⊂C(S). We shall often regard S as embedded into C(S) this
way. There is also a canonical projection p : C(S) →S which forgets the r
coordinate. Being K¨ahler, the cone (C(S), ¯g) is equipped with an integrable
complex structure J and a K¨ahler 2-form ω, both of which are parallel
with respect to the Levi-Civita connection ¯∇of ¯g. The K¨ahler structure of
(C(S), ¯g), combined with its cone structure, induces the Sasakian structure
on S = {1} × S ⊂C(S).
The following equations are useful in proving many of the formulae that
follow:
¯∇r∂r (r∂r) = r∂r ,
¯∇r∂rX = ¯∇X (r∂r) = X ,
(1.1)
¯∇XY = ∇XY −g(X, Y )r∂r .
Here X and Y denote vector ﬁelds on S, appropriately interpreted also as
vector ﬁelds on C(S), and ∇is the Levi-Civita connection of g, .
The canonical vector ﬁeld r∂r is known as the homothetic or Euler vector
ﬁeld. Using the relations (1.1), together with the fact that J is parallel,
¯∇J = 0, one easily shows that r∂r is real holomorphic, Lr∂rJ = 0. It is then
natural to deﬁne the characteristic vector ﬁeld
(1.2)
ξ = J (r∂r) .
4
JAMES SPARKS
Again, elementary calculations show that ξ is real holomorphic and also
Killing, Lξ¯g = 0. Moreover, ξ is clearly tangent to surfaces of constant r
and has square length ¯g(ξ, ξ) = r2.
We may similarly deﬁne the 1-form
(1.3)
η = dc log r = i(¯∂−∂) log r ,
where as usual dc = J ◦d denotes the composition of exterior derivative with
the action of J on 1-forms, and ∂, ¯∂are the usual Dolbeault operators, with
d = ∂+ ¯∂. It follows straightforwardly from the deﬁnition that
(1.4)
η(ξ) = 1,
iξdη = 0 .
Here we have introduced the interior contraction: if α is a (p + 1)-form
and X a vector ﬁeld then iXα is the p-form deﬁned via iXα(X1, . . . , Xp) =
α(X, X1, . . . , Xp). Moreover, it is also clear that
(1.5)
η(X) = 1
r2 ¯g (J(r∂r), X) = 1
r2 ¯g(ξ, X) .
Using this last formula one can show that the K¨ahler 2-form on C(S) is
(1.6)
ω = 1
2d(r2η) = 1
2i∂¯∂r2 .
The function 1
2r2 is hence a global K¨ahler potential for the cone metric.
The 1-form η restricts to a 1-form η |S on S ⊂C(S). One checks from
Lr∂rη = 0 that in fact η = p∗(η |S). In a standard abuse of notation, we shall
then not distinguish between the 1-form η on the cone and its restriction
to the Sasakian manifold η |S. Similar remarks apply to the Reeb vector
ﬁeld ξ: by the above comments this is tangent to S, where it deﬁnes a unit
length Killing vector ﬁeld, so g(ξ, ξ) = 1 and Lξg = 0. Notice from (1.5)
that η(X) = g(ξ, X) holds for all vector ﬁelds X on S.
Since the K¨ahler 2-form ω is in particular symplectic, it follows from
(1.6) that the top degree form η ∧(dη)n−1 on S is nowhere zero; that is,
it is a volume form on S. By deﬁnition, this makes η a contact 1-form on
S. Indeed, the open symplectic manifold
C(S) = R>0 × S, ω = 1
2d(r2η)

is called the symplectization of the contact manifold (S, η). The relations
η(ξ) = 1, iξdη = 0 from (1.4) imply that ξ is the unique Reeb vector ﬁeld
for this contact structure. We shall hence also refer to ξ as the Reeb vector
ﬁeld of the Sasakian structure.
The contact subbundle D ⊂TS is deﬁned as D = ker η. The tangent
bundle of S then splits as
(1.7)
TS = D ⊕Lξ ,
where Lξ denotes the line tangent to ξ. This splitting is easily seen to be
orthogonal with respect to the Sasakian metric g.
SASAKI-EINSTEIN MANIFOLDS
5
Next deﬁne a section Φ of End(TS) via Φ |D= J |D, Φ |Lξ= 0. Using
J2 = −1 and that the cone metric ¯g is Hermitian one shows that
Φ2
=
−1 + η ⊗ξ ,
(1.8)
g (Φ(X), Φ(Y ))
=
g(X, Y ) −η(X)η(Y ) ,
(1.9)
where X, Y are any vector ﬁelds on S. In fact a triple (η, ξ, Φ), with η a
contact 1-form with Reeb vector ﬁeld ξ and Φ a section of End(TS) satisfying
(1.8), is known as an almost contact structure. This implies that (D, JD ≡
Φ |D) deﬁnes an almost CR structure. Of course, this has been induced by
embedding S as a real hypersurface {r = 1} in a complex manifold, so this
almost CR structure is of hypersurface type (the bundle D has rank one less
than that of TS) and is also integrable. The Levi form may be taken to be
1
2i¯∂∂r2, which is the K¨ahler form of the cone (1.6). Since this is positive,
by deﬁnition we have a strictly pseudo-convex CR structure. The second
equation (1.9) then says that g |D is a Hermitian metric on D. Indeed, an
almost contact structure (η, ξ, Φ) together with a metric g satisfying (1.9)
is known as a metric contact structure. Sasakian manifolds are thus special
types of metric contact structures, which is how Sasaki originally introduced
them [91]. Since
g(X, Y ) = 1
2dη(X, Φ(Y )) + η(X)η(Y ) ,
we see that 1
2dη |D is the fundamental 2-form associated to g |D. The contact
subbundle D is symplectic with respect to this 2-form.
The tensor Φ may also be deﬁned via
Φ(X) = ∇Xξ .
This follows from the last equation in (1.1), together with the calculation
¯∇Xξ = ¯∇X (J (r∂r)) = J(X). Then a further calculation gives
(1.10)
(∇XΦ) Y = g(ξ, Y )X −g(X, Y )ξ ,
where X and Y are any vector ﬁelds on S. This leads to the following equiv-
alent deﬁnitions of a Sasakian manifold [14], the ﬁrst of which is perhaps
the closest to the original deﬁnition of Sasaki [91].
Proposition 1.2. Let (S, g) be a Riemannian manifold, with ∇the Levi-
Civita connection of g and R(X, Y ) the Riemann curvature tensor. Then
the following are equivalent:
(1) There exists a Killing vector ﬁeld ξ of unit length so that the tensor
ﬁeld Φ(X) = ∇Xξ satisﬁes (1.10) for any pair of vector ﬁelds X,
Y on S.
(2) There exists a Killing vector ﬁeld ξ of unit length so that the Rie-
mann curvature satisﬁes
R(X, ξ)Y = g(ξ, Y )X −g(X, Y )ξ ,
for any pair of vector ﬁelds X, Y on S.
6
JAMES SPARKS
(3) The metric cone (C(S), ¯g) = (R>0 ×S, dr2 +r2g) over S is K¨ahler.
The equivalence of (1) and (2) follows from an elementary calculation
relating (∇XΦ)Y to R(X, ξ)Y . We have already sketched the proof that
(3) implies (1). To show that (1) implies (3) one deﬁnes an almost complex
structure J on C(S) via
J (r∂r) = ξ ,
J(X) = Φ(X) −η(X)r∂r ,
where X is a vector ﬁeld on S, appropriately interpreted as a vector ﬁeld
on C(S), and η(X) = g(ξ, X). It is then straightforward to check from the
deﬁnitions that the cone is indeed K¨ahler.
We may think of a Sasakian manifold as the collection S = (S, g, η, ξ, Φ).
As mentioned, this is a special type of metric contact structure.
1.2. The Reeb foliation. The Reeb vector ﬁeld ξ has unit length on
(S, g) and in particular is nowhere zero. Its integral curves are geodesics,
and the corresponding foliation Fξ is called the Reeb foliation. Notice that,
due to the orthogonal splitting (1.7), the contact subbundle D is the normal
bundle to Fξ.
The leaf space is clearly identical to that of the complex
vector ﬁeld ξ −iJ(ξ) = ξ +ir∂r on the cone C(S). Since this complex vector
ﬁeld is holomorphic, the Reeb foliation thus naturally inherits a transverse
holomorphic structure. In fact the leaf space also inherits a K¨ahler metric,
giving rise to a transversely K¨ahler foliation, as we now describe.
Introduce a foliation chart {Uα} on S, where each Uα is of the form
Uα = I×Vα with I ⊂R an open interval and Vα ⊂Cn−1 open. We may intro-
duce coordinates (x, z1, . . . , zn−1) on Uα, where ξ = ∂x and z1, . . . , zn−1 are
complex coordinates on Vα. The fact that the cone is complex implies that
the transition functions between the Vα are holomorphic. More precisely, if
Uβ has corresponding coordinates (y, w1, . . . , wn−1), with Uα ∩Uβ̸ = ∅, then
∂zi
∂¯
wj
= 0 ,
∂zi
∂y = 0 .
Recall that the contact subbundle D is equipped with the almost complex
structure JD, so that on D ⊗C we may deﬁne the ±i eigenspaces of JD as
the (1, 0) and (0, 1) vectors, respectively. Then in the above foliation chart
Uα, (D ⊗C)(1,0) is spanned by
∂zi −η (∂zi) ξ .
Since ξ is a Killing vector ﬁeld, and so preserves the metric g, it follows
that g |D gives a well-deﬁned Hermitian metric gT
α on the patch Vα by
restricting to a slice {x = constant}. Moreover, (1.4) implies that
dη
∂zi −η (∂zi) ξ, ∂¯zj −η
∂¯zj

ξ

= dη
∂zi, ∂¯zj

.
The fundamental 2-form ωT
α for the Hermtian metric gT
α in the patch Vα is
hence equal to the restriction of 1
2dη to a slice {x = constant}. Thus ωT
α
SASAKI-EINSTEIN MANIFOLDS
7
is closed, and the transverse metric gT
α is K¨ahler. Indeed, in the chart Uα
notice that we may write
η = dx + i
n−1
X
i=1
∂ziKαdzi −i
n−1
X
i=1
∂¯ziKαd¯zi ,
where Kα is a function on Uα with ∂xKα = 0. The local function Kα is
a K¨ahler potential for the transverse K¨ahler structure in the chart Uα, as
observed in [56]. Such a structure is called a transversely K¨ahler foliation.
We denote the collection of transverse metrics by gT = {gT
α }. Although gT
so deﬁned is really a collection of metrics in each coordinate chart, notice
that we may identify it with the global tensor ﬁeld on S deﬁned via
gT (X, Y ) = 1
2dη(X, Φ(Y )) .
That is, the restriction of gT to a slice {x = constant} in the patch Uα
is equal to gT
α . Similarly, the transverse K¨ahler form ωT may be deﬁned
globally as 1
2dη.
The basic forms and basic cohomology of the Reeb foliation Fξ play an
important role (for further background, the reader might consult [104]):
Deﬁnition 1.3. A p-form α on S is called basic if
iξα = 0 ,
Lξα = 0 .
We denote by Λp
B the sheaf of germs of basic p-forms and Ωp
B the set of
global sections of Λp
B.
If α is a basic form then it is easy to see that dα is also basic.
We
may thus deﬁne dB = d |Ω∗
B, so that dB : Ωp
B →Ωp+1
B
. The corresponding
complex (Ω∗
B, dB) is called the basic de Rham complex, and its cohomology
H∗
B(Fξ) the basic cohomology.
Let Uα and Uβ be coordinate patches as above, with coordinates adapted
to the Reeb foliation (x, z1, . . . , zn−1) and (y, w1, . . . , wn−1), respectively.
Then a form of Hodge type (p, q) on Uα
α = αi1···ip¯j1···¯jqdzi1 ∧· · · ∧dzip ∧d¯z¯j1 ∧· · · ∧d¯z¯jq ,
is also of type (p, q) with respect to the wi coordinates on Uβ. Moreover,
if α is basic then αi1···ip¯j1···¯jq is independent of x. There are hence globally
well-deﬁned Dolbeault operators
∂B
:
Ωp,q
B →Ωp+1,q
B
,
¯∂B
:
Ωp,q
B →Ωp,q+1
B
.
Both are nilpotent of degree 2, so that one can deﬁne the basic Dolbeault
complex (Ωp,∗, ¯∂B) and corresponding cohomology groups Hp,∗
B (Fξ). These
invariants of the Reeb foliation are important invariants of the Sasakian
manifold. Clearly dB = ∂B + ¯∂B, and we may similarly deﬁne the operator
dc
B = i(¯∂B −∂B).
8
JAMES SPARKS
In each local leaf space Vα we may deﬁne the Ricci forms as ρT
α =
−i∂¯∂log det gT
α . These are the (1, 1)-forms associated to the Ricci tensors
RicT
α of gT
α via the complex structure, in the usual way. Via pull-back to
Uα under the projection Uα →Vα that identiﬁes points on the same Reeb
orbit, one sees that these patch together to give global tensors ρT and RicT
on S, just as was the case for the transverse K¨ahler form and metric. In
particular, the transverse Ricci form ρT is a global basic 2-form of Hodge
type (1, 1) which is closed under dB. The corresponding basic cohomology
class [ρT /2π] is denoted by cB
1 (Fξ) ∈H1,1
B (Fξ), or simply cB
1 , and is called
the basic ﬁrst Chern class of Fξ. Again, this is an important invariant of
the Sasakian structure. We say that cB
1 > 0 or cB
1 < 0 if cB
1 or −cB
1 is
represented by a transverse K¨ahler form, respectively.
In particular, the
Sasakian structure will be called transverse Fano if cB
1 > 0.
Thus far we have considered a ﬁxed Sasakian manifold S = (S, g, η, ξ, Φ).
It will be important later to understand how one can deform such a structure
to another Sasakian structure on the same manifold S. Since a Sasakian
manifold and its corresponding K¨ahler cone have several geometric struc-
tures, one can ﬁx some of these whilst deforming others.
An important
class of such deformations, which are analogous to deformations in K¨ahler
geometry, is summarized by the following result:
Proposition 1.4. Fix a Sasakian manifold S = (S, g, η, ξ, Φ). Then any
other Sasakian structure on S with the same Reeb vector ﬁeld ξ, the same
holomorphic structure on the cone C(S) = R>0 × S, and the same trans-
versely holomorphic structure of the Reeb foliation Fξ is related to the orig-
inal structure via the deformed contact form η′ = η + dc
Bφ, where φ is a
smooth basic function that is suﬃciently small.
Proof. The proof is straightforward. We ﬁx the holomorphic structure
on the cone, but replace r by r′ = r exp φ, where 1
2 (r′)2 will be the new
global K¨ahler potential for the cone metric. Since J and ξ are held ﬁxed,
from (1.2) we have r′∂r′ = r∂r, which implies that φ is a function on S. The
new metric on C(S) will be ¯g′(X, Y ) = ω′(X, JY ) where ω′ = 1
2i∂¯∂r′2. Since
r∂r is holomorphic, it is clear that ¯g′ is homogeneous degree 2. Moreover,
one easily checks that the necessary condition Lξr′ = 0, which means that
φ is basic, implies that ¯g′ is also a cone. Then
η′ = dc log r′ = η + dc
Bφ .
For small enough ϕ, η′∧(dη′)n−1 is still a volume form on S′ = {r′ = 1} ∼= S,
or in other words ω′ is still non-degenerate on the cone, and similarly ¯g′ will
be a non-degenerate metric. Thus we have deﬁned a new K¨ahler cone, and
hence new Sasakian structure.
This deformation is precisely a deformation of the transverse K¨ahler
metric, holding ﬁxed its basic cohomology class in H1,1
B (Fξ). Indeed, clearly
ω′T = ωT + 1
2dBdc
Bφ .
SASAKI-EINSTEIN MANIFOLDS
9
In fact the converse is also true by the transverse ∂¯∂lemma proven in [43],
which is thus an equivalent way to characterize these transverse K¨ahler
deformations.
Notice that the basic ﬁrst Chern class cB
1 (Fξ) is invariant
under such deformations, although the contact subbundle D will change.
□
Later we shall also consider deforming the Reeb vector ﬁeld ξ whilst
holding the holomorphic structure of the cone ﬁxed.
1.3. Regularity. There is a classiﬁcation of Sasakian manifolds ac-
cording to the global properties of the Reeb foliation Fξ. If the orbits of
the Reeb vector ﬁeld ξ are all closed, and hence circles, then ξ integrates
to an isometric U(1) action on (S, g). Since ξ is nowhere zero this action is
locally free; that is, the isotropy group of every point in S is ﬁnite. If the
U(1) action is in fact free then the Sasakian structure is said to be regular.
Otherwise, it is said to be quasi-regular. If the orbits of ξ are not all closed
the Sasakian structure is said to be irregular. In this case the closure of the
1-parameter subgroup of the isometry group of (S, g) is isomorphic to a torus
Tk, for some positive integer k called the rank of the Sasakian structure. In
particular, irregular Sasakian manifolds have at least a T2 isometry.
In the regular or quasi-regular case, the leaf space Z = S/Fξ = S/U(1)
has the structure of a compact manifold or orbifold, respectively. In the
latter case the orbifold singularities of Z descend from the points in S with
non-trivial isotropy subgroups. Notice that, being ﬁnite subgroups of U(1),
these will all be isomorphic to cyclic groups. The transverse K¨ahler structure
described above then pushes down to a K¨ahler structure on Z, so that Z is
a compact complex manifold or orbifold equipped with a K¨ahler metric h.
Digression on orbifolds. The reader will not need to know much about
orbifolds in order to follow this article.
However, we brieﬂy digress here
to sketch some basics, referring to [14] or [21] for a much more detailed
account in the current context.
Just as a manifold M is a topological space that is locally modelled on
Rk, so an orbifold is a topological space locally modelled on Rk/Γ, where Γ
is a ﬁnite group of diﬀeomorphisms. The local Euclidean charts {Ui, ϕi} of a
manifold are replaced with local uniformizing systems { ˜Ui, Γi, ϕi}. Here ˜Ui
is an open subset of Rk containing the origin; Γi is, without loss of generality,
a ﬁnite subgroup of O(k) acting eﬀectively on Rk; and ϕi : ˜Ui →Ui is a
continuous map onto the open set Ui ⊂M such that ϕi ◦γ = ϕi for all
γ ∈Γi and the induced map ˜Ui/Γi →Ui is a homeomorphism. These charts
are then glued together in an appropriate way. The groups Γi are called
the local uniformizing groups.
The least common multiple of the orders
of the local uniformizing groups Γi, when it is deﬁned, is called the order
of M and denoted ord(M). In particular, M is a manifold if and only if
ord(M) = 1. One can similarly deﬁne complex orbifolds, where one may
take the Γi ⊂U(k) acting on Ck.
10
JAMES SPARKS
If x ∈M is point and p = ϕ−1
i (x) then the conjugacy class of the isotropy
subgroup Γp ⊂Γi depends only on x, not on the chart ˜Ui. One denotes this
Γx, so that the non-singular points of M are those for which Γx is trivial.
The set of such points is dense in M. In the case at hand, where M is
realized as the leaf space Z of a quasi-regular Reeb foliation, Γx is the same
as the leaf holonomy group of the leaf x.
For orbifolds the notion of ﬁbre bundle is modiﬁed to that of a ﬁbre
orbibundle. These consist of bundles over the local uniformizing neighbour-
hoods ˜Ui that patch together in an appropriate way. In particular, part of
the data specifying an orbibundle with structure group G are group homo-
morphisms hi ∈Hom(Γi, G). The local uniformizing systems of an orbifold
are glued together with the property that if φji : ˜Ui →˜Uj is a diﬀeomor-
phism into its image then for each γi ∈Γi there is a unique γj ∈Γj such that
φji ◦γi = γj ◦φji. The patching condition is then that if Bi is a ﬁbre bundle
over ˜Ui there should exist a corresponding bundle map φ∗
ij : Bj |φji( ˜Ui)→Bi
such that hi(γi) ◦φ∗
ij = φ∗
ij ◦hj(γj). Of course, by choosing an appropriate
reﬁnement of the cover we may assume that Bi = ˜Ui×F where F is the ﬁbre
on which G acts. The total space is then itself an orbifold in which the Bi
may form the local uniformizing neighbourhoods. The group Γi acts on Bi
by sending (pi, f) ∈˜Ui × F to (γ−1pi, fhi(γ)), where γ ∈Γi. Thus the local
uniformizing groups of the total space may be taken to be subgroups of the
Γi. In particular, when F = G is a Lie group so that we have a principal
G orbibundle, then the image hi(Γi) acts freely on the ﬁbre. Thus provided
the group homomorphisms hi inject into the structure group G, the total
space will in fact be a smooth manifold. This will be important in what
follows.
The ﬁnal orbinotion we need is that of orbifold cohomology, introduced
by Haeﬂiger [58]. One may deﬁne the orbibundle P of orthonormal frames
over a Riemannian orbifold (M, g) in the usual way.
This is a principal
O(n) orbibundle, and the discussion in the previous paragraph implies that
the total space P is in fact a smooth manifold. One can then introduce
the classifying space BM of the orbifold in an obvious way by deﬁning
BM = (EO(n)×P)/O(n), where EO(n) denotes the universal O(n) bundle
and the action of O(n) is diagonal. One then deﬁnes the orbifold homology,
cohomology and homotopy groups as those of BM, respectively. In particu-
lar, the orbifold cohomology groups are denoted H∗
orb(M, Z) = H∗(BM, Z),
and these reduce to the usual cohomology groups of M when M is a man-
ifold. The projection BM →M has generic ﬁbre the contractible space
EO(n), and this then induces an isomorphism H∗
orb(M, R) →H∗(M, R).
Typically integral classes map to rational classes under the natural map
H∗
orb(M, Z) →H∗
orb(M, R) ∼
→H∗(M, R).
Returning to Sasakian geometry, in the regular or quasi-regular case
the leaf space Z = S/Fξ = S/U(1) is a manifold or orbifold, respectively.
SASAKI-EINSTEIN MANIFOLDS
11
The Gysin sequence for the corresponding U(1) (orbi)bundle then implies
that the projection map π : S →Z gives rise to a ring isomorphism π∗:
H∗(Z, R) ∼= H∗
B(Fξ), thus relating the cohomology of the leaf space Z to
the basic cohomology of the foliation.
We may now state the following result [15]:
Theorem 1.5. Let S be a compact regular or quasi-regular Sasakian man-
ifold. Then the space of leaves of the Reeb foliation Fξ is a compact K¨ahler
manifold or orbifold (Z, h, ωZ, JZ), respectively. The corresponding projec-
tion
π : (S, g) →(Z, h) ,
is a (orbifold) Riemannian submersion, with ﬁbres being totally geodesic
circles. Moreover, the cohomology class [ωZ] is proportional to an integral
class in the (orbifold) cohomology group H2
orb(Z, Z).
In either the regular or quasi-regular case, ωZ is a closed 2-form on
Z which thus deﬁnes a cohomology class [ωZ] ∈H2(Z, R).
In the reg-
ular case, the projection π deﬁnes a principal U(1) bundle, and ωZ is
proportional to the curvature 2-form of a unitary connection on this bun-
dle. Thus [ωZ] is proportional to a class in the image of the natural map
H2(Z, Z) →H2(Z, R), since the curvature represents 2πc1 where c1 denotes
the ﬁrst Chern class of the principal U(1) bundle. In the quasi-regular case,
the projection π is instead a principal U(1) orbibundle, with ωZ again pro-
portional to a curvature 2-form. The orbifold cohomology group H2
orb(Z, Z)
classiﬁes isomorphism classes of principal U(1) orbibundles over an orbifold
Z, just as in the regular manifold case the ﬁrst Chern class in H2(Z, Z)
classiﬁes principal U(1) bundles. The K¨ahler form ωZ then deﬁnes a coho-
mology class [ωZ] ∈H2(Z, R) which is proportional to a class in the image
of the natural map H2
orb(Z, Z) →H2
orb(Z, R) →H2(Z, R).
A K¨ahler manifold or orbifold whose K¨ahler class is proportional to an
integral cohomology class in this way is called a Hodge orbifold. There is
no restriction on this constant of proportionality in Sasakian geometry: it
may be changed via the D-homothetic transformation deﬁned in the next
section.
The converse is also true [15]:
Theorem 1.6. Let (Z, h) be a compact Hodge orbifold. Let π : S →Z be a
principal U(1) orbibundle over Z whose ﬁrst Chern class is an integral class
deﬁned by [ωZ], and let η be a 1-form on S with dη = 2π∗ωZ (η is then
proportional to a connection 1-form). Then (S, π∗h + η ⊗η) is a Sasakian
orbifold. Furthermore, if all the local uniformizing groups inject into the
structure group U(1) (the hi ∈Hom(Γi, U(1)) are all injective), then the
total space S is a smooth manifold.
We close this subsection by noting that
(1.11)
iξω = −1
2dr2 ,
12
JAMES SPARKS
where recall that ω is the K¨ahler form on the cone (C(S), ¯g). Thus 1
2r2
is precisely the Hamiltonian function for the Reeb vector ﬁeld ξ. In the
regular/quasi-regular case the K¨ahler manifold/orbifold (Z, h, ωZ, JZ) may
then be viewed as the K¨ahler reduction of the K¨ahler cone with respect to
the corresponding Reeb U(1) action.
1.4. The Einstein condition. We begin with the following more gen-
eral deﬁnition:
Deﬁnition 1.7. A Sasakian manifold S = (S, g, η, ξ, Φ) is said to be η-
Sasaki-Einstein if there are constants λ and ν such that
Ricg = λg + νη ⊗η .
An important fact is that λ+ν = 2(n−1). This follows from the second
condition in Proposition 1.2, which implies that for a Sasakian manifold
Ricg(ξ, ξ) = 2(n −1). In particular, Sasaki-Einstein manifolds, with ν = 0,
necessarily have λ = 2(n −1).
Deﬁnition 1.8. A Sasaki-Einstein manifold is a Sasakian manifold (S, g)
with Ricg = 2(n −1)g.
It is easy to see that the η-Sasaki-Einstein condition is equivalent to
the transverse K¨ahler metric being Einstein, so that RicT = κgT for some
constant κ. To see the equivalence one notes that
(1.12)
Ricg( ˜X, ˜Y ) = RicT (X, Y ) −2gT (X, Y ) ,
where X, Y are vector ﬁelds on the local leaf spaces {Vα} and ˜X, ˜Y are lifts
to D. Then RicT = κgT together with (1.12) implies that
Ricg = (κ −2)g + (2n −κ)η ⊗η .
Given a Sasakian manifold S one can check that for a constant a > 0
the rescaling
(1.13)
g′ = ag + (a2 −a)η ⊗η ,
η′ = aη ,
ξ′ = 1
aξ ,
Φ′ = Φ ,
gives a Sasakian manifold (S, g′, η′, ξ′, Φ′) with the same holomorphic struc-
ture on C(S), but with r′ = ra. This is known as a D-homothetic trans-
formation [97]. Using the above formulae, together with the fact that the
Ricci tensor is invariant under scaling the metric by a positive constant,
it is then straightforward to show that if S = (S, g, η, ξ, Φ) is η-Sasaki-
Einstein with constant λ > −2, then a D-homothetic transformation with
a = (λ + 2)/2n gives a Sasaki-Einstein manifold. Thus any Sasakian struc-
ture which is transversely K¨ahler-Einstein with κ > 0 may be transformed
via this scaling to a Sasaki-Einstein structure.
The Sasaki-Einstein case may be summarized by the following:
Proposition 1.9. Let (S, g) be a Sasakian manifold of dimension 2n −1.
Then the following are equivalent
SASAKI-EINSTEIN MANIFOLDS
13
(1) (S, g) is Sasaki-Einstein with Ricg = 2(n −1)g.
(2) The K¨ahler cone (C(S), ¯g) is Ricci-ﬂat, Ric¯g = 0.
(3) The transverse K¨ahler structure to the Reeb foliation Fξ is K¨ahler-
Einstein with RicT = 2ngT .
It immediately follows that the restricted holonomy group Hol0(¯g) ⊂
SU(n). Notice that a Sasaki-Einstein 3-manifold has a universal covering
space which is isometric to the standard round sphere, so the ﬁrst interesting
dimension is n = 3, or equivalently real dimension dim S = 5.
Since ρT represents 2πcB
1 (Fξ) ∈H1,1
B (Fξ), clearly a necessary condi-
tion for a Sasakian manifold to admit a transverse K¨ahler deformation to
a Sasaki-Einstein structure, in the sense of Proposition 1.4, is that cB
1 =
cB
1 (Fξ) > 0. Indeed, we have the following result, formalized in [48]:
Proposition 1.10. The following necessary conditions for a Sasakian man-
ifold S to admit a deformation of the transverse K¨ahler structure to a Sasaki-
Einstein metric are equivalent:
(1) cB
1 = a[dη] ∈H1,1
B (Fξ) for some positive constant a.
(2) cB
1 > 0 and c1(D) = 0 ∈H2(S, R).
(3) For some positive integer ℓ> 0, the ℓth power of the canonical line
bundle Kℓ
C(S) admits a nowhere vanishing holomorphic section Ω
with LξΩ= inΩ.
As described in [106], the space X = C(S)∪{r = 0}, obtained by adding
the cone point at {r = 0} to C(S) ∼= R>0 × S, can be made into a complex
analytic space in a unique way. In fact it is simple to see that X is Stein,
and the point o = {r = 0} ∈X is an isolated singularity. Then (3) above
implies that, by deﬁnition, X is ℓ-Gorenstein:
Deﬁnition 1.11. An analytic space X with an isolated singularity o ∈X
is said to be ℓ-Gorenstein if Kℓ
X\{o} is trivial. In particular, if ℓ= 1 one
says that X is Gorenstein.
Proof. (Proposition 1.10) The equivalence of (1) and (2) follows im-
mediately from the long exact sequence [104] relating the basic cohomology
of the foliation Fξ to the cohomology of S (see [48]). The Ricci form ρ of
the cone (C(S), ¯g) is related to the transverse Ricci form, by an elemen-
tary calculation, via ρ = ρT −ndη. Here we are regarding ρT as a global
basic 2-form on S, pulled back to the cone C(S). If condition (1) holds
then by the above comments there is a D-homothetic transformation so
that [ρT ] = n[dη] ∈H1,1
B (Fξ). It now follows from the transverse ∂¯∂lemma
[43] that there is a smooth function f on C(S) with r∂rf = ξf = 0 and
ρ = i∂¯∂f (f is the pull-back of a basic function on S). But now efωn/n!
deﬁnes a ﬂat metric on KC(S), where recall that ω is the K¨ahler form for ¯g.
It follows that there is a holomorphic section Ωof Kℓ
C(S), for some positive
integer ℓ> 0, with ∥Ω∥= 1. Using the fact that f is invariant under r∂r
14
JAMES SPARKS
and that ω is homogeneous degree 2, the equality of volume forms
in
2n (−1)n(n−1)/2Ω∧¯Ω= ef ωn
n! ,
implies that Lr∂rΩ= nΩ.
□
1.5. 3-Sasakian manifolds. In dimensions of the form n = 2p, so
dim S = 4p −1, there exists a special class of Sasaki-Einstein manifolds
called 3-Sasakian manifolds:
Deﬁnition 1.12. A Riemannian manifold (S, g) is 3-Sasakian if and only
if its metric cone
C(S) = R>0 × S, ¯g = dr2 + r2g

is hyperK¨ahler.
This implies that the cone has complex dimension n = 2p, or real di-
mension 4p, and that the holonomy group Hol(¯g) ⊂Sp(p) ⊂SU(2p). Thus
3-Sasakian manifolds are automatically Sasaki-Einstein. The hyperK¨ahler
structure on the cone descends to a 3-Sasakian structure on the base of the
cone (S, g). In particular, the triplet of complex structures gives rise to a
triplet of Reeb vector ﬁelds (ξ1, ξ2, ξ3) whose Lie brackets give a copy of the
Lie algebra su(2). There is then a corresponding 3-dimensional foliation,
whose leaf space is a quaternionic K¨ahler manifold or orbifold. This extra
structure means that 3-Sasakian geometry is rather more constrained, and
it is somewhat more straightforward to construct examples. In particular,
rich inﬁnite classes of examples were produced in the 1990s via a quotient
construction (essentially the hyperK¨ahler quotient). A review of those de-
velopments was given in a previous article in this journal series [14], with
a more recent account appearing in [19]. We note that the ﬁrst non-trivial
dimension for a 3-Sasakian manifold is dim S = 7, and also that 3-Sasakian
manifolds are automatically regular or quasi-regular as Sasaki-Einstein man-
ifolds (indeed, the ﬁrst quasi-regular Sasaki-Einstein manifolds constructed
were 3-Sasakian 7-manifolds). We will therefore not discuss 3-Sasakian ge-
ometry any further in this article, but focus instead on the construction of
Sasaki-Einstein manifolds that are not 3-Sasakian.
1.6. Killing spinors. For applications to supergravity theories one
wants a slightly stronger deﬁnition of Sasaki-Einstein manifold than we have
given above. This is related to the following:
Deﬁnition 1.13. Let (S, g) be a complete Riemannian spin manifold. De-
note the spin bundle by S S and let ψ be a smooth section of S S. Then ψ
is said to be a Killing spinor if for some constant α
(1.14)
∇Y ψ = αY · ψ ,
for every vector ﬁeld Y , where ∇denotes the spin connection of g and
Y · ψ is Cliﬀord multiplication of Y on ψ. One says that ψ is imaginary if
α ∈Im(C∗), parallel if α = 0, or real if α ∈Re(C∗).
SASAKI-EINSTEIN MANIFOLDS
15
It is a simple exercise to show that the existence of such a Killing spinor
implies that g is Einstein with constant λ = 4(m −1)α2, where m = dim S.
In particular, the existence of a real Killing spinor implies that (S, g) is a
compact Einstein manifold with positive Ricci curvature. The relation to
Sasaki-Einstein geometry is given by the following result of [6]:
Theorem 1.14. A complete simply-connected Sasaki-Einstein manifold ad-
mits at least 2 linearly independent real Killing spinors with α = + 1
2, −1
2
for n = 2p −1 and α = + 1
2, + 1
2 for n = 2p, respectively. Conversely, a
complete Riemannian spin manifold admitting such Killing spinors in these
dimensions is Sasaki-Einstein with Hol(¯g) ⊂SU(n).
Notice that in both cases Hol(¯g) ⊂SU(n), so that in particular a simply-
connected Sasaki-Einstein manifold is indeed spin. Moreover, in this case
ℓ= 1 in Proposition 1.10 so that the singularity X = C(S) ∪{r = 0} is
Gorenstein. Indeed, a real Killing spinor on (S, g) lifts to a parallel spinor
on (C(S), ¯g) [6], and from this parallel spinor one can construct a nowhere
zero holomorphic (n, 0)-form by “squaring” it. We refer the reader to [75]
for details.
When a Sasaki-Einstein manifold is not simply-connected the existence
of Killing spinors is more subtle. An instructive example is S5, equipped
with its standard metric. Here X = C3 is equipped with its ﬂat K¨ahler
metric.
Denoting standard complex coordinates on C3 by (z1, z2, z3) we
may consider the quotient S5/Zq, where Zq acts by sending (z1, z2, z3) 7→
(ζz1, ζz2, ζz3) with ζ a primitive qth root of unity. For q = 2 this is the
antipodal map, giving RP5 which is not even a spin manifold. In fact of all
these quotients only S5 and S5/Z3 admit Killing spinors.
For applications to supergravity theories, a Sasaki-Einstein manifold is
in fact deﬁned to satisfy this stronger requirement that it admits Killing
spinors. Of course, since π1(S) is ﬁnite by Myers’ Theorem [80], one may
always lift to a simply-connected cover, where Theorem 1.14 implies that
the two deﬁnitions coincide.
We shall thus not generally emphasize this
distinction.
The reader might wonder what happens to Theorem 1.14 when the num-
ber of linearly independent Killing spinors is not 2. For simplicity we focus
on the simply-connected case. When n = 2p −1, the existence of 1 Killing
spinor in fact implies the existence of 2 with opposite sign of α, so that
(S, g) is Sasaki-Einstein. If there are more than 2, or at least 2 with the
same sign of α, then (S, g) is the round sphere.
When n = 4, so that
dim S = 7, it is possible for a Riemannian spin 7-manifold (S, g) to admit
a single real Killing spinor, in which case (S, g) is said to be a weak G2
holonomy manifold; the metric cone then has holonomy contained in the
group Spin(7) ⊂SO(8). In all other dimensions of the form n = 2p, the
existence of 1 Killing spinor again implies the existence of 2, implying (S, g)
is Sasaki-Einstein. A simply-connected 3-Sasakian manifold has 3 linearly
independent Killing spinors, all with α = + 1
2. If there are more than 3, or
16
JAMES SPARKS
at least 2 with opposite sign of α, then again (S, g) is necessarily the round
sphere. For further details, and a list of references, the reader is referred to
[14].
