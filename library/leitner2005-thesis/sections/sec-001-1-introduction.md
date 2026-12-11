---
doc_id: leitner2005-thesis
doc_title: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic"
section_id: sec-001-1-introduction
section_title: "Introduction"
section_number: 1
pages: 8-15
source_pdf: leitner2005-thesis.pdf
source_sha256: 26365162cfb7f939
toc_source: inferred
doc_brief: "Deformation Theory of Non-Commutative Formal Groups in Positive Characteristic — 22 sections: Front matter; Abstract; Introduction"
---
Introduction
We discuss the deformation theory of a smooth ﬁnite-dimensional non-commutative
formal group G in positive characteristic. Under a geometric assumption on G, we
can ﬁnd a commutative formal group such that its associated distribution (or hy-
per) bialgebra carries a certain skewed-Poisson structure which integrates to give the
original group G. Moreover, if we consider such a skewed-Poisson structure on such
a commutative formal group, we will be able to integrate it to a non-commutative
group. All formal groups G will be assumed to be connected and smooth so that the
ring of formal functions k[[G]] may be identiﬁed with a power series ring (c.f. [12,
37.3], [4, II.5.2], [5, II.3]).
To set the context of this result and to explain the conditions required in positive
characteristic on our skewed-Poisson structure, we recall and reinterpret the situation
in zero characteristic. Working over a complete characteristic zero ﬁeld we have the
following equivalences of categories (morphisms are omitted for brevity) :
1. (Smooth) formal groups G.
2. Local Lie groups G.
3. Universal enveloping algebras Ug of a ﬁnite dimensional Lie algebra g.
4. Finite dimensional Lie algebras g with Lie bracket [ , ]g.
5. The symmetric algebra Sg of a ﬁnite dimensional Lie algebra g with the KKS-
Poisson bracket induced by [ , ]g.
6. Multiplicative Poisson structures on Gn
a where Ga denotes the additive group.
We will momentarily return to those particulars of these equivalences which are rele-
vant to the theory in positive characteristic.
If we wish to describe formal groups in positive characteristic, we cannot hope
to have such a complete list, and in fact we do not obtain an equivalence between
smooth formal groups and another category. However, we take the time to point out
a natural division in this list which will serve as a motivation for this work. The
ﬁrst three of this list may be thought of simply as non-commutative objects: the ﬁrst
two are non-commutative groups; the third is a non-commutative algebra. The latter
three may be though of as commutative objects with the extra “non-commutative”
data: the fourth is a vector space with its (commutative) additive structure together
with a lie bracket; the ﬁfth a commutative algebra with a Poisson bracket; the sixth
a commutative group with a Poisson bracket.
8
In the positive characteristic setting, we will be able to mimic this division.
Namely, we will on the one hand consider a not necessarily commutative group G,
speciﬁcally its distribution algebra Dist(G). On the other hand, we will consider the
distribution algebra of a commutative formal group with the extra data of a certain
type of “skewed-Poisson” structure. We now sketch the main results and the context
for which they apply, and then elaborate slightly on some the algebraic background.
In this work we will eventually be led to consider so called “1-geometric” formal
groups and their corresponding morphisms.
Brieﬂy, these are formal groups, not
necessarily commutative, for which one can ﬁnd a coordinate system of one parameter
subgroups. The main result of this paper is to describe a not necessarily commutative
1-geometric formal group in terms of a commutative formal group H and certain non-
commutative data, which will often denote by π<. The commutative formal groups
H which carry the data π< are products of one dimensional formal groups. Moreover,
will we describe on such H conditions on π< for which we are able to produce a
1-geometric formal group G, non-commutative if π≮ = 0, and equal to H otherwise.
We will have a few diﬃculties which need to be resolved. The ﬁrst is that if G is
1-geometric with one dimensional subgroups {Hi} for i in some index set I, then the
non-commutative data depends on an ordering < of I, hence the notation π<. The
second is that the data π< is “non-linear” (in a sense described more explicitly in
(Rmk. 5.2.1)) and is not in general a bi-derivation, unless the Hi are all isomorphic
to the formal additive group Ga or π< = 0. These two facts necessitate the intro-
duction of an auxiliary ˜π< which is a bi-derivation. Finally, although the Hi may be
given independent of a choice of coordinates, the data π< depends on the choice of
coordinates.
In light of these facts, it is natural to consider three categories, whose objects we
now describe:
FG1 The category of 1-geometric formal groups whose objects consist of the data:
(G, {Hi}i∈I)
I denotes a ﬁnite indexing set
where G is (smooth connected ﬁnite dimensional) formal group over G and the
Hi,→G form a generating family of one parameter subgroups.
FGL1 The category of 1-geometric formal group laws whose objects consist of the
data:
(G, {Hi}1≤i≤n, x = {x1 < · · · < xn})
I< denotes a ﬁnite indexing set I ordered by <
where G is (smooth connected ﬁnite dimensional) formal group over G and
the Hi,→G form a generating family of one parameter subgroups and the xi
denotes a choice of a coordinate system for each of the Hi with the ordering
1 < 2 < · · · < n.
9
SPL1 The category whose objects consist of:
({Hi}1≤i≤n, x = {x1 < · · · < xn}, π<)
where Hi is a one-dimensional formal group, and xi is the choice of a coordinate
for Hi. Here π< denotes non-commutative data on a certain algebra Dist(Q
i Hi)
which we describe below. The conditions on π< we need not explicate for the
moment (see (Chapter 6)) and simply note that π< depends on the choice of
the ordered coordinate system.
Let us suppress until later the details of the various morphisms. Clearly, given an
object (G, {Hi}i∈I) of FG1, we obtain an object of FGL1 by choosing an ordering for
I and by specifying a coordinate xi for each of the Hi. Given an object from FGL1 we
can relatively easily produce non-commutative data π< in terms of the commutator
of multiplication. We will be able to explicitly describe certain properties that this
π< satisﬁes. We may now state the ﬁrst main result:
Theorem 1.0.1. SPL1 and FGL1 are equivalent categories.
The second main result relates the categories SPL1 and FG1, where we are essen-
tially describing the eﬀect of the choice of coordinate systems and ordering on those
coordinate systems for an object of FGL1. We show that the choice of two diﬀerent
coordinate systems for a 1-geometric G yields an isomorphism in SPL1. The choice of
diﬀerent orderings for a ﬁxed coordinate system is intrinsically linked to the inverse (or
antipode) map inv which is an anti-algebra-homomorphism from Dist(G)→Dist(G),
which means inv(ab) = inv(b)inv(a) for a, b ∈Dist(G).
In order to understand the algebraic structures involved in the positive character-
istic setting, let us examine more closely the list given above for the zero characteristic
setting to ﬁnd their counterpart. First we must remove the notion of a local Lie group
as that deals with convergence. Next, the usual Lie theory, even the p-Lie theory (c.f.
[4, II.7.2]), is insuﬃcient as there are non-commutative formal groups with abelian
p-Lie algebras, as is the case with the formal group arising from:


