---
doc_id: arxiv-1004.2461v2
doc_title: "Sasaki-Einstein Manifolds"
section_id: sec-005-6-obstructions
section_title: "Obstructions"
section_number: 6
pages: 45-52
source_pdf: 1004.2461v2.pdf
source_sha256: 102fe1d693aa6c10
toc_source: outline
doc_brief: "Sasaki-Einstein Manifolds — 9 sections: Front matter; Sasakian geometry; Regular Sasaki-Einstein manifolds"
---
6. Obstructions
6.1. The transverse Futaki invariant. A toric Sasaki-Einstein met-
ric has a Reeb vector ﬁeld ξ which is a critical point of the function I in
Proposition 5.6. The derivative of I is of course a linear map on a space
of holomorphic vector ﬁelds, and its vanishing is a necessary (and in the
toric case also suﬃcient) condition for existence of a Sasaki-Einstein met-
ric, or equivalently a transverse K¨ahler-Einstein metric for the foliation Fξ.
Given the discussion in section 2.4 it is then not surprising that the deriva-
tive of the function I is essentially a transverse Futaki invariant. This was
demonstrated in [75], although our discussion here follows more closely the
subsequent treatment in [48].
Throughout this section we suppose that we have Sasakian structure
S with Reeb foliation Fξ satisfying 0 < cB
1 ∈H1,1
B (Fξ) and 0 = c1(D) ∈
H2(S, R). Via Proposition 1.10 it is equivalent to say that, after a possible
D-homothetic transformation, we have 2πcB
1
= n[dη] ∈H1,1
B (Fξ) .
As-
suming also that S is simply-connected, then by Proposition 1.10 it is also
equivalent to say that the corresponding Stein space X = C(S) ∪{r = 0}
is Gorenstein with LξΩ= inΩ, where Ωis a nowhere zero holomorphic
(n, 0)-form on C(S).
Following [48] we begin with:
Deﬁnition 6.1. A complex vector ﬁeld ζ on a Sasakian manifold S is said
to be Hamiltonian holomorphic if
(1) its projection to each leaf space is a holomorphic vector ﬁeld; and
(2) the complex-valued function uζ ≡1
2η(ζ) satisﬁes
¯∂Buζ = −1
4iζdη .
Such a function uζ is called a Hamiltonian function.
If (x, z1, . . . , zn−1) are coordinates for a local foliation chart Uα then one
may write
ζ = η(ζ)∂x +
n−1
X
i=1
ζi∂zi −η
 n−1
