---
doc_id: arxiv-1004.2461v2
doc_title: "Sasaki-Einstein Manifolds"
section_id: sec-001-2-regular-sasaki-einstein-manifolds
section_title: "Regular Sasaki-Einstein manifolds"
section_number: 2
pages: 16-22
source_pdf: 1004.2461v2.pdf
source_sha256: 102fe1d693aa6c10
toc_source: outline
doc_brief: "Sasaki-Einstein Manifolds — 9 sections: Front matter; Sasakian geometry; Regular Sasaki-Einstein manifolds"
---
2.1. Fano K¨ahler-Einstein manifolds. Theorem 1.5, together with
Proposition 1.9, implies that any regular Sasaki-Einstein manifold is the
total space of a principal U(1) bundle over a K¨ahler-Einstein manifold (Z, h).
On the other hand, Theorem 1.6 implies that the converse is also true. In
fact this construction of Einstein metrics on the total spaces of principal
U(1) bundles over K¨ahler-Einstein manifolds is in the very early paper of
Kobayashi [62].
Theorem 2.1. A complete regular Sasaki-Einstein manifold (S, g) of dimen-
sion (2n −1) is the total space of a principal U(1) bundle over a compact
K¨ahler-Einstein manifold (Z, h, ωZ) with positive Ricci curvature Rich =
2nh, which is the leaf space of the Reeb foliation Fξ. If S is simply-connected
then this U(1) bundle has ﬁrst Chern class −[nωZ/πI(Z)] = −c1(Z)/I(Z),
where I(Z) ∈Z>0 is the Fano index of Z.
Conversely, if (Z, h, ωZ) is a complete simply-connected K¨ahler-Einstein
manifold with positive Ricci curvature Rich = 2nh, then let π : S →Z
be the principal U(1) bundle with ﬁrst Chern class −c1(Z)/I(Z).
Then
g = π∗h + η ⊗η is a regular Sasaki-Einstein metric on the simply-connected
manifold S, where η is the connection 1-form on S with curvature dη =
2π∗ωZ.
Recall here:
Deﬁnition 2.2. A Fano manifold is a compact complex manifold Z with
positive ﬁrst Chern class c1(Z) > 0. The Fano index I(Z) is the largest
positive integer such that c1(Z)/I(Z) is an integral class in the group of
holomorphic line bundles Pic(Z) = H2(Z, Z) ∩H1,1(Z, R).
In particular, K¨ahler-Einstein manifolds with positive Ricci curvature
are Fano.
Notice that the principal U(1) bundle in Theorem 2.1 is that
associated to the line bundle K1/I(Z)
Z
, where KZ is the canonical line bundle
of Z. Also notice that by taking a Zm ⊂U(1) quotient of a simply-connected
S in Theorem 2.1, where U(1) acts via the free Reeb action, we also obtain
a regular Sasaki-Einstein manifold with π1(S/Zm) ∼= Zm; this is equivalent
to taking the mth power of the principal U(1) bundle, which has associated
line bundle Km/I(Z)
Z
. However, the Killing spinors on (S, g) guaranteed by
Theorem 1.14 are invariant under Zm only when m divides the Fano index
I(Z). Only in these cases is the quotient Sasaki-Einstein in the stronger
sense of admitting a real Killing spinor.
Via Theorem 2.1 the classiﬁcation of regular Sasaki-Einstein manifolds
eﬀectively reduces to classifying Fano K¨ahler-Einstein manifolds. This is a
SASAKI-EINSTEIN MANIFOLDS
17
rich and deep subject, which is still very much an active area of research.
Below we give a brief overview of some key results.
2.2. Homogeneous Sasaki-Einstein manifolds.
Deﬁnition 2.3. A Sasakian manifold S is said to be homogeneous if there is
a transitively acting group G of isometries preserving the Sasakian structure.
If S is compact, then G is necessarily a compact Lie group. We then
have the following theorem of [15]:
Theorem 2.4. Let (S, g′) be a complete homogeneous Sasakian manifold
with Ricg′ ≥ǫ > −2.
Then (S, g′) is a compact regular homogeneous
Sasakian manifold, and there is a homogeneous Sasaki-Einstein metric g
on S that is compatible with the underlying contact structure. Moreover, S
is the total space of a principal U(1) bundle over a generalized ﬂag mani-
fold K/P, equipped with its K¨ahler-Einstein metric. Via Theorem 2.1, the
converse is also true.
Recall here that a generalized ﬂag manifold K/P is a homogeneous space
where K is a complex semi-simple Lie group, and P is any complex sub-
group of K that contains a Borel subgroup (so that P is a parabolic sub-
group of K). It is well-known that K/P is Fano and admits a homogeneous
K¨ahler-Einstein metric [12]. Conversely, any compact homogeneous simply-
connected K¨ahler-Einstein manifold is a generalized ﬂag manifold. The met-
ric on K/P is G-invariant, where G is a maximal compact subgroup of K,
and one can write K/P = G/H for appropriate subgroup H.
In low dimensions Theorem 2.4 leads [14] to the following list, well-
known to supergravity theorists:
Corollary 2.5. Let (S, g) be a complete homogeneous Sasaki-Einstein man-
ifold of dimension 2n −1. Then S is a principal U(1) bundle over
(1) CP1 when n = 2,
(2) CP2 or CP1 × CP1 when n = 3,
(3) CP3, CP2 × CP1, CP1 × CP1 × CP1, SU(3)/T2, or the real Grass-
mannian Gr2(R5) of 2-planes in R5 when n = 4.
2.3. Regular Sasaki-Einstein 5-manifolds. As mentioned in the in-
troduction, regular Sasaki-Einstein 5-manifolds are classiﬁed [45, 9]. This is
thanks to the classiﬁcation of Fano K¨ahler-Einstein surfaces due to Tian-Yau
[99, 100, 103].
Theorem 2.6. Let (S, g) be a regular Sasaki-Einstein 5-manifold. Then
S = ˜S/Zm, where the universal cover ( ˜S, g) is one of the following:
(1) S5 equipped with its standard round metric. Here Z = CP2 equipped
with its standard Fubini-Study metric.
(2) The Stiefel manifold V2(R4) ∼= S2×S3 of 2-frames in R4. Here Z =
CP1 × CP1 equipped with the symmetric product of round metrics
on each CP1 ∼= S2.
18
JAMES SPARKS
(3) The total space Sk of the principal U(1) bundles Sk →Pk, for
3 ≤k ≤8, where Pk = CP2#kCP2 is the k-point blow-up of CP2.
For each complex structure on these del Pezzo surfaces there is a
unique K¨ahler-Einstein metric, up to automorphism [93, 99, 100,
103], and a corresponding unique Sasaki-Einstein metric g on Sk ∼=
#k
S2 × S3
. In particular, for 5 ≤k ≤8 by varying the complex
structure this gives a complex 2(k−4)-dimensional family of regular
Sasaki-Einstein structures.
Cases (1) and (2) are of course the 2 homogeneous spaces listed in (2)
of Corollary 2.5, and so the metrics are easily written down explicitly. The
Sasaki-Einstein metric in case (2) was ﬁrst noted by Tanno in [98], although
in the physics literature the result is often attributed to Romans [89]. In the
latter case the manifold is referred to as T 11, the T pq being homogeneous
Einstein metrics on principal U(1) bundles over CP1 × CP1 with Chern
numbers (p, q) ∈Z ⊕Z ∼= H2(CP1 × CP1, Z). This is a generalization of the
Kobayashi construction [62], and was further generalized to torus bundles by
Wang-Ziller in [109]. The corresponding Ricci-ﬂat K¨ahler cone over T 11 has
the complex structure of the quadric singularity {z2
1 +z2
2 +z2
3 +z2
4 = 0} ⊂C4
minus the isolated singular point at the origin. This hypersurface singularity
is called the “conifold” in the string theory literature, and there are literally
hundreds of papers that study diﬀerent aspects of string theory on this space.
The K¨ahler-Einstein metrics on del Pezzo surfaces in (3) are known to
exist, but are not known in explicit form. The complex structure moduli
simply correspond to moving the blown-up points.
The fact that Sk is
diﬀeomorphic to #k
S2 × S3
follows from Smale’s Theorem [95]:
Theorem 2.7. A compact simply-connected spin 5-manifold S with no tor-
sion in H2(S, Z) is diﬀeomorphic to #k
S2 × S3
.
The homotopy and homology groups of Sk are of course straightforward
to compute using their description as principal U(1) bundles over Pk.
By Theorem 1.14, in each case the simply-connected cover ( ˜S, g) admits
2 real Killing spinors. Only for m = 3 in case (1) and m = 2 in case (2) do
the Zm quotients also admit such Killing spinors [45].
2.4. Existence of K¨ahler-Einstein metrics. For a K¨ahler manifold
(Z, h, ω, J) the Einstein equation Rich = κh is of course equivalent to the
2-form equation ρh = κωh, where ρh = −i∂¯∂log det h denotes the Ricci form
of the metric h. Since the cohomology class [ρ] ∈H1,1(Z, R) of the Ricci
form equals 2πc1(Z), it follows that on such a K¨ahler-Einstein manifold
2πc1(Z) = κ[ω]. Notice that for κ = 0 Z is Calabi-Yau (c1(Z) = 0) and
there is no restriction on the K¨ahler class, while for κ > 0 or κ < 0 instead
Z must be either Fano or anti-Fano (c1(Z) < 0), respectively, and in either
case here the K¨ahler class is ﬁxed uniquely.
Suppose that ω = ωh is a K¨ahler 2-form on Z with κ[ω] = 2πc1(Z) ∈
H1,1(Z, R). By the ∂¯∂lemma, there exists a global real function f ∈C∞(Z)
SASAKI-EINSTEIN MANIFOLDS
19
such that
(2.1)
ρh −κωh = i∂¯∂f .
The function f is often called the discrepancy potential. It is unique up to
an additive constant, and the latter may be conveniently ﬁxed by requiring,
for example,
R
Z
ef −1