1 + x
0
0
0
(1 + x)p
y
0
0
1


x
7→
x⊗1 + 1⊗x + x⊗x
y
7→
(1 + x)p⊗y + y⊗1
(1.0.2)
Similar remarks apply for Ug and its restricted version (c.f [5, II.2.4],[14, I.7.10]).
A slightly more subtle point, which will occupy us for the rest of this paper, is
that we must also reconsider the use of Sg with the KKS-bracket, as well as the
use of multiplicative Poisson structures on Gn
a. One main problem is that in zero
characteristic, up to isomorphism, there is only one commutative formal group of
10
a ﬁxed dimension while in positive characteristic this result is no longer true (c.f.
[20],[16],[12],[5],[6]).
Let us now ﬂush out how distribution algebras and skewed Poisson structures
arise in the zero characteristic setting. For a formal group G over an arbitrary com-
mutative algebra k we have two associated bialgebras, namely k[[G]], the bialgebra of
formal functions, and its continuous linear dual, which we identify as the bialgebra
of distributions Dist(G) supported at the identity (c.f [5, II.10],[14, I.7],[4, II.4.6]).
One knows that Dist(G) has a ﬁltration by the k-sub-bialgebras:
Distn(G)
:=
Homk(k[[G]]/mn+1, k) = k ⊕Distn
+(G)
Distn
+(G) :=
Homk(m/mn+1, k)
In particular, we have a canonical identiﬁcation Dist1
+(G) = Lie(G) where Lie(G)
denotes the Lie algebra of G. Moreover, if k is a Q-algebra we have the canonical
identiﬁcation ULie(G) = Dist(G) (c.f. [14, 7.10], [4, II.6.1]). In the positive charac-
teristic situation, rather than working with ULie(G), we will consider Dist(G) which
contains higher order information.
If we consider the associated graded GrDist(G), we may forget the algebra struc-
ture. One checks that the co-algebra structure of Dist(G) induces a co-algebra struc-
ture on GrDist(G). Taking the k-linear dual of GrDist(G), together with the trans-
pose (continuous linear dual) of this co-algebra structure we can canonically identify
Homk(GrDist(G), k) = k[[g]]. Here we take g to be the formal variety obtained by
completion of Lie(G) at 0, and k[[g]] denotes its ring of formal functions. One usually
regards g as a (formal) group with co-multiplication induced by the diagonal map:
Lie(G)∗
/ Lie(G)∗⊗Lie(G)∗
η 
/ η⊗1 + 1⊗η
for:
Lie(G)∗,→S(Lie(G)∗) = k[Lie(G)],→k[[g]]
We denote this formal group structure on g by ga and refer to it as the linear approx-
imation of G (c.f. [14, I.9.11]). We will later make diﬀerent choices of commutative
formal group structures on g, which we denote by gc, and it is on Dist(gc) where our
skewed-Poisson structure lives.
In order to sketch how skewed-Poisson structures naturally arise, let us turn to a
brief consideration in characteristic zero of the Lie algebra g with Lie bracket [ , ]g.
Then Sg carries the Kostant-Kirillov-Souriau (KKS) Poisson bracket:
Sg⊗Sg
{ , }g / Sg
11
which is deﬁned according to the bi-derivation law and:
{x, y}g := [x, y]g
for x, y ∈g,→Sg
(1.0.3)
Let us denote by ga the aﬃne variety g together with the (additive) vector space
structure obtained via the diagonal map. As above, we denote by k[[ bga]] the ring of
formal functions of bga, the completion at 0 of ga. We may identify k[[ bga]] = \
S(g∗)
as the completion of the symmetric algebra S(g∗) on g∗with respect to the ideal
g∗⊆S(g∗). Then one has the canonical identiﬁcation:
Dist( bga) = Homc(k[[ bga]], k) = Homc 
\
S(g∗), k