X
i=1
ζi∂zi
!
∂x ,
where ζi are local basic holomorphic functions.
It is straightforward to see that ζ + iη(ζ)r∂r is then a holomorphic vec-
tor ﬁeld on C(S). A Hamiltonian holomorphic vector ﬁeld in the sense of
Deﬁnition 6.1 is precisely the orthogonal projection to S = {r = 1} of a
Hamiltonian holomorphic vector ﬁeld on the K¨ahler cone (C(S), ¯g, ω) whose
Hamiltonian function is basic and homogeneous degree zero under r∂r. As
pointed out in [48], the set of all Hamiltonian holomorphic vector ﬁelds is
a Lie algebra h.
Moreover, if the transverse K¨ahler metric has constant
scalar curvature then h is necessarily reductive [82]; this is a transverse
generalization of the Matsushima result mentioned in section 2.4.
Thus
46
JAMES SPARKS
the nilpotent radical of h acts as an obstruction to the existence of a trans-
verse constant scalar curvature K¨ahler metric, and in particular a transverse
K¨ahler-Einstein metric.
Since 2πcB
1 = n[dη], by the transverse ∂¯∂lemma there exists a discrep-
ancy potential f ∈C∞
B (S) such that
ρT −ndη = i∂B ¯∂Bf .
We may then deﬁne
(6.1)
F(ζ) =
Z
S
ζ(f) dµg .
Here the Riemannian measure is
(6.2)
dµg =
1
2n−1(n −1)! η ∧(dη)n−1 .
Compare this to the Futaki invariant (2.5): in the regular, or quasi-regular,
case (6.1) precisely reduces to (2.5) by integration over the U(1) Reeb ﬁbre,
up to an overall proportionality constant.
By following Futaki’s original
computation [47] it is not diﬃcult to show that F(ζ) is independent of the
transverse K¨ahler metric in the K¨ahler class [ωT ] = [1
2dη] ∈H1,1
B (Fξ). Thus
F : h →C is a linear function on h whose non-vanishing obstructs the
existence of a transverse K¨ahler-Einstein metric in the ﬁxed basic K¨ahler
class. This result was extended [48, 28] to obstructions to the existence of
Sasakian metrics with harmonic basic kth Chern form, again generalizing
the K¨ahler result to the transverse setting.
6.2. The relation to K¨ahler cones. The results of section 5 mo-
tivated the following set-up in [75].
Fix a complex manifold (C(S) ∼=
R>0 × S, J) where S is compact, with maximal torus Ts ⊂Aut(C(S), J).
Then let KCM(C(S), J) be the space of K¨ahler cone metrics on (C(S), J)
which are compatible with the complex structure J and such that Ts acts
Hamiltonianly (preserving constant r surfaces) with the Reeb vector ﬁeld
ξ ∈ts = Lie algebra of Ts. For each metric in KCM(C(S), J) there is then
an associated moment map given by
µ : C(S) →t∗
s ,
⟨µ, ζ⟩= 1
2r2η(ζ) .
The image is a strictly convex rational polyhedral cone [44], and moreover
all these cones are isomorphic for any metric in KCM(C(S), J). The toric
case is when the rank of the torus is maximal, s = n.
For any metric ¯g ∈KCM(C(S), J) we may consider the volume func-
tional
(6.3)
Vol : KCM(C(S), J) →R>0 ,
Vol(¯g) =
Z
S
dµg = vol(S, g) .
SASAKI-EINSTEIN MANIFOLDS
47
Here g is the Sasakian metric on S induced from the K¨ahler cone metric ¯g.
Alternatively, it is simple to see that
(6.4)
2n−1(n −1)! Vol(¯g) =
Z
C(S)
e−r2/2 dµ¯g =
Z
C(S)
e−r2/2 ωn
n! ,
where ω is the K¨ahler form for ¯g. Of course, the volume of the cone itself is
divergent, and the factor of exp(−r2/2) here acts as a convergence factor.
Since 1
2r2 is the Hamiltonian function for the Reeb vector ﬁeld ξ, the second
formula in (6.4) takes the form of a Duistermaat-Heckman integral [41, 42].
Corresponding localization formulae were discussed in [75], but we shall not
discuss this here. We then have the following from [75]:
Proposition 6.2. The functional Vol depends only on the Reeb vector ﬁeld
ξ.
This perhaps needs some clariﬁcation.
Via Proposition 1.4, any two
K¨ahler cone metrics ¯g, ¯g′ ∈KCM(C(S), J) with the same Reeb vector ﬁeld
ξ have corresponding contact forms related by
η′ = η + dc
Bφ ,
where φ ∈C∞
B (S) is basic with respect to Fξ. Notice that the K¨ahler cone
metrics will have K¨ahler potentials given by smooth functions r, r′, and
that these then give diﬀerent embeddings of S into C(S). Proposition 6.2
is proven by writing r′ = r exp(tφ/2) and showing that the derivative of Vol
with respect to t at t = 0 is zero, independently of the choice of φ ∈C∞
B (S).
We may next consider the derivatives of Vol [75]:
Proposition 6.3. The ﬁrst and second derivatives of Vol are given by
dVol(χ)
=
−n
Z
S
η(χ) dµg ,
(6.5)
d2Vol(χ1, χ2)
=
n(n + 1)
Z
S
η(χ1)η(χ2) dµg .
(6.6)
More formally, what we mean here by (6.5) is that we have a 1-parameter
family {¯g(t)}−ǫ<t<ǫ of K¨ahler cone metrics in KCM(C(S), J) with ¯g(0) = ¯g
and χ = dξ/dt |t=0. Then (6.5) is the derivative of Vol with respect to t at
t = 0. Similarly for the second derivative (6.6). Of course, these formulae
reduce to (5.7), (5.8), respectively, in the toric case. Also as in that case,
the second derivative formula implies that Vol is formally a strictly convex
function. Notice that setting χ = ξ in (6.5) implies that Vol is homogeneous
degree −n under a D-homothetic transformation with ξ 7→λξ.
Indeed,
(1.13) implies that η 7→λ−1η and hence the volume element (6.2) scales as
dµg 7→λ−ndµg.
Of course our interest is Ricci-ﬂat K¨ahler cones. If S is simply-connected,
which we assume for simplicity, then a necessary condition for (C(S), J) to
admit a compatible such metric is that there is a compatible nowhere zero
holomorphic (n, 0)-form Ω.
The analytic space X = C(S) ∪{r = 0} is
48
JAMES SPARKS
hence Gorenstein.
We then introduce the space KCM(C(S), Ω) as those
¯g ∈KCM(C(S), J) such that LξΩ= inΩ.
By Proposition 1.10, this is
equivalent to those ¯g for which [ρT ] = 2n[ωT ] ∈H1,1
B (Fξ), where ξ is the
associated Reeb vector ﬁeld for the K¨ahler cone metric ¯g.
As discussed
around Proposition 1.10, this is a necessary condition for a Sasaki-Einstein
metric. We then have the following from [75]:
Proposition 6.4. The Einstein-Hilbert action (5.5), interpreted as a func-
tional on the space KCM(C(S), Ω), depends only on the Reeb vector ﬁeld (in
the same sense as Proposition 6.2). Moreover,
(6.7)
I(¯g) = 4(n −1)Vol(¯g) ,
for ¯g ∈KCM(C(S), Ω).
Again, the proof is by direct calculation. Since a Ricci-ﬂat K¨ahler cone
metric is a critical point of I, the derivative of I is an obstruction. More
precisely, combining the last two Propositions gives:
Corollary 6.5. Let ¯g ∈KCM(C(S), Ω). Then a necessary condition to be
able to deform the corresponding Sasakian metric g on S via a transverse
K¨ahler deformation to a Sasaki-Einstein metric is that
(6.8)
Z
S
η(χ) dµg = 0
holds for all χ ∈ts satisfying LχΩ= 0.
By assumption, a vector ﬁeld χ ∈ts is holomorphic on the cone and
preserves the K¨ahler structure. The condition that it also preserves Ωguar-
antees we are varying within KCM(C(S), Ω), in accordance with Proposi-
tion 6.4. Since χ preserves r there is a corresponding Hamiltonian function
µχ given by µχ = ⟨µ, χ⟩= 1
2r2η(χ). Since also ξ ∈ts, in particular [ξ, χ] = 0
and it follows that µχ is a basic function of homogeneous degree zero under
r∂r. Thus by the comments after Deﬁnition 6.1, the orthogonal projection
to S of χ is a Hamiltonian holomorphic vector ﬁeld on S. Let us denote this
by p∗χ where p : C(S) →S is the projection.
In [75] it was shown that for χ as in Corollary 6.5
dVol(χ) = −n
Z
S
η(χ) dµg = −1
2
Z
S
p∗J(χ)(f) dµg = −1
2F(p∗J(χ)) ,
where F was deﬁned in (6.1). The proof in [75] used spin geometry, while
in [48] the same relation was obtained without using spinors.
Both are
quite elementary computations and we refer the reader to these references
for details.
Thus the Futaki invariant attains an interesting new interpretation when
lifted to Sasakian geometry: it is essentially the derivative of the Einstein-
Hilbert action for Sasakian metrics.
SASAKI-EINSTEIN MANIFOLDS
49
6.3. The Bishop and Lichnerowicz obstructions. We turn now to
two further simple obstructions [53] to the existence of a Ricci-ﬂat K¨ahler
cone metric. As in the previous section, we ﬁx a complex manifold (C(S) ∼=
R>0 × S, Ω), with S compact and Ωa nowhere zero holomorphic (n, 0)-form
on C(S). For example, we could take this to be the smooth part XF \{o} of
a weighted homogeneous hypersurface singularity, as in section 3.4. We will
suppose that ¯g ∈KCM(C(S), Ω) is a Ricci-ﬂat K¨ahler cone metric on C(S)
compatible with this structure, with some Reeb vector ﬁeld ξ, and aim to
show that under certain conditions we are led to a contradiction.
Recall from Proposition 6.2 that the Riemannian volume of a Sasakian
manifold induced from a choice of K¨ahler cone metric ¯g ∈KCM(C(S), Ω)
depends only on the Reeb vector ﬁeld ξ.
Here the underlying complex
manifold is regarded as ﬁxed. We may also understand this as follows:
Proposition 6.6. Suppose that ¯g ∈KCM(C(S), Ω) induces a regular or
quasi-regular Sasakian structure on S (simply-connected) with K¨ahler leaf
space Z. Then
(6.9)
vol(S, g)
vol(S2n−1, gstandard) = I(Z)
nn
Z
Z
c1(Z)n−1 ,
where I(Z) ∈Z>0 is the orbifold Fano index of Z and (S2n−1, gstandard) is
the standard round sphere.
The condition ¯g ∈KCM(C(S), Ω) implies that, in the regular or quasi-
regular case, [ρZ] = 2n[ω]Z ∈H1,1(Z, R). The above result then follows
since c1(Z) is represented by ρZ/2π. Notice also that we have integrated
over the Reeb U(1) ﬁbre. Here the simply-connected condition means that
the associated complex line orbibundle has ﬁrst Chern class −c1(Z)/I(Z),
as in Theorem 3.1, which determines the length of the generic Reeb S1 ﬁbre.
Note that vol(S2n−1, gstandard) = 2πn/(n −1)!.
In the regular or quasi-regular case, the independence of the volume of
transverse K¨ahler transformations follows simply because the volume of the
K¨ahler leaf space depends only on the K¨ahler class. On the other hand, this
is suﬃcient to prove the more general statement in Proposition 6.2 since the
space of quasi-regular Reeb vector ﬁelds in KCM(C(S), Ω) is dense in the
space of all possible Reeb vector ﬁelds. This is simply the statement that
an irregular Reeb vector ﬁeld corresponds to an irrational slope vector in ts,
while regular or quasi-regular Reeb vector ﬁelds are rational vectors in this
Lie algebra. The latter are dense of course.
Example 6.7. Our main class of examples will be the weighted homoge-
neous hypersurface singularities of section 3.4. Thus C(S) is the smooth
locus XF \ {o}, with Ωgiven by (3.10). If ¯g ∈KCM(C(S), Ω) with Reeb
vector ﬁeld generating the canonical U(1) ⊂C∗action given by the corre-
sponding weighted C∗action, then one can compute
(6.10)
vol(S, g) =
2d
w(n −1)!
π(|w| −d)
n
n
.
50
JAMES SPARKS
The reader should consult section 3.4 for a reminder of the deﬁnitions here.
One can prove (6.10) either by directly using (6.9), which was done in [11]
for the case of well-formed orbifolds (where all orbifold singularities have
complex codimension at least 2), or [53] using the methods developed in
[75].
We turn now to the related obstruction. Bishop’s theorem [13] implies
that for any (2n −1)-dimensional compact Einstein manifold (S, g) with
Ricg = 2(n −1)g we have
(6.11)
vol(S, g) ≤vol(S2n−1, gstandard) .
In the current set-up the left hand side depends only on the holomorphic
structure of the cone C(S) and Reeb vector ﬁeld ξ. If one picks a Reeb vector
ﬁeld and computes this using, for example, (6.9), and the result violates
(6.11), then there cannot be a Ricci-ﬂat K¨ahler cone metric on (C(S), Ω)
with ξ as Reeb vector ﬁeld.
Of course, it is not clear a priori that this condition can ever obstruct
existence in this way. However, Example 6.7 shows that the condition is not
vacuous. Combining (6.10) with (6.11) leads immediately to:
Theorem 6.8. The link of a weighted homogeneous hypersurface singularity
admits a compatible Sasaki-Einstein structure only if
d(|w| −d)n ≤wnn .
It is simple to write down inﬁnitely many examples of weighted homo-
geneous hypersurface singularities that violate this inequality. For example,
take F = z2
1 +z2
2+z2
3+zk
4. For k odd the link is diﬀeomorphic to S5, while for
k even it is diﬀeomorphic to S2 × S3. The Bishop inequality then obstructs
compatible Sasaki-Einstein structures on these links for all k > 20.
On the other hand, in [53] we conjectured more generally that for regular
Reeb vector ﬁelds the Bishop inequality never obstructs. This is equivalent
to the following conjecture about smooth Fano manifolds:
Conjecture 6.9. Let Z be a smooth Fano manifold of complex dimension
n −1 with Fano index I(Z) ∈Z>0. Then
I(Z)
Z
Z
c1(Z)n−1 ≤n
Z
CPn−1 c1(CPn−1)n−1 = nn ,
with equality if and only if Z = CPn−1.
This is related to, although slightly diﬀerent from, a standard conjecture
about Fano manifolds. For further details, see [53].
We turn next to another obstruction. To state this, ﬁx a K¨ahler cone
metric ¯g ∈KCM(C(S), Ω) with Reeb vector ﬁeld ξ and consider the eigen-
value equation
(6.12)
ξ(f) = iλf .
SASAKI-EINSTEIN MANIFOLDS
51
Here f : C(S) →C is a holomorphic function and we consider λ > 0.
The holomorphicity of f implies that f = rλu where u is a complex-valued
homogeneous degree zero function under r∂r, or in other words a complex-
valued function on S. Now on a K¨ahler manifold a holomorphic function
is in fact harmonic. That is ∆¯gf = 0, where ∆¯g denotes the Laplacian on
(C(S), ¯g) acting on functions. On the other hand, since ¯g = dr2 + r2g is a
cone we have
∆¯g = r−2∆g −r−2n+1∂r
r2n−1∂r

