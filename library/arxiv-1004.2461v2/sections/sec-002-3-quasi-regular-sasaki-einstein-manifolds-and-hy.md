---
doc_id: arxiv-1004.2461v2
doc_title: "Sasaki-Einstein Manifolds"
section_id: sec-002-3-quasi-regular-sasaki-einstein-manifolds-and-hy
section_title: "Quasi-regular Sasaki-Einstein manifolds and hypersurface singularities"
section_number: 3
pages: 22-30
source_pdf: 1004.2461v2.pdf
source_sha256: 102fe1d693aa6c10
toc_source: outline
doc_brief: "Sasaki-Einstein Manifolds — 9 sections: Front matter; Sasakian geometry; Regular Sasaki-Einstein manifolds"
---
singularities
3.1. Fano K¨ahler-Einstein orbifolds. Recall that a quasi-regular
Sasakian manifold is a Sasakian manifold whose Reeb foliation has com-
pact leaves, but such that the corresponding U(1) action is only locally free,
rather than free. As in the previous section, Theorem 1.5 and Proposition
1.9 imply that the leaf space of a quasi-regular Sasaki-Einstein manifold is a
compact K¨ahler-Einstein orbifold (Z, h). The main tool in this section will
be the converse result obtained using the inversion Theorem 1.6:
Theorem 3.1. Let (Z, h, ωZ) be a compact simply-connected (πorb
1
(Z) triv-
ial) K¨ahler-Einstein orbifold with positive Ricci curvature Rich = 2nh. Let
π : S →Z be the principal U(1) orbibundle with ﬁrst Chern class −c1(Z)/I(Z) ∈
H2
orb(Z, Z). Then (S, g = π∗h + η ⊗η) is a compact simply-connected quasi-
regular Sasaki-Einstein orbifold, where η is the connection 1-form on S with
curvature dη = 2π∗ωZ. Furthermore, if all the local uniformizing groups
inject into U(1) then the total space S is a smooth manifold.
Here the orbifold Fano index I(Z) is deﬁned in a precisely analogous way
to the manifold case: it is the largest positive integer such that c1(Z)/I(Z)
deﬁnes an integral class in the orbifold Picard group H2
orb(Z, Z)∩H1,1(Z, R).
As in the regular case, the principal U(1) orbibundle appearing here is that
associated to the complex line orbibundle
Korb
Z
1/I(Z).
Here we make the important remark that canonical line orbibundle of Z,
Korb
Z , is not necessarily the same as the canonical line bundle deﬁned in the
algebro-geometric sense. The diﬀerence between the two lies in the fact that
complex codimension one orbifold singularities are not seen by the canonical
line bundle, owing to the simple fact that C/Zm ∼= C as an algebraic variety.
More speciﬁcally, let the complex codimension one singularities of Z be along
divisors Di, and suppose that Di has multiplicity mi in the above sense. In
particular, a K¨ahler-Einstein orbifold metric on Z will have a 2π/mi conical
singularity along Di. Then
Korb
Z
= KZ +
X
i

1 −1
mi

