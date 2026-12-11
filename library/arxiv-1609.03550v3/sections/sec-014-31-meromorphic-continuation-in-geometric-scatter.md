---
doc_id: arxiv-1609.03550v3
doc_title: "MATHEMATICAL STUDY OF SCATTERING RESONANCES"
section_id: sec-014-31-meromorphic-continuation-in-geometric-scatter
section_title: "Meromorphic continuation in geometric scattering"
section_number: 3.1
pages: 38-45
source_pdf: 1609.03550v3.pdf
source_sha256: d9b63faf88f4c84d
toc_source: outline
doc_brief: "MATHEMATICAL STUDY OF SCATTERING RESONANCES — 25 sections: Front matter; Introduction; Motivation from quantum mechanics"
---
to continue the resolvent meromorphically across the spectrum using analytic Fredholm
theory. In §2.6 we presented the method of complex scaling which provides an eﬀective
meromorphic continuation in the sense that resonances are identiﬁed with eigenvalues
of non-self-adjoint Fredholm operators. As one can see already in the one dimensional
presentation that method is closely tied to the structure of the operator near inﬁnity.
With motivation coming from general relativity in physics (see §3.3) and from anal-
ysis on locally symmetric spaces it is natural to consider diﬀerent structures near in-
ﬁnity. Here we will discuss complete asymptotically hyperbolic Riemannian manifolds
modeled on the hyperbolic space near inﬁnity. For more general hyperbolic ends see
Guillarmou–Mazzeo [GM12] where meromorphy of the resolvent was established using
analytic Fredholm theory without providing an eﬀective meromorphic continuation as
deﬁned above. We also remark that complex scaling method is possible in the case of
manifolds with cusps. For a subtle application of that see a recent paper by Datchev
[Da16] where existence of arbitrarily wide resonance free strips for negative curvature
perturbations of ⟨z 7→z + 1⟩\H2 is established. For a recent analysis of a higher rank
symmetric spaces and references to earlier works see Mazzeo–Vasy [MV05],[MV07] and
Hilgert–Pasquale–Przebinda [HPP14].
SCATTERING RESONANCES
39
Figure 19.
Left: surfaces X(ℓ1, ℓ2, ℓ3) with three funnels determined by
lengths of the geodesic boundaries of the funnels (3.2) – see [Bo16, §16.2.1].
Right:
funneled tori Y (ℓ1, ℓ2, ϕ) parametrized by the length of the two
geodesics generating homotopy group of the torus and the angle between.
The left example has inﬁnity with three components; the right one with one
component.
A basic example of our class of manifolds is given by the hyperbolic space Hn, which
can be viewed as the open unit ball in Rn with the metric
g = 4
dw2
(1 −|w|2)2,
w ∈BRn(0, 1).
(3.1)
A more interesting family of examples is provided by convex co-compact hyperbolic sur-
faces, which are complete two-dimensional Riemannian manifolds of constant sectional
curvature −1 whose inﬁnite ends are funnels, that is they have the form
[0, ∞)v × S1
θ,
S1 = R/ℓZ, ℓ> 0;
g = dv2 + cosh2v dθ2.
(3.2)
Convex co-compact hyperbolic surfaces can be viewed as the quotients of H2 by certain
discrete subgroups of its isometry group PSL(2; R) [Bo16], and have profound appli-
cations in algebra and number theory – see for instance Bourgain–Gamburd–Sarnak
[BGS11]. Furthermore, they give fundamental examples of hyperbolic trapped sets and
are a model object to study the eﬀects of hyperbolic trapping on distribution of reso-
nances. Examples which will be discussed in §§3.2,§3.4 are shown in Figure 19.
The examples above are generalized as even asymptotically hyperbolic manifolds.
To deﬁne that class of manifolds, suppose that M is a compact manifold with boundary
∂M̸ = ∅of dimension n+1. We denote by M the interior of M. The Riemannian man-
ifold (M, g) is even asymptotically hyperbolic if there exist functions y′ ∈¯C∞(M; ∂M)
40
MACIEJ ZWORSKI
and y1 ∈¯C∞(M; (0, 2))7, y1|∂M = 0, dy1|∂M̸ = 0, such that
M ⊃y−1
1 ([0, 1)) ∋m 7→(y1(m), y′(m)) ∈[0, 1) × ∂M
(3.3)
is a diﬀeomorphism, and near ∂M the metric has the form,
g|y1≤ε = dy2
1 + h(y2
1)
y2
1
,
(3.4)
where [0, 1) ∋t 7→h(t), is a smooth family of Riemannian metrics on ∂M. For the
discussion of invariance of this deﬁnition and of its geometric meaning we refer to [DZ,
§5.1] and [Gu05, §2]. Here we will point out how it ﬁts with the two examples. For
(3.1) we have
g = 4
dw2
(1 −|w|2)2 = dy2
1 + h(y2
1)
y2
1
,
y1 := 2(1 −|w|)
1 + |w|
∈[0, 2),
y′ := w
|w| ∈Sn−1,
h(t) = (1 −t)2h0(y′, dy′),
(3.5)
where h0 is the standard metric on the unit sphere Sn−1. In the case of (3.2), we have
a coordinate system y on {v > 0}:
g = dv2 + cosh2v dθ2 = dy2
1 + h(y2
1)
y2
1
,
y1 = 2e−v ∈[0, 2),
y2 = θ ∈S1,
h(t) = (1 + t)2dy2
2.
(3.6)
Let −∆g ≥0 be the Laplace–Beltrami operator for the metric g. Since −∆g is a
self-adjoint operator, the spectrum is contained in [0, ∞) the operator −∆g −λ2 −(n
2)2
is invertible on H2(M, d volg) for Im λ > n
2. Hence we can deﬁne
R(λ) := (−∆g −λ2 −n2
4 )−1 : L2(M, dvolg) →H2(M, dvolg),
Im λ > n
2.
(3.7)
It turns out that R(λ) : L2 →H2 is meromorphic for Im λ > 0: the poles correspond
to L2 eigenvalues of −∆g and hence lie in i(0, n
2). A closely related standard fact is
that the continuous spectrum of −∆g is equal to [(n
2)2, ∞). This explains our “shifted”
convention in deﬁning R(λ).
Elliptic regularity shows that R(ζ) : ˙C∞(M) →C∞(M), Im λ > n/2.
Hence is
natural to consider meromorphic continuation of
R(λ) :
˙C∞(M) −→C∞(M),
λ ∈C.
(3.8)
That meromorphy was ﬁrst established for any asymptotically hyperbolic metric (that
is a metric of the form (3.4) but with h = h(y1)) by Mazzeo–Melrose [MM87]. Other
early contributions were made by Agmon [Ag86], Fay [Fa77], Lax–Phillips [LP82],
7Here we follow the notation of [H¨oIII, Appendix B] where ¯C∞(M; V ) denotes functions M →V ,
which are smoothly extendable across ∂M and ˙C∞(M; V ) functions which are extendable to smooth
functions supported in M.
SCATTERING RESONANCES
41
Mandouvalos [Ma88], Patterson [Pa75] and Perry [Pe89]. Guillarmou [Gu05] showed
that the evenness condition was needed for a global meromorphic continuation and
clariﬁed the construction given in [MM87].
All these arguments relied on analytic Fredholm theory (2.17) and did not provide
an eﬀective continuation in the sense §2.6. A recent breakthrough due to Vasy [Va13]
provided such eﬀective continuation by expressing R(λ) using P(λ)−1 where
λ 7→P(λ) is a holomorphic family of diﬀerential operators.
Hence, microlocal methods can now be used to prove results which were not available
before, for instance existence of resonance free strips for non-trapping metrics [Va12].
Other applications in the theory of resonances will be presented in §§3.2,3.4. Roughly
speaking, thanks to Vasy’s method we can now concentrate on the interaction region
where interesting dynamical phenomena occur and treat inﬁnity as a black box, almost
in the same way as complex scaling allowed us in the Euclidean case. (See Wunsch–
Zworski [WZ00] for a class of asymptotically Euclidean manifolds to which the method
of complex scaling also applies.) We also mention some applications not covered by
this survey: a quantitative version of Hawking radiation by Drouot [Dr15b], expo-
nential decay of waves in the Kerr–de Sitter case and the description of quasi-normal
modes for perturbations of Kerr–de Sitter black holes by Dyatlov [Dy11],[Dy15b], rig-
orous deﬁnition of quasi-normal modes for Kerr–Anti de Sitter black holes8 by Gannot
[Gan14]. The construction of the Fredholm family also plays a role in the study of
linear and non-linear scattering problems – see the works of Baskin–Vasy–Wunsch
[BVW15], Hintz–Vasy [HV15],[HV14b] and references given there. In particular, it is
important in the recent proof of nonlinear stability of Kerr–de Sitter black holes by
Hintz and Vasy [HV16].
We will follow the presentation of [Zw16a] and for simplicity will not consider the
semiclassical case. That of course is essential for applications and can be found in a
textbook presentation of [DZ, Chapter 5].
Let y′ ∈∂M denote the variable on ∂M. Then (3.4) implies that near ∂M, the
Laplacian has the form
−∆g = (y1Dy1)2 + i(n + y2
1γ(y2
1, y′))y1Dy1 −y2
1∆h(y2
1),
γ(t, y′) := −∂t¯h(t)/¯h(t),
¯h(t) := det h(t),
D := 1
i ∂.
(3.9)
Here ∆h(y2
1) is the Laplacian for the family of metrics on ∂M depending smoothly on
y2
1 and γ ∈C∞([0, 1] × ∂M). (The logarithmic derivative deﬁning γ is independent of
of the density on ∂M needed to deﬁne the determinant ¯h.)
8A related approach to meromorphic continuation, also motivated by the study of Anti-de Sitter
black holes, was independently developed by Warnick [Wa15]. It is based on physical space tech-
niques for hyperbolic equations and it also provides meromorphic continuation of resolvents for even
asymptotically hyperbolic metrics [Wa15, §7.5].
42
MACIEJ ZWORSKI
As established in [MM87] (see [Zw16a, §6] for a direct argument) the unique L2
solution, u, to (−∆g −λ2 −(n
2)2)u = f ∈˙C∞(M), Im λ > 0, satisﬁes
u = y
−iλ+ n
2
1
¯C∞(M)
and
y
iλ−n
2
1
u|y1<1 = F(y2
1, y′),
F ∈¯C∞([0, 1] × ∂M).
(3.10)
This suggests two things:
• in order to reduce the investigation to the study of regularity we should conju-
gate −∆g by the weight y
−iλ+ n
2
1
.
• the desired smoothness properties should be stronger in the sense that the
functions should be smooth in (y2
1, y′).
Motivated by this we calculate,
y
iλ−n
2
1
(−∆g −λ2 −(n
2)2)y
−iλ+ n
2
1
= x1P(λ),
x1 = y2
1,
x′ = y′, ,
(3.11)
where, near ∂M,
P(λ) = 4(x1D2
x1 −(λ + i)Dx1) −∆h + iγ(x)
 2x1Dx1 −λ −i n−1