= Sg
To describe the skewed-Poisson structure π<, we recall the deformation theory
which relates Ug with Sg (c.f. [8],[9],[10],[11]) in the zero characteristic setting. The
Poincar´e-Birkhoﬀ-Witt (PBW) Theorem says that Ug and Sg are isomorphic as k-
modules, although the isomorphism it provides is non-canonical.
One method of
obtaining an isomorphism is to consider the symmetrization map (c.f. [2, 1.2],[3])
from Sg into the tensor (free associative) algebra TG:
Sg
→
Tg
a1a2 · · · an
7→
1
n!
X
σ∈Σn
aσ(1) · · · aσ(n)
Here Σn denotes the symmetric group on {1, . . . , n}. For a parameter λ, we obtain a
family of algebras Ugλ := Tg/(xy −yx −λ[x, y]). Denoting by · the multiplication
in Sg and ⋆λ the multiplication in Ugλ we have the following 1st-order deformation:
f ⋆λ g ≡f · g + λ1
2{f, g}
(mod λ2)
under the k-module isomorphism between Ug and Sg given by the symmetrization
map. One says that Ugλ, with this choice of a PBW-basis, integrates 1
2{ , }.
The presence of the
1
n!’s in the symmetrization map should cause concern in any
attempt to generalize the use of 1
2{ , } to the positive characteristic situation. To
this end, we recall a second method for proving the PBW Theorem (c.f. [22, LA.4.3],
[21, 8.2],[7, 6.2]). This involves the choice of a basis g = k⟨x⟩= k⟨x1, . . . , xn⟩ordered
by xi < xi+1 from which we obtain the following deformation:
f ⋆λ g ≡f · g + λπ<(f, g)
(mod λ2)
Here π< is the bi-derivation on Sg obtained from:
π<(xi, xj) :=
 [xi, xj]