Di .
SASAKI-EINSTEIN MANIFOLDS
23
The Di are known as the ramiﬁcation divisors.
A Fano K¨ahler-Einstein
orbifold is then Fano in the sense that
Korb
Z
−1 is positive, which is not
the same condition as K−1
Z
being positive. Also, the Fano indices in the two
senses will not in general agree.
3.2. The join operation. As already mentioned, the ﬁrst examples of
quasi-regular Sasaki-Einstein manifolds were the quasi-regular 3-Sasakian
manifolds constructed in [24]. The ﬁrst examples of quasi-regular Sasaki-
Einstein manifolds that are not 3-Sasakian were in fact constructed using
these examples, together with the following Theorem of [15]:
Theorem 3.2. Let S1, S2 be two simply-connected quasi-regular Sasaki-
Einstein manifolds of dimensions 2n1 −1, 2n2 −1, respectively. Then there
is a natural operation called the join which produces in general a simply-
connected quasi-regular Sasaki-Einstein orbifold S1 ⋆S2 of dimension 2(n1 +
n2) −3. The join is a smooth manifold if and only if
(3.1)
gcd (ord(Z1)l2, ord(Z2)l1) = 1 ,
where li = I(Zi)/gcd(I(Z1), I(Z2)) are the relative orbifold Fano indices of
the K¨ahler-Einstein leaf spaces Z1, Z2.
Recall here that ord(M) denotes the order of M as an orbifold (see
section 1.3).
The proof of this result follows from the simple observation that given
two K¨ahler-Einstein orbifolds (Z1, h1), (Z2, h2), the product Z1 × Z2 carries
a direct product K¨ahler-Einstein metric which is the sum of h1 and h2, af-
ter an appropriate constant rescaling of each. The join is then the unique
simply-connected Sasaki-Einstein orbifold obtained by applying the inver-
sion Theorem 3.1. The smoothness condition (3.1) is simply a rewriting of
the condition that the local uniformizing groups inject into U(1), given that
this is true for each of S1, S2. In particular, note that if S1 is a regular
Sasaki-Einstein manifold (ord(Z1) = 1) and I(Z2) divides I(Z1) then the
join is smooth whatever the value of the order of Z2.
The join construction can produce interesting non-trivial examples. For
example, the homogeneous Sasaki-Einstein manifold in (2) of Theorem 2.6
is simply S3 ⋆S3, with the round metric on each S3. More importantly, the
join of a quasi-regular 3-Sasakian manifold with a regular Sasaki-Einstein
manifold (such as S3) gives rise to a quasi-regular Sasaki-Einstein manifold
by the observation at the end of the previous paragraph.
However, this
particular construction produces new examples of Sasaki-Einstein manifolds
only in dimension 9 and higher.
3.3. The continuity method for K¨ahler-Einstein orbifolds. The
Proposition 2.8 holds also for compact K¨ahler orbifolds, with an identical
proof. Thus also in the orbifold category, to ﬁnd a K¨ahler-Einstein metric on
a Fano orbifold one must similarly solve the Monge-Amp`ere equation (2.4).
Of course, since necessary and suﬃcient algebraic conditions on Z are not
24
JAMES SPARKS
even known in the smooth manifold case, for orbifolds the pragmatic ap-
proach of Boyer, Galicki, Koll´ar and their collaborators is to ﬁnd a suﬃcient
condition in appropriate classes of examples. Also as in the smooth manifold
case, one can use the continuity method to great eﬀect. Our discussion in
the remainder of this section will closely follow [19].
Suppose, without loss of generality, that we are seeking a solution to
(2.4) with κ = 1. Then the continuity method works here by introducing
the more general equation
(3.2)
det

hi¯j +
∂2φ
∂zi∂¯zj

det hi¯j
= ef−tφ ,
where now t ∈[0, 1] is a constant parameter. We wish to solve the equation
with t = 1.
We know from Yau’s proof of the Calabi conjecture [110]
that there is a solution with t = 0. The classic continuity argument works
by trying to show that the subset of [0, 1] where solutions exist is both
open and closed. In fact openness is a straightforward application of the
implicit function theorem. On the other hand, closedness is equivalent to
the integrals
Z
Z
e−γtφtωn−1
0
being uniformly bounded, for any constant γ ∈((n −1)/n, 1).
Here ω0
denotes the K¨ahler form for h0, the metric given by Yau’s result. Nadel
interprets this condition in terms of multiplier ideal sheaves [81].
This was ﬁrst studied in the case of Fano orbifolds by Demailly-Koll´ar
[38], and indeed it is their results that led to the ﬁrst examples of quasi-
regular Sasaki-Einstein 5-manifolds in [17]. The key result is the following:
Theorem 3.3. Let Z be a compact Fano orbifold of dimension dimC Z =
n−1. Then the continuity method produces a K¨ahler-Einstein orbifold metric
on Z if there is a γ > (n −1)/n such that for every s ≥1 and for every
holomorphic section τs ∈H0 
Z,
Korb
Z
−s
(3.3)
Z
Z
|τs|−2γ/s ωn−1
0
< ∞.
For appropriate classes of examples, the condition (3.3) is not too diﬃ-
cult to check. We next introduce such a class.
3.4. Links of weighted homogeneous hypersurface singularities.
Let wi ∈Z>0, i = 0, . . . , n, be a set of positive integers. We regard these as
a vector w ∈(Z>0)n+1. There is an associated weighted C∗action on Cn+1
given by
(3.4)
Cn+1 ∋(z0, . . . , zn) 7→(λw0z0, . . . , λwnzn) ,
where λ ∈C∗and the wi are referred to as the weights. Without loss of
generality one can assume that gcd(w0, . . . , wn) = 1, so that the C∗action
is eﬀective, although this is not necessary.
SASAKI-EINSTEIN MANIFOLDS
25
Deﬁnition 3.4. A polynomial F ∈C[z0, . . . , zn] is said to be a weighted
homogeneous polynomial with weights w and degree d ∈Z>0 if
F (λw0z0, . . . , λwnzn) = λdF(z0, . . . , zn) .
We shall always assume that F is chosen so that the aﬃne algebraic
variety
(3.5)
XF = {F = 0} ⊂Cn+1
is smooth everywhere except at the origin in Cn+1.
Deﬁnition 3.5. The hypersurface given by (3.5) is called a quasi-homogeneous
hypersurface singularity. The link LF of the singularity is deﬁned to be
(3.6)
LF = {F = 0} ∩S2n+1 ,
where S2n+1 =
Pn
i=0 |zi|2 = 1
	
⊂Cn+1 is the unit sphere.
LF is a smooth (2n −1)-dimensional manifold, and it is a classic result
of Milnor [78] that LF is (n −2)-connected. Indeed, the homology groups
of LF were computed in [78, 79] in terms of the so-called monodromy map.
A particularly nice such set of singularities are the so-called Brieskorn-
Pham singularities. These take the particular form
(3.7)
F =
n
X
i=0
zai
i
,
where a ∈(Z>0)n+1.
Thus the weights of the C∗action are wi = d/ai
where d = lcm{ai}. The corresponding hypersurface singularities are always
isolated, as is easy to check. In this case it is convenient to denote the link
by LF = L(a). Moreover, to the vector a one associates a graph G(a) with
n+1 vertices labelled by the ai. Two vertices ai, aj are connected if and only
if gcd(ai, aj) > 1. We denote the connected component of G(a) determined
by the even integers by Ceven; all even integer vertices are contained in
Ceven, although Ceven may of course contain odd integer vertices also. The
following result is due to Brieskorn [30] (although see also [39]):
Theorem 3.6. The following are true:
(1) The link L(a) is a rational homology sphere if and only if either
G(a) contains at least one isolated point, or Ceven has an odd num-
ber of vertices and for any distinct ai, ai ∈Ceven, gcd(ai, aj) = 2.
(2) The link L(a) is an integral homology sphere if and only if either
G(a) contains at least two isolated points, or G(a) contains one
isolated point and Ceven has an odd number of vertices and ai, aj ∈
Ceven implies gcd(ai, aj) = 2 for any distinct i, j.
In particular, this result says which a lead to homotopy spheres L(a).
Again, classical results going back to Milnor [77] and Smale [94] show that
in every dimension greater than 4 the diﬀerentiable homotopy spheres form
an Abelian group, where the group operation is given by the connected
26
JAMES SPARKS
sum. There is a subgroup consisting of those which bound parallelizable
manifolds, and these groups are known in every dimension [61]. They are
distinguished by the signature τ of a parallelizable manifold whose boundary
is the homotopy sphere. There is a natural choice in fact (the Milnor ﬁbre
in Milnor’s ﬁbration theorem [78]), and Brieskorn computed the signature
in terms of a combinatorial formula involving the {ai}. Many of the results
quoted in the introduction involving rational homology spheres and exotic
spheres are proven this way. Let us give a simple example:
Example 3.7. By Theorem 3.6 the link L(6k −1, 3, 2, 2, 2) is a homotopy
7-sphere. Using Brieskorn’s formula one can compute the signature of the
associated Milnor ﬁbre, with the upshot being that all 28 oriented diﬀeo-
morphism classes on S7 are realized by taking k = 1, 2, . . . , 28.
Returning to the general case in Deﬁnition 3.5, the fact that LF has a
natural Sasakian structure was observed as long ago as reference [96]. We
begin by noting that Cn+1 (minus the origin) has a K¨ahler cone metric that
is a cone with respect to the weighted Euler vector ﬁeld
(3.8)
˜r∂˜r =
n
X
i=0
wiρi∂ρi ,
where zi = ρi exp(iθi), i = 0, . . . , n.
The K¨ahler form is
1
2i∂¯∂˜r2 where
˜r2 is a homogeneous degree 2 function under (3.8), and a natural choice
is ˜r2 = Pn
i=0 ρ2/wi
i
.
The holomorphic vector ﬁeld (i 1 + J) ˜r∂˜r of course
generates the weighted C∗action (3.4), and by construction the hypersurface
XF is invariant under this C∗action. Thus the K¨ahler metric inherited by
XF via its embedding (3.5) is also a K¨ahler cone with respect to this C∗
action, which in turn gives rise to a Sasakian structure on LF.
On the other hand, the quotient of Cn+1 \{0} by the weighted C∗action
is by deﬁnition the weighted projective space P(w) = CPn
[w0,...,wn]. There is
a corresponding commutative square
(3.9)
LF
−→
S2n+1
yπ
y
ZF
−→
P(w),
where the horizontal arrows are Sasakian and K¨ahlerian embeddings, re-
spectively, and the vertical arrows are orbifold Riemannian submersions.
Here ZF is simply the hypersurface {F = 0}, now regarded as deﬁned in
the weighted projective space, so ZF = {F = 0} ⊂P(w). Thus ZF is a
weighted projective variety.
We are of course interested in the case in which ZF is Fano:
Proposition 3.8. The orbifold ZF is Fano if and only if |w|−d > 0, where
|w| = Pn
i=0 wi.
SASAKI-EINSTEIN MANIFOLDS
27
This was proven in [22], but a simpler method of proof [53] that bypasses
the orbifold subtleties is to use Proposition 1.10. Indeed, XF is Gorenstein
since the smooth locus XF \{0} is equipped with a nowhere zero holomorphic
(n, 0)-form, given explicitly in a coordinate chart in which the denominator
is nowhere zero by
(3.10)
Ω= dz1 ∧· · · ∧dzn
∂F/∂z0
.
One has similar expressions in charts in which ∂F/∂zi̸ = 0, and it is straight-
forward to check that these glue together into a global holomorphic volume
form on XF \ {0}. Since ˜r∂˜rzi = wizi and F has degree d, it follows from
(3.10) that
(3.11)
L˜r∂˜rΩ= (|w| −d) Ω.
As in the proof of Proposition 1.10, positivity of |w| −d is then equiva-
lent to the Ricci form on ZF being positive. Indeed, via a D-homothetic
transformation we may deﬁne r = ˜ra to be a new K¨ahler potential, where
a = (|w| −d)/n, so that the new Reeb vector ﬁeld is
ξ =
n
|w| −d
˜ξ ,
and LξΩ= inΩ. The resulting K¨ahler metric on ZF now satisﬁes [ρZ] =
2n[ωZ] ∈H1,1(Z, R). One may then ask when this metric can be deformed to
a K¨ahler-Einstein metric, thus giving a quasi-regular Sasaki-Einstein metric
on LF.
Although in general necessary and suﬃcient conditions are not
known, Theorem 3.3 gives a suﬃcient condition that is practical to check.
3.5. Quasi-regular Sasaki-Einstein metrics on links. Theorem 3.3
was used by Demailly-Koll´ar in their paper [38] to prove the existence of
K¨ahler-Einstein orbifold metrics on certain orbifold del Pezzo surfaces, real-
ized as weighted hypersurfaces in CP3
[w0,w1,w2,w3]. More precisely, they pro-
duced precisely 3 such examples. The very ﬁrst examples of quasi-regular
Sasaki-Einstein 5-manifolds were constructed in [17] using this result, to-
gether with the inversion Theorem 3.1.
The diﬀerential topology of the
corresponding links can be analyzed using the results described in the pre-
vious section, together with Smale’s Theorem 2.7, resulting in 2 non-regular
Sasaki-Einstein metrics on S2 ×S3, and 1 on #2
S2 × S3
. An avalanche of
similar results followed [3, 18, 25, 26, 27, 59, 60], classifying all such log
del Pezzo surfaces (Fano orbifold surfaces with only isolated orbifold singu-
larities) for which Theorem 3.3 produces a K¨ahler-Einstein orbifold metric.
This led to quasi-regular Sasaki-Einstein structures on #k
S2 × S3
for all
1 ≤k ≤9. Compare to Theorem 2.6.
In [22] Theorem 3.3 was applied to the Brieskorn-Pham links L(a), giv-
ing the following remarkable result:
Theorem 3.9. Let L(a) be a Brieskorn-Pham link, with weighted homo-
geneous polynomial given by (3.7).
Denote ci = lcm(a0, . . . , ˆai, . . . , an),
28
JAMES SPARKS
bi = gcd(ai, ci), where as usual a hat denotes omission of the entry. Then
L(a) admits a quasi-regular Sasaki-Einstein metric if the following condi-
tions hold:
(1) Pn
i=0
1
ai > 1 ,
(2) Pn
i=0
1
ai < 1 +
n
n−1mini{ 1
ai },
(3) Pn
i=0
1
ai < 1 +
n
n−1mini,j{ 1
bibj }.
The isometry group of the Sasaki-Einstein manifold is then 1-dimensional,
generated by the Reeb vector ﬁeld.
The condition (1) is simply the Fano condition in Proposition 3.8, rewrit-
ten in terms of the ai = d/wi. Conditions (2) and (3) result from the condi-
tion in Theorem 3.3. The statement about the isometry group follows from
the fact that the K¨ahler orbifolds Z(a) have no continuous automorphisms.
Combining this with the Matsushima result [76], which goes through in
exactly the same way for orbifolds, implies that the isometry group of the
K¨ahler-Einstein metric on Z(a) is ﬁnite.
An important modiﬁcation of this result follows from perturbing the
deﬁning polynomial F to
(3.12)
F(a, p) =
n
X
i=0
zai
i + p(z0, . . . , zn) ,
where p is a weighted homogeneous polynomial of degree d. Then the above
Theorem holds also for the links of XF = {F(a, p) = 0} ⊂Cn+1, pro-
vided the intersection of XF with any number of hyperplanes {zi = 0} are
all smooth outside the origin.
The polynomials p may depend on com-
plex parameters, which will then lead to continuous families of quasi-regular
Sasaki-Einstein manifolds in which there is a corresponding family of com-
plex structures on XF or ZF. In fact similar remarks apply also to the log
del Pezzo examples that produce non-regular Sasaki-Einstein structures on
#k
S2 × S3
for 1 ≤k ≤9.
Theorem 3.9 gives only necessary conditions for existence; it is not ex-
pected that this result is sharp. On the other hand, subsequent work of
Ghigi-Koll´ar [54], combined with the Lichnerowicz obstruction of [53] that
we will describe in section 6, leads to the following:
Theorem 3.10. Let L(a) be a Brieskorn-Pham link such that the {ai} are
pairwise relatively prime. Then L(a) is homeomorphic to S2n−1 and admits
a Sasaki-Einstein metric if and only if
1 <
n
X
i=0
1
ai
< 1 + n mini
 1
ai

.
Of course, the topological statement here follows immediately from the
Brieskorn Theorem 3.6
Using Theorems 3.9 and 3.10 it is now straightforward to construct vast
numbers of new quasi-regular Sasaki-Einstein manifolds by simply ﬁnding
SASAKI-EINSTEIN MANIFOLDS
29
those a which satisfy the given inequalities. For example, for ﬁxed dimen-
sion n one can show that there are only ﬁnitely many such a that, via the
Brieskorn result, give rise to homotopy spheres. With the aid of a computer
one can easily list all such examples in dimensions 5 and 7.
Example 3.11. It is simple to check that the links L(2, 3, 7, k) are homo-
topy spheres for any k that is relatively prime to at least 2 of {2, 3, 7}.
Moreover, for 5 ≤k ≤41 these satisfy the conditions in Theorem 3.9, giving
27 examples of quasi-regular Sasaki-Einstein metrics on S5.
There are other examples also, given in [22], some of which have de-
formations in the sense of (3.12). There are 12 further examples satisfying
the conditions in Theorem 3.10 of the form L(2, 3, 5, k) for appropriate k.
Combining all these results [21] gives:
Corollary 3.12. There are at least 80 inequivalent families of Sasaki-Einstein
structures on S5. Some of these admit continuous Sasaki-Einstein deforma-
tions, the largest known of which depends on 5 complex parameters.
In dimension 7 the authors of [23] showed that there are 8610 inequiv-
alent families of Sasaki-Einstein structures on homotopy 7-spheres given by
Theorem 3.9, and moreover there are examples for each of the 28 oriented
diﬀeomorphism classes. More examples are produced using Theorem 3.10.
In particular:
Example 3.13. The link L(2, 3, 7, 43, 1333) is diﬀeomorphic to the standard
7-sphere. It admits a complex 41-dimensional family of Sasaki-Einstein de-
formations.
Summarizing these results [21] gives:
Corollary 3.14. Each of the 28 oriented diﬀeomorphism classes on S7
admit several hundred inequivalent families of Sasaki-Einstein structures.
In each class, some of these admit continuous deformations. The largest
such family is that in Example 3.13.
Similar results hold also in higher dimensions, although the numbers
of solutions grows rapidly, prohibiting a complete list even in dimension 9.
However, one can show in particular that Sasaki-Einstein structures exist,
in vast numbers, on both the standard and exotic Kervaire spheres in every
dimension of the form 4m + 1. We refer the reader to [22] for details.
In [64] Koll´ar considered K¨ahler-Einstein orbifold metrics on orbifolds
whose singularities are purely of complex codimension 1. Thus as algebraic
varieties these are smooth surfaces. This allows for considerably more com-
plicated topology than the log del Pezzo surfaces described at the beginning
of this section, and leads to:
Theorem 3.15. For every k ≥6 there are inﬁnitely many complex (k −1)-
dimensional families of Sasaki-Einstein structures on #k
S2 × S3
.
30
JAMES SPARKS
Thus all of the manifolds in Theorem 2.7 admit Sasaki-Einstein struc-
tures. We shall give a very diﬀerent proof of this in section 5, for which the
Sasaki-Einstein manifolds have an isometry group containing the torus T3.
We turn next to rational homology spheres. We begin with an example:
Example 3.16. In every dimension the links L(m, m, . . . . , m, k) are rational
homology spheres provided gcd(m, k) = 1. The conditions in Theorem 3.9
are satisﬁed if k > m(m −1). The homology groups Hm−1(L, Z) are torsion
groups of order kbm−1 where bm−1 is the (m −1)th Betti number of the link
L(m, m, . . . , m) [20].
The torsion groups here may be computed using [88]. This leads to the
following result of [20]:
Corollary 3.17. In every odd dimension greater than 3 there are inﬁnitely
many smooth compact simply-connected rational homology spheres admiting
Sasaki-Einstein structures.
In dimension 5 the classiﬁcation Theorem 2.7 was extended to general
oriented simply-connected 5-manifolds by Barden [7]. With the additional
assumption of being spin, such 5-manifolds fall into 3 classes: rational homol-
ogy spheres; connected sums of S2 × S3, as in Theorem 2.7; and connected
sums of these ﬁrst two classes.
Which of these diﬀeomorphism types of
general simply-connected spin 5-manifolds admit Sasaki-Einstein structures
has been investigated, with the most recent results appearing in [29]. In
particular, there is the following interesting result of Koll´ar [63]:
Theorem 3.18. Let S be a simply-connected 5-manifold admitting a trans-
verse Fano Sasakian structure. Then H2(S, Z)tor is isomorphic to one of the
following groups:
Z2
m , Z2n
2
, Z4
3 , Z6
3 , Z8
3 , Z4
4 , Z4
5 ,
m ≥1 , n > 1 .
In particular, this determines also the possible torsion groups for simply-
connected Sasaki-Einstein 5-manifolds. Precisely which of the manifolds in
the Smale-Barden classiﬁcation could admit Sasaki-Einstein structures is
listed in Corolloary 11.4.14 of the monograph [21], together with those for
which existence has been shown. Further results, again using weighted ho-
mogeneous hypersurface singularities, have been presented recently in [29].
