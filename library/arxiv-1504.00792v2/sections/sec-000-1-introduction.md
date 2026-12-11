---
doc_id: arxiv-1504.00792v2
doc_title: "TheZ-invariant massive Laplacian on isoradial graphs"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-6
source_pdf: arxiv-1504.00792v2.pdf
source_sha256: 349ccc47386dea85
toc_source: outline
---
An isoradial graph G = (V, E) is a planar embedded graph such that all faces are inscribable
in a circle of radius 1. In this paper we introduce a one-parameter family of massive Lapla-
cian operators (∆m(k))k∈[0,1) deﬁned on inﬁnite isoradial graphs, and study its remarkable
properties. The massive Laplacian operator ∆ m(k) : CV→ CV involves elliptic functions, it
is deﬁned by
(∆m(k)f)(x) =
∑
y∼x
ρ(θxy|k)[f(x)−f(y)] +m2(x|k)f(x), (1)
∗Laboratoire de Probabilit´ es et Mod` eles Al´ eatoires, Universit´ e Pierre et Marie Curie, 4 place
Jussieu, F-75005 Paris. Email: cedric.boutillier@upmc.fr
†Laboratoire d’Analyse et de Math´ ematiques Appliqu´ ees, Universit´ e Paris-Est Cr´ eteil, 61, avenue
du G´ en´ eral de Gaulle F-94010 Cr´ eteil. Email:beatrice.taupinart-de-tiliere@upec.fr
‡CNRS, Laboratoire de Math´ ematiques et Physique Th´ eorique, Universit´ e de Tours, Parc de Grand-
mont, F-37200 Tours. Email: kilian.raschel@lmpt.univ-tours.fr
1
arXiv:1504.00792v2  [math.PR]  16 Jan 2017
wherek∈ [0, 1) is the elliptic modulus, θxy =θxy 2K
π , the constant K =K(k) is the complete
elliptic integral of the ﬁrst kind, and θxy is an angle naturally assigned to the edge xy in the
isoradial embedding of G. The conductance ρ(θxy|k) and the mass m2(x|k) are given by
ρ(θxy|k) = sc(θxy|k), (2)
m2(x|k) =
∑
y∼x
[A(θxy|k)−ρ(θxy|k)], (3)
where sc is one of Jacobi’s twelve elliptic functions and the function A, related to integrals
of squared Jacobi elliptic functions, is deﬁned in Equation (8). More details are to be found
in Section 2.2.
The ﬁrst of the main results is an explicit formula for the inverse operator, namely for the
massive Green function Gm(k), see also Theorem 12 for a detailed version.
Theorem 1. Let G be an inﬁnite isoradial graph, and let k∈ (0, 1). Then, for every pair of
verticesx,y of G, the massive Green functionGm(k)(x,y ) has the following explicit expression:
Gm(k)(x,y ) = k′
4iπ
∫
Cx,y
e(x,y)(u|k)du, (4)
wherek′ =
√
1−k2, e(x,y)(·|k) is the discrete massive exponential function, Cx,y is a vertical
contour on the torus T(k) = C/(4KZ + 4iK′Z) whose direction is given by the angle of the
ray R− →xy.
Before describing the context of Theorem 1, let us give its main features.
• The discrete exponential function e(x,y)(·|k) is deﬁned in Section 3.3 using a path of
the embedded graph from x to y. This implies that the expression (4) for Gm(k)(x,y )
is local, meaning that it remains unchanged if the isoradial graph G is modiﬁed away
from a path from x to y. This is a remarkable fact since, when computing the inverse
of a discrete operator, one expects the geometry of the whole graph to be involved.
• There is no periodicity assumption on the graph G.
• The discrete massive exponential function is explicit and has a product structure; it
has identiﬁed poles, so that computations can be performed using the residue theorem,
see Appendix B for some examples.
• The explicit expression (4) is suitable for asymptotic analysis. Using a saddle-point
analysis, we prove explicit exponential decay of the Green function, see Theorem 14.
Context. Local formulas for inverse operators have ﬁrst been proved in [Ken02]. Kenyon
considers two operators on isoradial graphs: the Laplacian with conductances (tan( θe))e∈E
and the Kasteleyn operator arising from the bipartite dimer model with edge-weights (2 sin(θe)).
2
In the same vein, the ﬁrst two authors of this paper proved a local formula for the inverse
Kasteleyn operator of a non-bipartite dimer model corresponding to the critical Ising model
deﬁned on isoradial graphs [BdT10].
The two papers [Ken02, BdT10] have the common feature of considering critical models: the
polynomial decay of the inverse Kasteleyn operator proves that the bipartite dimer model is
indeed critical; Ising weights of [BdT10] have recently been proved to be critical [Li12, CD13,
Lis14]; Laplacian conductances are called critical (although it not so clear from [Ken02] why
they should be). This led to the belief that existence of a local formula for an inverse operator
is related to the geometric property of the embedded isoradial graph and criticality of the
underlying model. In this paper, we go further and prove a local formula for a one-parameter
family of non-critical models. Indeed, underlying the massive Laplacian is the model of
rooted spanning forests, which is not critical, as explained in Section 6.
The idea of the proof of the local formula for the inverse of the Laplacian operator ∆ given
in [Ken02] is the following: ﬁnd a one-parameter family of local complex-valued functions
in the kernel of ∆, deﬁne its inverse G as a contour integral of these functions against a
singular function, and choose the contour of integration in such a way that ∆ G = Id. The
problem is that this proof neither provides a way of choosing the weights of the operator, nor
a criterion for existence of a one-parameter family of local functions, nor a way to ﬁnd them,
if they exist. This is why one of the main contributions of this paper is to actually deﬁne a
one-parameter family of weights for the massive Laplacian, and to ﬁnd local functions in its
kernel, which allow to prove a local formula for its inverse.
Note that when the parameter k is equal to 0, the mass (3) is 0, the elliptic function sc( θ)
becomes tan(θ), and we recover the Laplacian considered in [Ken02]. In this case, the discrete
massive exponential function becomes the exponential function introduced in [Mer04] and
used in the local formula for the Green function of [Ken02].
Random rooted spanning forests. The massive Laplacian operator is naturally related
to the statistical mechanics model of rooted spanning forests. Indeed, when the graph G is
ﬁnite, by Kirchhoﬀ’s matrix-tree theorem, the determinant of ∆m(k) is the partition function
Zk
forest(G), i.e., the weighted sum of rooted spanning forests of G, whose weights depend on
the conductances (2) and masses (3). In Section 6, we prove the following results.
• Theorem 34 proves an explicit expression for an inﬁnite volume rooted spanning forest Boltz-
mann measure of the graph G, involving the massive Laplacian matrix and the massive Green
function of Theorem 1. The proof follows the approach of [BP93]. This measure inherits the
locality property of Theorem 1, i.e., the probability that a ﬁnite subset of edges/vertices
belongs to a rooted spanning forest is unchanged if the graph is modiﬁed away from this
subset.
• Assume that the inﬁnite isoradial graph G is Z2-periodic, and consider the natural exhaus-
tion (Gn = G/nZ2)n>1 of G by toroidal graphs. The free energy Fk
forest of the spanning forest
model is minus the exponential growth rate of the partition functionZk
forest(Gn), asn tends to
inﬁnity. We prove an explicit formula for Fk
forest, see also Theorem 36. It has the property of
3
not involving the combinatorics of the graph. Indeed it is a sum over edges of the graph G1 of
quantities only depending on the angle θe assigned to the edge e in the isoradial embedding.
Theorem 2. For every k∈ (0, 1), the free energy Fk
forest of the rooted spanning forest model
on the inﬁnite, Z2-periodic, isoradial graph G, is equal to:
Fk
forest =|V1|
∫ K
0
4H′(2θ) log sc(θ)dθ +
∑
e∈E1
∫ θe
0
2H(2θ) sc′(θ)
sc(θ) dθ, (5)
whereH is the function deﬁned in Equation (9).
• When k = 0, F 0
forest is equal to the normalized determinant of the Laplacian operator
of [Ken02]; it is also the free energy of the corresponding spanning tree model. Performing an
asymptotic expansion around k = 0 of (5), we prove in Theorem 38 that the rooted spanning
forest model has a second order phase transition at k = 0. In particular, this gives a proof
that the spanning tree model corresponding to the Laplacian considered in [Ken02] is indeed
critical. Note that the non-analyticity of the free energy at k = 0 does not come from that
of the weights or masses. Indeed, the latter are analytic around the origin, see Lemma 7.
• Recall that the inﬁnite volume rooted spanning forest Boltzmann measure inherits the local-
ity property of Theorem 1. From the point of view of statistical mechanics, this speciﬁc feature
is expected from models deﬁned on isoradial graphs that are Z-invariant. Although already
present in the work of Kenelly [Ken99] and Onsager [Ons44], the notion of Z-invariance has
been extensively developed by Baxter, see [Bax78, Bax86] and also [AYP02, PAY06, Ken04].
Z-invariance imposes a strong locality constraint on the model: invariance of the partition
function under star-triangle moves, see Figure 3 and Section 6.4.1 for deﬁnition, or equiv-
alently invariance of the probability measure under these moves. This suggests a locality
property of the measure, but it does not provide a way of ﬁnding explicit local formulas.
Using 3-dimensional consistency of the massive Laplacian operator (Proposition 8), we prove
the following, see also Theorem 41.
Theorem 3. For every k∈ [0, 1), the statistical mechanics model of rooted spanning forests
on isoradial graphs, with conductances (2) and masses (3), is Z-invariant.
The case of periodic isoradial graphs, Harnack curves of genus 1. Suppose further
that the isoradial graph G is Z2-periodic. The massive Laplacian characteristic polynomial ,
denotedP∆m(k)(z,w ), is the determinant of the matrix ∆m(k)(z,w ), which is the matrix of the
massive Laplacian ∆m(k) restricted to the graph G1 with extra weights z±1,w±1 along non
trivial cycles of the torus. Of particular interest is the zero locus of this polynomial, otherwise
known as the spectral curve of the massive Laplacian :Ck ={(z,w )∈ C2 :P∆m(k)(z,w ) = 0}.
We provide an explicit parametrization of this curve, and combining Proposition 21 and
Theorem 25, we prove that this curve has remarkable properties.
Theorem 4. For every k∈ (0, 1), the spectral curveCk of the massive Laplacian ∆m(k) is a
Harnack curve of genus 1.
4
This is reminiscent of the rational parametrization of critical dimer spectral curves on pe-
riodic, bipartite, isoradial graphs of [KO06], corresponding to the genus 0 case. We further
prove the following result, see also Theorem 26.
Theorem 5. Every Harnack curve with (z,w )↔ (z−1,w−1) symmetry arises as the spec-
tral curve of the characteristic polynomial of the massive Laplacian ∆m(k) on some periodic
isoradial graph, for some k∈ (0, 1).
This can be compared to the fact proved in [KO06] that any genus 0 Harnack curve, whose
amoeba contains the origin, is the spectral curve of a critical dimer model on a bipartite
isoradial graph.
Since the spectral curve Ck has genus 1, the amoeba’s complement has a single bounded
component. In Proposition 28, we prove that the area of the bounded component grows
continuously from 0 to∞ as k grows from 0 to 1.
Using the Fourier approach, the massive Green function can be expressed using the charac-
teristic polynomial. This approach also works for other choices of weights, and one cannot see
from the formula that the locality property is satisﬁed. In Section 5.5.1, we relate the Fourier
approach and Theorem 1 by proving that our choice of weights allow for an astonishing change
of variable. Note that this relation was not understood in the papers [Ken02, BdT11, dT07].
Outline of the paper.
• Section 2: Generalities . Review of main notions underlying the paper: isoradial
graphs and elliptic functions.
• Section 3: Massive Laplacian on isoradial graphs . Introduction of the one-
parameter family of massive Laplacian operators (∆ m(k)), depending on the elliptic
modulus k∈ [0, 1). Proof of 3-dimensional consistency. Deﬁnition of the discrete mas-
sive exponential function. Proof that it deﬁnes a family of massive harmonic functions.
• Section 4: Massive Green function on isoradial graphs . Theorem 12 proves the
local formula for the massive Green functionGm(k), and Theorem 14 proves asymptotic
exponential decay.
• Section 5: The case of Z2-periodic isoradial graphs . Deﬁnition of the charac-
teristic polynomial of the massive Laplacian operators, of the Newton polygon of the
characteristic polynomial. Proof of conﬁnement results for the Newton polygon. Deﬁ-
nition of the spectral curveCk and its amoeba. Explicit parametrization of the spectral
curve and proof that it has geometric genus 1. Theorem 25 shows that the spectral
curveCk is Harnack and Theorem 26 proves that every genus 1, Harnack curve with
(z,w )↔ (z−1,w−1) symmetry arises from such a massive Laplacian. Consequences of
the Harnack property on the amoeba of the spectral curve. Proof of the growth of the
area of the bounded component of the amoeba’s complement. Derivation of the local
5
formula of Theorem 12 from the Fourier approach. Asymptotics of the Green function
using the approach of [PW13].
