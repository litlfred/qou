---
doc_id: arxiv-gr-qc-9710007v1
doc_title: "arXiv:gr-qc/9710007v1 1 Oct 1997"
section_id: sec-000-abstract
section_title: "Abstract"
section_number: null
pages: 1-8
source_pdf: ashtekar-baez-corichi-krasnov-1998-quantum-geometry-bh-entropy.pdf
source_sha256: 772406d719a30e8b
toc_source: inferred
---
A ‘black hole sector’ of non-perturbative canonical quantum gravity is
introduced.
The quantum black hole degrees of freedom are shown to be
described by a Chern-Simons ﬁeld theory on the horizon. It is shown that
the entropy of a large non-rotating black hole is proportional to its horizon
area. The constant of proportionality depends upon the Immirzi parameter,
which ﬁxes the spectrum of the area operator in loop quantum gravity; an
appropriate choice of this parameter gives the Bekenstein-Hawking formula
S = A/4ℓ2
P .
With the same choice of the Immirzi parameter, this result
also holds for black holes carrying electric or dilatonic charge, which are not
necessarily near extremal.
PACS: 04.60.-m, 04.70.Dy
Typeset using REVTEX
1
The statistical mechanical origin of black hole entropy has drawn a great deal of attention
recently (for reviews, see for example [1–3]). Most of the work based on string theory has
focused on the extremal and near extremal cases. The purpose of this letter is to introduce a
new framework, based on non-perturbative quantum gravity [4,5], that enables one to treat
general black holes in four dimensions.
The basic ideas can be summarized as follows. We ﬁrst introduce a sector of the classical
theory that corresponds to isolated, non-rotating black holes and ﬁnd the associated phase
space description.
Then we quantize the resulting phase space.
Finally, we isolate the
quantum states that describe the geometry of the horizon. It is these degrees of freedom that
account for the black hole entropy in our approach. We ﬁnd that the statistical mechanical
entropy of the black hole is proportional to its horizon area.
Recently, non-perturbative techniques have led to a quantum theory of geometry in which
operators corresponding to lengths, areas and volumes have discrete spectra. Of particular
interest are the spin network states associated with graphs in 3-space with edges labelled
by spins j = 1
2, 1, . . . and vertices labelled by intertwining operators [6,7]. If a single edge
punctures a 2-surface transversely, it contributes an area proportional to
q
j(j + 1) [8,9].
Over the last two years, this picture led to certain constructions which in turn inspired the
present work. First, while working with a space-time region with boundary in Euclidean
general relativity with non-zero cosmological constant, Smolin [10] was led to introduce
gravitational surface states which could be identiﬁed with the states of the SU(2) Chern-
Simons theory on a surface with punctures. Second, Rovelli [11], motivated by the work
of Krasnov [12], estimated the number of spin-network states which endow a 2-sphere with
a given, large area and applied this estimate to black hole horizons. Third, Krasnov [13]
proposed to combine the two sets of ideas by introducing certain boundary conditions on
regions bounded by 2-spheres. Finally, Carlip’s [1] considerations of surface states in the
context of three dimensional black holes also played a suggestive role in the classical part of
our treatment.
Let us begin with uncharged, non-rotating black holes. A sector of the classical phase
space corresponding to an isolated, non-rotating black hole can be constructed as follows.
Consider the manifold (with boundary) representing the asymptotic region of FIG. 1. We
refer to the outer boundary as I and the inner boundary as H. Our dynamical ﬁelds are
a soldering form σAA′
a
for SL(2, C) spinors and an SL(2, C) connection AaAB [4,14]. (In a
classical solution, gab = σAA′
a
σbAA′ is the Lorentzian space-time metric and AaAB is the self-
dual connection that operates only on unprimed spinors.) On I, ﬁelds are required to satisfy
the standard asymptotically ﬂat boundary conditions. The conditions on H, on the other
hand, are more subtle and will be discussed in detail elsewhere. The key requirements are:
i) H be a null surface with respect to the metric gab; ii) On a ‘ﬁnite patch’ ∆of H, the area
of any cross-section be a constant, AS, the Weyl spinor be of Petrov type 2-2 and its only
non-zero component, Ψ2, be given by Ψ2 = 2π/AS; and, iii) the 2-ﬂats on ∆, orthogonal to
the two principal null directions of the Weyl tensor span 2-spheres and the pull-back of the
connection Aa to these 2-spheres be real.
In what follows, we focus only on the part ∆of H and the corresponding region M of the
spacetime (see FIG. 1). Roughly, condition ii) implies that there is no gravitational radiation
falling into ∆(i.e., the black hole is ‘isolated’ there) while the ﬁrst part of iii) implies that
2
it is ‘non-rotating’. The three conditions together imply that, on partial Cauchy surfaces
(such as M) that intersect ∆in the preferred 2-spheres, the 2-spheres are marginally outer
trapped surfaces.
These boundary conditions have been extracted from the geometrical
structure available at the Schwarzschild horizon. However, we do not require staticity and
allow gravitational waves in the exterior region. Therefore, our phase space will be inﬁnite
dimensional; the boundary conditions are quite weak.
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
0000
∆
M
H
M
I
FIG. 1. Example of a spacetime of interest.
However, these boundary conditions are strong enough to imply that the variational
principle is well deﬁned. More precisely, we can add to the standard self-dual action [14]
a surface term so that the total action is functionally diﬀerentiable and yields precisely
Einstein equations:
S(σ, A) = −
i
8πG
Z
M
Tr (Σ ∧F)
−
i
8πG
AS
4π
Z
∆
Tr

