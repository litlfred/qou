---
doc_id: arxiv-1511.09168v2
doc_title: "MULTISPECIES TOTALLY ASYMMETRIC ZERO RANGE PROCESS"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 1-3
source_pdf: arxiv-1511.09168v2.pdf
source_sha256: 9523f56c49eba4c7
toc_source: outline
---
Zero range processes are stochastic dynamical systems modeling a variety of nonequilibrium
phenomena in biology, chemistry, economics, networks, physics, s ociology and so forth. In this
article and the next [19] we introduce and study a new zero range pr ocess on one-dimensional
(1D) periodic lattice of length L. There are n species of particles living on the sites with no
constraint on their occupation numbers. Particles within a site hop t o the left adjacent site or
remain unmoved under the condition that smaller species ones have t he priority to hop. We call it
n-species totally asymmetric zero range process (n-TAZRP), where TA refers to the unidirectional
move and ZR signiﬁes that the interaction of particles via the priority constraint works only among
those occupying the same departure site. A cheerful realization o f such a system is children’s play
along a circle divided into L segments. The species of particles are interpreted as ages of the
children. They are allowed to move forward to the next segment only when accompanying all the
strictly younger fellows than themselves to look after. As one may im agine from such an example
there is a general tendency of condensation, whose symptom is indeed observed in our TAZRP.
See Example 2.1.
There are several kinds of one-dimensional zero range processe s studied in the literature. They
are mostly one or two-species models. See for example [7, 22, 3] an d references therein. The
n-TAZRP in this article and [19] is the ﬁrst multispecies example which allow s an explicit matrix
product formula for the steady state probability for general n≥ 1. It possesses a number of
distinctive features summarized below.
(i) Our n-TAZRP is the image of a certain projection π from another stochastic system, the
n-line process (n-LP), which we also introduce in this paper. It has the steady state with uniform
probability distribution. Denoting their Markov matrices by HTAZRP and HLP respectively, we
have the intertwining relation
πHLP = HTAZRP π.
2 ATSUO KUNIBA, SHOUYA MARUYAMA, AND MASATO OKADO
The map π is a source of many intriguing features in our construction. It is rea lized as a composition
of a combinatorial R [21] of the quantum aﬃne algebra Uq( ˆslL) [5, 12]. The combinatorial R is a
bijection between ﬁnite sets called crystals and arises as a quantum R matrix at q = 0 [14, 15, 10].
Systematic use of the Yang-Baxter equation [1] satisﬁed by the co mbinatorial R is a key maneuver
in our working. In particular the projection π admits a queueing type description (Section 4.4)
analogous to the Ferrari-Martin algorithm [8] for the n-species totally asymmetric simple exclusion
process ( n-TASEP).
(ii) Our main result, Theorem 5.8, is a matrix product formula of the st eady state probability
of the conﬁguration ( σ1, . . . , σL) of the n-TAZRP:
P(σ1, . . . , σL) = Tr
(
Xσ1··· XσL
)
.
The operator Xσ assigned with a local state σ is a conﬁguration sum that can be viewed as a
corner transfer matrix [1] of a q = 0-oscillator valued vertex model. It acts on the n(n− 1)/2-fold
tensor product of the q = 0-oscillator Fock space. See (5.10). The Xσ can also be regarded as a
layer-to-layer transfer matrix of a 3D lattice model, and P(σ1, . . . , σL) is thereby interpreted as a
partition function of the 3D model with prism shape under a prescribed boundary cond ition.
(iii) By extending the setting to generic q, the corner transfer matrix Xσ is naturally embedded
into a layer-to-layer transfer matrix of a more general 3D lattice m odel. Then the most local hence
fundamental relation responsible for the steady state condition t urns out to be the tetrahedron
equation [25], which is a 3D generalization of the Yang-Baxter equation. The re sult reveals the 3D
integrability in the matrix product construction.
(iv) Our n-TAZRP is a model in which the “physical space” is of size L and the “internal space”
is of size n. In contrast, the internal symmetry of the combinatorial R is Uq=0( ˆslL) and the system
size of the corner transfer matrix is n. See Theorem 5.2. In particular the cyclic symmetry ZL of
the original lattice has been incorporated into the Dynkin diagram of the internal symmetry algebra
Uq( ˆslL). In this sense our approach captures the cross channel of the original problem where the
two kinds of spaces and symmetries are interchanged. It is a manife station of the rank-size duality
commonly recognized for a class of 3D systems associated with the t etrahedron equation [2, 20].
We stress that such a hidden 3D structure can be elucidated only by a systematic investigation on
the multispecies case n≥ 1. An alternative approach via the direct channel based on some ra nk n
internal symmetry algebra is yet to be undertaken.
(v) The whole story about the n-TAZRP in this paper and [19] is closely parallel with the recent
result on the n-TASEP by the authors [17, 18]. In fact the n-TAZRP and the n-TASEP turn out
to be the canonical sister models associated with the symmetric and the antisymmetric tensor
representations of Uq( ˆslL) at q = 0, respectively. The combinatorial R’s for both of them had been
obtained in [21]. In terms of the 3D picture, the two models are assoc iated with 3D R-operator
and the 3D L-operator, respectively. They are distinguished solutions to the t etrahedron equation
which have a rich background going back to the representation the ory of the quantized algebra of
functions [13]. See [2, 20, 16] and references therein.
In this paper we will demonstrate the features (i) and (ii) of combina torial nature mainly, and
leave the issue (iii) related to the tetrahedron equation to the subs equent paper [19]. Although the
main idea comes from the crystal base theory, a theory of quantu m groups at q = 0 [14, 10], the
article has been designed to be readable without knowledge of it.
In Section 2 the n-TAZRP is deﬁned and examples of the steady states are presente d. In Section
3 the n-line process is introduced on the set B(m) which is the crystal of the n-fold tensor product
of the symmetric tensor representation of Uq( ˆslL). It is shown that the steady state of the n-line
process has the uniform probability distribution (Theorem 3.6). In S ection 4 the projection π from
the n-line process to the n-TAZRP is constructed from a composition of the combinatorial R. It
is also described in terms of a multiple queueing type algorithm in Section 4.4, which contrasts
with the analogous procedure for TASEP [8, 17]. The steady state o f the n-TAZRP is the image
of the uniform state in the n-line process. In Section 5 a matrix product formula for the steady
MULTISPECIES TAZRP I 3