2

.
(3.12)
We note that (3.11) makes sense globally since away from the boundary y1 is a smooth
non-zero function on M.
To deﬁne the operator P(λ) geometrically we introduce a new manifold using coor-
dinates (3.3) and x1 = y2
1 for y1 > 0:
X = [−1, 1]x1 × ∂M ⊔
 M \ y−1((0, 1))

.
(3.13)
We note that X1 := X ∩{x1 > 0} is diﬀeomorphic to M but X1 and M have diﬀerent
C∞-structures.
We can extend x1 →h(x1) to a family of smooth non-degenerate
metrics on ∂M on [−1, 1]. Using (3.9) that provides a natural extension of the function
γ appearing (3.11). If in local coordinates we deﬁne
dµg = ¯h(x)dx.
(3.14)
then with respect to L2 = L2(X, dµg) we have
P(λ)∗= P(¯λ).
(3.15)
To deﬁne spaces on which P(λ) is a Fredholm operator we recall the notation for
Sobolev spaces on manifolds with boundary. We denote by ¯Hs(X◦) the space of re-
strictions of elements of Hs on an extension of X across the boundary to the interior
of X.
Deﬁnition 3. We deﬁne the following Hilbert spaces
Ys := ¯Hs(X◦),
Xs := {u ∈Ys+1 : P(λ)u ∈Ys},
(3.16)
and the operator P(λ) : Xs →Ys, given by (3.11) and (3.12).
SCATTERING RESONANCES
43
Since the dependence on λ in P(λ) occurs only in lower order terms we can replace
P(λ) by P(0) in (3.16). Hence the deﬁnition of Xs is independent of λ.
Motivation: Since for x1 < 0 the operator P(λ) is hyperbolic with respect to the
surfaces x1 = a < 0 we can motivate Deﬁnition 3 as follows. Consider P = D2
x1 −D2
x2
on [−1, 0] × S1 and deﬁne
Ys := {u ∈¯Hs([−1, ∞) × S1) : supp u ⊂[−1, 0] × S1},
Xs := {u ∈Ys+1 : Pu ∈Ys}.
Then standard hyperbolic estimates – see for instance [H¨oIII, Theorem 23.2.4] – show
that for any s ∈R, the operator P : Xs →Ys is invertible. Roughly, the support
condition gives 0 initial values at x1 = 0 and hence Pu = f can be uniquely solved for
x1 < 0.
We can now state the result about mapping properties of P(λ):
Theorem 7. Let Xs, Ys be deﬁned in (3.16). Then for Im λ > −s −1
2 the operator
P(λ) : Xs →Ys, has the Fredholm property, that is dim{u ∈Xs : P(λ)u = 0} < ∞,
dim Ys/P(λ)Xs < ∞, and P(λ)Xs is closed.
Moreover for Im λ > 0, λ2 +(n
2)2 /∈Spec(−∆g) and s > −Im λ−1
2, P(λ) : Xs →Ys
is invertible. Hence, for s ∈R and Im λ > −s −1
2, λ 7→P(λ)−1 : Ys →Xs, is a
meromorphic family of operators with poles of ﬁnite rank.
In view of (3.11) this immediately recovers the results of Mazzeo–Melrose [MM87]
and Guillarmou [Gu05] in the case of even metrics (Guillarmou showed that for generic
non-even metrics global meromorphic continuation does not hold; he also showed that
the method of [MM87] does provide a meromorphic continuation to C \ −iN∗for all
asymptotically hyperbolic metrics and to C for the even ones):
Theorem 8. Suppose that (M, g) is an even asymptotically hyperbolic manifold and
that R(λ) is deﬁned by (3.7). Then R(λ) : ˙C∞(M) →C∞(M), continues meromorphi-
cally from Im λ > n
2 to C with poles of ﬁnite rank.
For self-contained proofs of these theorems we refer to [Zw16a], and for the semi-
classical version in the same spirit to [DZ, §5.6]. The general idea is to estimate u in
terms of P(λ)u with lower order corrections:
∥u∥¯Hs+1(X◦) ≤C∥P(λ)u∥¯Hs(X◦) + C∥χu∥H−N(X),
where χ ∈C∞
c (X◦), χ = 0 in x1 < −2δ, χ = 1 in x1 > −δ, δ > 0. That is done by
using ellipticity of P(λ) in x1 > δ, hyperbolicity of P(λ) in x1 < −δ and propagation
of singularities in the transition region x1 = 0 – see [Zw16a, §4,5].
The key propagation estimate used by Vasy [Va13] comes from the work of Melrose
on propagation estimates at radial points occurring in scattering on asymptotically
44
MACIEJ ZWORSKI
Euclidean spaces [Me94]. These estimates also play a role in applications of microlocal
methods to dynamical systems – see §4. Here we will only state one basic consequence
– see [Zw16a, §4, Remark 3]:
P(λ)u ∈¯C∞(X),
u ∈¯Hs+1(X),
s > −Im λ −1
2 =⇒u ∈¯C∞(X).
(3.17)
This means that above a threshold of regularity given by −Im λ + 1
2 the operator is
hypoelliptic and that
kerXs P(λ)̸ = {0},
s > −Im λ −1
2 ⇐⇒∃u ∈¯C∞(X), P(λ)u = 0.
(3.18)
This implies that resonant states, in the original coordinates, are characterized by
(−∆g −λ2 −(n
2)2)w = 0,
y
iλ−n
2
1
w ∈¯C∞(M),
(3.19)
which should be compared to (2.24).
Some understanding of (3.17) can be obtained as follows. Suppose we consider a
simpliﬁed operator P0(λ) = xD2
x −(λ + i)Dx, Then solutions of P0(λ)u = 0 are given
by
u(x) = a+xiλ
+ + a−xiλ
−+ b,
λ /∈−iN,
x ∈R.
Here we use the notation of [H¨oI, §3.2]. From [H¨oI, Example 7.1.17] we then see that
xiλ
± ∈H
−Im λ+ 1
2 −
loc
\ H
−Im λ+ 1
2
loc
. Hence,
u ∈¯Hs+1((−1, 1)),
s > −Im λ −1
2 =⇒a± = 0 =⇒u ∈¯C∞((−1, 1)).
This also shows that (3.17), and consequently Theorem 7, are essentially optimal.
The actual proof of (3.17) is based on the analysis of the Hamilton ﬂow of the
principal symbol of P(λ), x1ξ2
1 + |ξ′|2
h(x) ∈C∞(T ∗X), and of positive commutator
estimates depending on lower order terms – that is where the dependence on λ comes
from. For that we refer to [Zw16a, §4],[DZ, §E.5.2].
One weakness of the method lies in the fact that it provides eﬀective meromorphic
continuation only in strips, even though the resolvent is meromorphic in C. Hence,
results which involve larger regions (such as asymptotics of resonances for convex
obstacles [SZ99],[Ji15] where resonances lie in cubic regions, Im λ ∼−| Re λ|
1
3) are still
inaccessible in the setting of asymptotically hyperbolic manifolds (or even Hn \ O).
Analyticity near inﬁnity should play a role when larger regions are considered and
towards that aim we formulate a conjecture which could perhaps interest specialists in
analytic hypoellipticity. It is an analytic analogue of (3.17) and it also has a microlocal
version:
Conjecture 2. 9 Suppose that P(λ) is given by (3.12) and that near x1 = 0 the
coeﬃcients of P(λ) are real analytic. Let U be a suﬃciently small neighbourhood of
9After this survey ﬁrst appeared Conjecture 2 was proved by Zuily [Zu17] who used results of
Bolley–Camus [BC73] and Bolley–Camus–Hanouzet [BCH74]. These methods also showed analyticity
SCATTERING RESONANCES
45
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
∗
θ
E
G(h)
Figure 20.
The meromorphic continuation (3.21): The resonances of P are
identiﬁed with the eigenvalues the scaled operator Pθ constructed by a higher
dimensional version of the method presented in §2.6. Resonances are studied
near a ﬁxed energy level in a neighbourhood of size depending on h.
x1 = 0. Then,
P(λ)u ∈Cω(U),
u ∈Hs+1(U), s > −Im λ −1
2 =⇒u ∈Cω(U),
where Cω denotes the space of analytic functions.
We remark that in the analytic case the operator P(λ) belongs to the class of Fuch-
sian diﬀerential operators studied by Baouendi–Goulaouic [BG73] and that the con-
jecture is true for P(λ) = 4(x1D2
x1 −(λ + i)Dx1) −∆h, where h is a metric on ∂M,
independent of x1 and λ /∈−iN∗[LZ16].