i > j
0
i ≤j
for xi, xj ∈g,→Sg
12
so that:
π<(xI, xJ)
=
X
i>j
IiJjxI−ϵi · xJ−ϵj · [xi, xj]
for multi-indices I = (I1, . . . , In) and J = (J1, . . . , Jn) and where ϵk is the multi-index
with 0s everywhere except a 1 in the kth-slot. We will refer to π< as the skewed
version of 1
2{ , } with respect to the ordered basis x. For comparison, we have:
1
2{xI, xJ} = 1
2
X
i,j
IiJjxI−ϵi · xJ−ϵj · [xi, xj]
In the zero characteristic setting, one can check directly (Ch. 2) that π< and 1
2{ , }
are co-homologous in the sense of Hochschild cohomology, and thus may be thought of
as equivalent. Here π< and 1
2{ , } measure the non-commutativity of the generators g
of Ug. In the positive characteristic setting, there will be an analogous measurement
π< of the non-commutativity.
In zero characteristic, one says a Poisson structure { , } on the bialgebra of
formal functions k[[G]] of a formal group is multiplicative if the co-multiplication map
m : k[[G]]→k[[G]] ˆ⊗k[[G]] is a Poisson map, where ˆ⊗denotes the completed tensor
product with respect to the ideal (1⊗m, m⊗1), and k[[G]] ˆ⊗k[[G]] is given the product
Poisson structure (c.f [19],[15, 1.3.2]), and That is to say that if τ : A⊗B→B⊗A is
the transposition map that we have:
m ◦{ , }
REQ
= ({ , }⊗µ + µ⊗{ , }) ◦(1⊗τ⊗1) ◦m⊗m
where µ denotes the multiplication of functions for k[[G]]. For the last item in our
list of equivalences in the zero characteristic situation, we note that Lie(G)∗with
the co-multiplication arising from the diagonal map is isomorphic to Gn
a and carries
the KKS-bracket (c.f. [15, Ex 3.2.7]). One checks directly that the KKS bracket
is multiplicative and all such multiplicative Poisson structures on Gn
a arise in this
fashion.
In the positive characteristic situation, if H is a commutative formal group, we
will need that a skewed Poisson structure π< on Dist(H) satisﬁes the strong multi-
plicativity condition:
∆◦˜π<
REQ
= (˜π<⊗· + · ⊗˜π< + ˜π<⊗˜π<) ◦(1⊗τ⊗1) ◦∆⊗∆
(1.0.4)
where ∆denotes the co-multiplication of Dist(H) and · denotes its multiplication.
For the moment, we refrain from explaining the relationship of ˜π< to π< We note
that in the zero characteristic case one can check directly that what would be the
{ , }⊗{ , } terms on the right hand side of the strong multiplicativity condition
13
automatically vanishes for g ⊆Sg. We note also that the multiplicativity of the
Poisson structure here may be seen as exactly the requirement that the diagonal
map on ∆: TLie(G)→TLie(G)⊗TLie(G) induced from that of Lie(G) descends
to a map ULie(G)→ULie(G)⊗ULie(G). We will see below (Rmk. 6.2.7) that the
analogous statement in the positive characteristic setting for π< is the source of the
strong multiplicativity condition.
14