ωn−1
h
= 0, where dimC Z = n −1.
Notice that
f is essentially the same function f appearing in the proof of Proposition
1.10. (More precisely, the function there is the pull-back of f here under the
C∗= R>0 × U(1) quotient C(S) →Z for a regular Sasakian structure with
leaf space Z.)
On the other hand, if g is a K¨ahler-Einstein metric, with [ωg] = [ωh] and
ρg = κωg, then the ∂¯∂lemma again gives a real function φ ∈C∞(Z) such
that
(2.2)
ωg −ωh = i∂¯∂φ .
Thus ρh −ρg = i∂¯∂(f −κφ), or relating the volume forms as ωn−1
g
= eF ωn−1
h
with F ∈C∞(Z) equivalently
i∂¯∂F = i∂¯∂(f −κφ) .
This implies F = f −κφ + c with c a constant. Again, this may be ﬁxed by
requiring, for example,
(2.3)
Z
Z

ef−κφ −1

ωn−1
h
= 0 .
We have then shown the following:
Proposition 2.8. Let (Z, J) be a compact K¨ahler manifold, of dimension
dimC Z = n −1, with K¨ahler metrics h, g in the same K¨ahler class, [ωh] =
[ωg] ∈H1,1(Z, R), and with κ[ωh] = 2πc1(Z). Let f, φ ∈C∞(Z) be the
functions deﬁned via (2.1) and (2.2), and with the relative constant of f −κφ
ﬁxed by (2.3). Then the metric g is K¨ahler-Einstein with constant κ if and
only if φ satisﬁes the Monge-Amp`ere equation
ωn−1
g
= ef−κφωn−1
h
,
or equivalently
(2.4)
det

hi¯j +
∂2φ
∂zi∂¯zj

det hi¯j
= ef−κφ ,
where z1, . . . , zn−1 are local complex coordinates on Z.
For κ < 0 this problem was solved independently by Aubin [4] and Yau
[110]. Without loss of generality, we may rescale the metric so that κ = −1
and then state:
Theorem 2.9. Let (Z, J) be a compact K¨ahler manifold with c1(Z) < 0.
Then there exists a unique K¨ahler-Einstein metric with ρg = −ωg.
20
JAMES SPARKS
The proof relies on the Maximum Principle. The Calabi-Yau case κ = 0
is substantially harder, and was proven in Yau’s celebrated paper:
Theorem 2.10. Let (Z, J) be a compact K¨ahler manifold with c1(Z) = 0.
Then there exists a unique Ricci-ﬂat K¨ahler metric in each K¨ahler class.
On the other hand, the problem for κ > 0 is still open. In particular,
there are known obstructions to solving the Monge-Amp`ere equation (2.4)
in this case. On the other hand, it is known that if there is a solution, it
is unique up to automorphism [5]. In the remainder of this section we give
a very brief overview of the Fano κ > 0 case, referring the reader to the
literature for further details.
In [76] Matsushima proved that for a Fano K¨ahler-Einstein manifold the
complex Lie algebra a(Z) of holomorphic vector ﬁelds is the complexiﬁcation
of the Lie algebra of Killing vector ﬁelds. Since the isometry group of a com-
pact Riemannian manifold is a compact Lie group, in particular this implies
that a(Z) is necessarily reductive; that is, a(Z) = Z(a(Z)) ⊕[a(Z), a(Z)],
where Z(a(Z)) denotes the centre. The simplest such obstructed examples
are in fact the 1-point and 2-point blow-ups of CP2 that are not listed in
Theorem 2.6, despite these being Fano surfaces. Matsushima’s result implies
that the isometry group of a Fano K¨ahler-Einstein manifold is a maximal
compact subgroup of the automorphism group.
Another obstruction, also related to holomorphic vector ﬁelds on Z, is
the Futaki invariant of [47]. If ζ ∈a(Z) is a holomorphic vector ﬁeld then
deﬁne
(2.5)
F(ζ) =
Z
Z
ζ(f) ωn−1
h
,
where f is the discrepancy potential deﬁned via (2.1). The function F is
independent of the choice of K¨ahler metric h in the K¨ahler class [ωh], and
deﬁnes a Lie algebra homomorphism F : a(Z) →C. For this reason it is
also sometimes called the Futaki character. Moreover, Mabuchi [69] proved
that the nilpotent radical of a(Z) lies in ker F, so that F is completely
determined by its restriction to the maximal reductive subalgebra. Since F
is a Lie algebra character, it also vanishes on the derived algebra [a(Z), a(Z)],
and therefore the Futaki invariant is determined entirely by its restriction to
the centre of a(Z). In practice, F may be computed via localization; see, for
example, the formula in [102]. Clearly f is constant for a K¨ahler-Einstein
metric, and thus the Futaki invariant must vanish in this case. Indeed, both
the 1-point and 2-point blow-ups of CP2 also have non-zero Futaki invariants,
and are thus obstructed this way also. The Futaki invariant will turn out
to be closely related to a natural construction in Sasakian geometry, that
generalizes to the quasi-regular and irregular cases.
Since both obstructions above are related to the Lie algebra of holomor-
phic vector ﬁelds on the Fano Z, there was a conjecture that in the absence
of holomorphic vector ﬁelds there would be no obstruction to the existence
SASAKI-EINSTEIN MANIFOLDS
21
of a K¨ahler-Einstein metric. However, a counterexample was later given by
Tian in [101].
In fact it is currently believed that a Fano manifold Z admits a K¨ahler-
Einstein metric if and only if it is stable, in an appropriate geometric invari-
ant theory sense. This idea goes back to Yau [111], and has been developed
by Donaldson, Tian, and others. It is clearly beyond the scope of this article
to describe this still very active area of research. However, the basic idea
is to use K−k
Z
for k ≫0 to embed Z into a large complex projective space
CPNk via its space of sections (the Kodaira embedding). Then stability of
Z is taken in the geometric invariant theory sense, for the automorphisms
of these projective spaces, as k →∞. A stable orbit should contain a zero
of a corresponding moment map, and in the present case this amounts to
saying that by acting with an appropriate automorphism of CPNk a stable
Z can be moved to a balanced embedding, in the sense of Donaldson [40].
For a sequence of balanced embeddings, the pull-back of the Fubini-Study
metric on CPNk as k →∞should then approach the K¨ahler-Einstein metric
on Z. The precise notion of stability here is called K-stability.
In practice, even if the above stability conjecture was settled it is diﬃ-
cult to check in practice for a given Fano manifold. More practically, one
can sometimes prove existence of solutions to (2.4) in appropriate examples
using the continuity method.
Thus, for appropriate classes of examples,
one can often write down suﬃcient conditions for a solution, although these
conditions are in general not expected to be necessary.
This will be the
pragmatic approach followed in the next section when we come to discuss
the extension to quasi-regular Sasakian manifolds, or rather their associated
Fano K¨ahler-Einstein orbifolds.
However, there are two classes of examples in which necessary and suf-
ﬁcient conditions are known. The ﬁrst is the classiﬁcation of Fano K¨ahler-
Einstein surfaces already mentioned. One may describe this result by saying
that a Fano surface admits a K¨ahler-Einstein metric if and only if its Futaki
invariant is zero.
The second class of examples are the toric Fano man-
ifolds.
Here a complex (n −1)-manifold is said to be toric if there is a
biholomorphic (C∗)n−1 action with a dense open orbit. Then a toric Fano
manifold admits a K¨ahler-Einstein metric if and only if its Futaki invari-
ant is zero [108]. The K¨ahler-Einstein metric is invariant under the real
torus subgroup Tn−1 ⊂(C∗)n−1. We shall see that this result generalizes
to the quasi-regular and irregular Sasakian cases, and so postpone further
discussion to later in the article.
Otherwise, examples are somewhat sporadic (as will be the case also
in the next section).
As an example, the Fermat hypersurfaces Fd,n =
{zd
0 + · · · + zd
n = 0} ⊂CPn are Fano provided d ≤n, and Nadel [81]
has shown that these admit K¨ahler-Einstein metrics if n/2 ≤d ≤n. It
is straightforward to compute the homology groups of the corresponding
regular Sasaki-Einstein manifolds Sd,n [15]. In particular, in dimension 7
22
JAMES SPARKS
(n = 4) one ﬁnds examples of Sasaki-Einstein 7-manifolds with third Betti
numbers b3(S4,4) = 60, b3(S3,4) = 10 (notice S2,n corresponds to a quadric,
and is homogeneous).
Finally, we stress that in any given dimension there are only ﬁnitely
many (deformation classes of) Fano manifolds [65]. Thus there are only
ﬁnitely many K¨ahler-Einstein structures, and hence ﬁnitely many regular
Sasaki-Einstein structures, up to continuous deformations of the complex
structure on the K¨ahler-Einstein manifold.
This result is no longer true
when one passes to the orbifold category, or quasi-regular case.