A ∧dA + 2
3A ∧A ∧A

.
(1)
Here ΣAB
ab
= 2σ[aAA′
σb]A′B while FabAB is the curvature of the connection A, and G is
Newton’s constant. (Throughout we have set c = ¯h = 1.) Note that the required surface
term is precisely the action of Chern-Simons theory. It is straightforward to cast the theory
into Hamiltonian form. The basic phase space variables are the restrictions of Σ and A to
the spatial hypersurface M with a boundary S. (Vector densities, dual to the pull-back of Σ,
are the familiar density weighted triads.) Unfortunately, the restriction to M of the self-dual
connection A is a complex valued SU(2) connection and the functional analysis required to
handle complex connections in quantum theory is not yet fully developed.
Therefore, at this stage, it is easier to make a transformation to real variables [15].
On M, A can be expressed in terms of real ﬁelds as Aa = Γa −iKa, where Γ is the 3-
dimensional spin connection compatible with the triad ﬁeld and K is the extrinsic curvature
of M. This suggests [16] that we introduce real phase space variables γAa := Γa −γKa and
γΣab := (1/γ)Σab, where γ is a positive real number known as Immirzi parameter. Then,
our boundary conditions imply that the phase space consists of real ﬁelds (γAa, γΣab) that
are asymptotically ﬂat at inﬁnity and satisfy the following condition at S:
3
γF AB
ab = −2πγ
AS
γΣAB
ab ,
(2)
where underbars denote pull-backs to S. This in turn implies that the restriction of γAa to
S yields a reducible connection, i.e., one satisfying Dar = 0 for some ‘radial’ internal vector
r. Although it is not necessary to do so, for technical simplicity, we ﬁx r on S using the
SU(2) gauge freedom. Then the gauge group on the boundary is reduced to U(1) and only
the r component of (2) is non-trivial.
On this manifestly real phase space, the symplectic structure derived from (1) is given
by
Ω|(γA,γΣ) ((δγA, δγΣ), (δγA′, δγΣ′)) =
1
8πG
Z
M
Tr [δγΣ ∧δγA′ −δγΣ′ ∧δγA]
(3)
−k
2π
I
S
Tr [δγA ∧δγA′] ,
where
k =
AS
8πγG
(4)
is later identiﬁed with the level of the Chern-Simons theory. Up to a numerical coeﬃcient, k
is simply the area of the horizon of black hole measured in the units of Planck area ℓ2
P = G
[13]. Note that, in addition to the familiar volume term, the symplectic structure has a
surface term which coincides with the symplectic structure of the Chern-Simons theory.
The theory has three sets of ﬁrst class constraints. A careful analysis shows that they
generate the following gauge transformations: i) SU(2) internal rotations that reduce to
U(1) rotations preserving a ﬁxed vector r on the boundary S; ii) spatial diﬀeomorphisms
that leave S invariant; and, iii) canonical transformations generated by the scalar constraint
with lapse ﬁelds approaching zero at spatial inﬁnity and on S. Somewhat surprisingly, it
turns out that condition (2), the pull-back to S of the type 2-2 requirement, ensures full
gauge invariance on the boundary. Without it, as in the case of the scalar constraint, only
the internal rotations whose generators vanish on S could be regarded as gauge.
It is intuitively clear that not all the degrees of freedom described by ﬁelds γA, γΣ are
relevant to the problem of black hole entropy. In particular, there are ‘volume’ degrees of
freedom in the theory corresponding to gravitational waves far away from ∆which should
not be taken into account as genuine black hole degrees of freedom. The ‘surface’ degrees of
freedom describing the geometry of the horizon S have a diﬀerent status. It has often been
argued (see, e.g., [3] and references therein) that it is the degrees of freedom ‘living on the
horizon’ that should account for the entropy. We adopt this viewpoint in our approach.
In the classical theory that we have described, the volume and surface degrees of freedom
cannot be separated: all ﬁelds on S are determined by ﬁelds in the interior of M by continuity.
However, in the quantum theory, the ﬁelds describing geometry become discontinuous in
certain precise sense [6], and the ﬁelds on S are no longer determined by ﬁelds in M; in
this case there are independent degrees of freedom ‘living’ on the boundary. These surface
degrees of freedom are the ones that account for black hole entropy in our approach.
4
To quantize the theory, we ﬁrst construct a Hilbert space HV of ‘volume’ states and a
Hilbert space HS of ‘surface’ states, and then impose constraints on HV ⊗HS to obtain the
space of physical states. We take HV to consist of certain square-integrable functions on the
space of generalized SU(2) connections [6] on M modulo gauge transformations that are the
identity on S. The form of the Hilbert space HS of surface states is motivated by the fact
that in the quantum theory we wish to impose the boundary condition (2) as an operator
equation. That is, given a spin network state ΨV in HV and a state ΨS in HS, the quantum
version of the r component of equation (2) should read
(1
N2πγ
AS
ˆF ab · r + ˆΣab · r
N
1) ΨV
N
ΨS = 0
(5)
The structure of this equation implies that ΨV and ΨB should be eigenstates of ˆΣab · r and
ˆF ab · r respectively. Now, the ‘polymer nature’ of quantum geometry in M implies that
eigenvalues of ˆΣab · r are distributional, given by [9]
8πℓ2
P
X
i
jiδ2(x, pi)ηab ℓ2
P
(6)
for some points pi on S, where ji are half-integers, δ2 is the delta distribution on S, ηab
the Levi-Civita density on S and ℓP the Planck length. Therefore, (5) implies that the
surface states ΨS have support only on generalized connections that are everywhere ﬂat
except at a ﬁnite number of points pi. It turns out that such generalized connections can
be identiﬁed with ordinary connections with distributional curvature.
Since the surface
symplectic structure is that of Chern-Simons theory, for any ﬁxed choice
P = {(p1, jp1), . . . , (pn, jpn)}
of points in S labelled by spins, we wish HS to have a subspace given by the space of states
of U(1) Chern-Simons theory on a sphere with punctures p labelled by spins jp. The total
space HS is the direct sum of these subspaces.
Note now that (k/2π)ˆF is the generator of internal rotations in Chern-Simons theory.
Thus, the meaning of (5) turns out to be rather simple: it ensures that the volume and
surface states are ‘coupled’ in precisely the correct way so that the total state is invariant
under U(1) internal rotations at S. The remaining constraints require that the states be
invariant under diﬀeomorphisms of M that leave S invariant and under motions generated
by the Hamiltonian constraint smeared with any lapse ﬁeld that vanishes at S. Thus, the
following physical picture emerges. For each set P of ﬁnitely many punctures p labelled by
spins jp, there is a subspace HV
P of volume states having a basis given by open spin networks
whose edges intersect S only at these punctures, where they are labeled by the spins jp.
Similarly there is a subspace HS
P consisting of quantum states of U(1) Chern-Simons theory
on the punctured surface S. The total physical Hilbert space is given by:
Hphy =
L
P
h
HV
P ⊗HS
P
i
Gauge
,
where ‘Gauge’ means internal SU(2) rotations that reduce to U(1) on S, diﬀeomorphisms
preserving S, and the motions generated by the Hamiltonian constraint. The quotient by
5
diﬀeomorphisms identiﬁes any two Hilbert spaces associated with sets P that can be mapped
into another by a diﬀeomorphism on S. Thus, what matters is only the spins labelling
punctures, not the locations of individual punctures. Unfortunately, we do not have yet a
complete control over the quantum Hamiltonian constraint, despite the recent progress on
this front [17]. To proceed, we make a rather weak assumption about the quantum dynamics:
namely, that generically there is at least one solution of this constraint in HV
P ⊗HS
P for any
set P of punctures labelled by spins.
We are not interested in this full Hilbert space since it includes, e.g., states of gravita-
tional waves far away from ∆. Rather, we wish to consider only states of the horizon of
a black hole with area A. Thus we trace over the ‘volume’ states to construct an density
matrix ρbh describing a maximal-entropy mixture of surface states for which the area of the
horizon lies in the range AS ± ℓ2
P. The statistical mechanical black hole entropy is then
given by Sbh = −Trρbh ln ρbh. As usual, this can be computed simply by counting states:
Sbh = ln Nbh where Nbh is the number of Chern-Simons surface states satisfying the area
constraint.
Fortunately, the eigenvalues of the area operator are explicitly known. For the case now
under consideration, they are given by [8]:
8πγℓ2
P
X
p
q
jp(jp + 1)
(7)
where jp are the spins labelling the punctures. Using this and the fact (from Chern Simons
theory) that for a large number of punctures the dimension of HS
P grows as
dimHS
P ∼
Y
jp∈P
(2jp + 1),
(8)
it is straightforward to calculate the entropy. For large A it is given by
Sbh =
γ0
4ℓ2
Pγ AS,
γ0 = ln 2
π
√
3,
where the appearance of γ can be traced back directly to the formula for the eigenvalues of
the area operator, (7). Thus, in the limit of large area, the entropy is proportional to the
area of the horizon. If we set γ = γ0, the statistical mechanical entropy is given precisely by
the Bekenstein-Hawking formula.
Are there independent checks on this preferred value? The answer is in the aﬃrmative.
One can carry out this calculation for Reissner-Nordstrom as well as dilatonic black holes. A
priori it could have happened that, to obtain the Bekenstein-Hawking value, one would have
to re-adjust the Immirzi parameter for each value of the electric or dilatonic charge. This
does not happen. The entropy is still given by (9) and hence by the Bekenstein-Hawking
value when γ = γ0.
To summarize, we ﬁrst introduced a black hole sector of the gravitational phase space and
then quantized it using the by now well-developed framework of non-perturbative quantum
gravity together with results from Chern-Simons theory.
We found that the entropy is
proportional to the area irrespective of the value of the Immirzi parameter γ and that a
single choice of γ yields the Bekenstein-Hawking coeﬃcient irrespective of the parameters
labeling the non-rotating black hole.
6
We conclude with a few remarks:
i) One can show [16] that diﬀerent values of γ correspond to diﬀerent ‘sectors’, that is, uni-
tarily inequivalent representations of the canonical commutation relations. The spectrum
of the area operator is diﬀerent in each representation. As usual in such situations, the
‘correct’ sector can only be singled out by additional input (see, for example, the analogous
ambiguity in the loop quantization of Maxwell theory [18]). The Bekenstein-Hawking cal-
culation can be regarded as serving this purpose. However, the full signiﬁcance of γ is yet
to be understood.
ii) A detailed calculation shows that the states which dominate the counting correspond to
punctures all of which have labels j = 1/2. Thus, there is a curious similarity between our
detailed results and John Wheeler’s “It from Bit” picture [20] of the origin of black hole
entropy.
iii) So far, we have only considered non-rotating black holes. However, the basic ideas un-
derlying this framework apply also to the rotating case.
iv) Our approach provides only an ‘eﬀective’ description of a quantum black hole, for we ﬁrst
isolated a black hole sector classically and then quantized that sector. The issue of extracting
this sector from a complete theory of quantum gravity is yet to be explored. Nonetheless, it
is rather striking that subtle results from quite diﬀerent areas — classical general relativity,
quantum geometry and Chern-Simons theory — ﬁt tightly without a mismatch to provide a
coherent picture of the microstates of a black hole. The detailed implications of this picture
for the black hole evaporation process are now being explored [19].
Acknowledgements: We are grateful to Don Marolf and Carlo Rovelli for their com-
ments.
This work was supported in part by the NSF grant PHY95-14240 and by the
Eberly research funds of Penn State. AA, JB and KK acknowledge support from the Erwin
Schr¨odinger Institute for Mathematical Sciences. AC was supported by DGAPA of UNAM.
7