,
and so (6.12) implies that
∆gu = νu ,
where
(6.13)
ν = λ(λ + 2(n −1)) .
In other words, a holomorphic function f on C(S) with deﬁnite weight λ, as
in (6.12), leads automatically to an eigenfunction of the Laplacian ∆g = d∗d
on (S, g) acting on functions.
We again appeal to a classical estimate in Riemmanian geometry. Sup-
pose that (S, g) is a compact Einstein manifold with Ricg = 2(n −1)g. The
ﬁrst non-zero eigenvalue ν1 > 0 of ∆g is bounded from below
ν1 ≥2n −1 .
This is Lichnerowicz’s theorem [68]. Moreover, equality holds if and only if
(S, g) is isometric to the round sphere (S2n−1, gstandard) [83]. From (6.13)
we immediately see that for holomorphic functions f on C(S) of weight λ
under ξ, Lichnerowicz’s bound becomes λ ≥1. This leads to another poten-
tial holomorphic obstruction to the existence of Sasaki-Einstein structures.
Again, a priori it is not clear whether or not this will ever serve as an ob-
struction. In fact for regular Sasakian structures one can prove [53] this
condition is always trivial. This follows from the fact that I(Z) ≤n for any
smooth Fano Z of complex dimension n −1.
However, there exist plenty of obstructed quasi-regular examples:
Theorem 6.10. The link of a weighted homogeneous hypersurface singular-
ity admits a compatible Sasaki-Einstein structure only if
|w| −d ≤nwmin .
Here wmin is the smallest weight. Moreover, this bound can be saturated
if and only if (C(S), ¯g) is Cn \ {0} with its ﬂat metric. Notice this result
is precisely the necessary direction in Theorem 3.10. As another example,
consider again the case F = z2
1 + z2
2 + z2
3 + zk
4. The coordinate z4 has Reeb
weight λ = 6/(k+2), which obstructs for all k > 4. For k = 4 we have λ = 1,
but since in this case the link is diﬀeomorphic to S2 × S3 the Obata result
[83] obstructs this marginal case also. In fact these examples are interesting
because the compact Lie group SO(3) × U(1) is an automorphism group
of the complex cone and acts with cohomogeneity one on the link.
The
52
JAMES SPARKS
Matsushima result implies this will be the isometry group of any Sasaki-
Einstein metric, and then Theorem 4.2 in fact also rules out all k ≥3.
Indeed, notice that k = 1 corresponds to the round S5 while k = 2 is the
homogeneous Sasaki-Einstein structure on S2 × S3. The reader will ﬁnd
further interesting examples in [53].
Very recently it has been shown in [33] that for weighted homogeneous
hypersurface singularities the Lichnerowicz condition obstructs if the Bishop
condition obstructs. More precisely:
Theorem 6.11. Let w0, . . . , wn, d be positive real numbers such that
d (|w| −d)n > wnn ,
and d < |w|, where |w| = Pn
i=0 wi, w = Qn
i=0 wi. Then |w| −d > nwmin.
In particular, this shows that Conjecture 6.9 is true for smooth Fanos
realized as hypersurfaces in weighted projective spaces.
As a ﬁnal comment, we note that more generally the Lichnerowicz ob-
struction involves holomorphic functions on (C(S), Ω) of small weight with
respect to ξ, whereas the Bishop obstruction is a statement about the vol-
ume of (S, g), which is determined by the asymptotic growth of holomorphic
functions on C(S), analogously to Weyl’s asymptotic formula [11, 53].
