---
doc_id: arxiv-1706.08520
doc_title: "Operator bases, S-matrices, and their partition functions"
section_id: sec-000-pages-1-5
section_title: "pages 1-5"
pages: 1-5
source_file: JHEP102017199.pdf.txt
source_sha256: ac22c2d0e3ec11f1
toc_source: none (split by page, agent manual ingest)
text_source: supplied-text
doc_brief: "Operator bases, S-matrices, and their partition functions — 19 sections: pages 1-5; pages 6-10; pages 11-15"
---
JHEP10(2017)199
Published for SISSA by Springer
Received: July 7, 2017
Accepted: October 6, 2017
Published: October 27, 2017
Operator bases, S-matrices, and their partition
functions
Brian Henning,a Xiaochuan Lu,b Tom Meliac,d,e and Hitoshi Murayamac,d,e
aDepartment of Physics, Yale University,
New Haven, Connecticut 06511, U.S.A.
bDepartment of Physics, University of California,
Davis, California 95616, U.S.A.
cDepartment of Physics, University of California,
Berkeley, California 94720, U.S.A.
dTheoretical Physics Group, Lawrence Berkeley National Laboratory,
Berkeley, California 94720, U.S.A.
eKavli Institute for the Physics and Mathematics of the Universe (WPI),
Todai Institutes for Advanced Study, University of Tokyo,
Kashiwa 277-8583, Japan
E-mail: brian.henning@yale.edu, xclu@ucdavis.edu, tmelia@lbl.gov,
hitoshi.murayama@ipmu.jp
Abstract: Relativistic quantum systems that admit scattering experiments are quantitatively described by effective field theories, where S-matrix kinematics and symmetry
considerations are encoded in the operator spectrum of the EFT. In this paper we use the
S-matrix to derive the structure of the EFT operator basis, providing complementary descriptions in (i) position space utilizing the conformal algebra and cohomology and (ii) momentum space via an algebraic formulation in terms of a ring of momenta with kinematics
implemented as an ideal. These frameworks systematically handle redundancies associated
with equations of motion (on-shell) and integration by parts (momentum conservation).
We introduce a partition function, termed the Hilbert series, to enumerate the operator basis — correspondingly, the S-matrix — and derive a matrix integral expression
to compute the Hilbert series. The expression is general, easily applied in any spacetime
dimension, with arbitrary field content and (linearly realized) symmetries.
In addition to counting, we discuss construction of the basis. Simple algorithms follow
from the algebraic formulation in momentum space. We explicitly compute the basis for
operators involving up to n = 5 scalar fields. This construction universally applies to
fields with spin, since the operator basis for scalars encodes the momentum dependence of
n-point amplitudes.
Open Access, 
c The Authors.
Article funded by SCOAP3.
https://doi.org/10.1007/JHEP10(2017)199

JHEP10(2017)199
We discuss in detail the operator basis for non-linearly realized symmetries. In the
presence of massless particles, there is freedom to impose additional structure on the Smatrix in the form of soft limits. The most na¨ıve implementation for massless scalars leads
to the operator basis for pions, which we confirm using the standard CCWZ formulation
for non-linear realizations.
Although primarily discussed in the language of EFT, some of our results — conceptual
and quantitative — may be of broader use in studying conformal field theories as well as
the AdS/CFT correspondence.
Keywords: Effective Field Theories, Differential and Algebraic Geometry, Scattering
Amplitudes
ArXiv ePrint: 1706.08520

JHEP10(2017)199
Contents
1 Introduction 1
2 The operator basis 6
2.1 Single particle modules 6
2.2 The operator basis via cohomology and conformal representation theory 9
2.3 The operator basis as Feynman rules 10
2.4 Non-linear realizations 12
2.5 Gauge symmetries, topological terms and discrete spacetime symmetries 13
2.6 A partition function for the operator basis 14
3 Conformal representations and characters 14
3.1 Unitary conformal representations 15
3.2 Character formulae 17
3.3 Character orthogonality 21
3.4 Summary 22
4 Counting operators: Hilbert series 23
4.1 Deriving a matrix integral formula for the Hilbert series 24
4.2 Multiple fields and internal symmetries 29
4.3 Parity invariance: from SO(d) to O(d) 30
4.4 Reweighting and summary of main formulas 33
5 Constructing operators: kinematic polynomial rings 35
5.1 Polynomial ring in particle momenta 35
5.2 Tour of the four point ring 39
5.3 Interpreting the ring in terms of operators and amplitudes 42
5.4 Constructing the basis at higher n: generators and algebraic properties 43
5.4.1 The Cohen-Macaulay property 43
5.4.2 A set of primary invariants in the absence of Gram conditions 47
5.4.3 Relationship between J and K 47
5.4.4 Generalizations with spin 47
5.5 Conformal primaries and elements of MG
n,K
48
5.6 Algorithms for operator construction and the n = 5 basis 49
5.6.1 The n = 5 operator basis 51
5.7 Summary 54
6 Applications and examples of Hilbert series 54
6.1 Hilbert series for a real scalar field in d = 4 55
6.2 Closed form Hilbert series for n distinguishable scalars in d = 2, 3 57
6.3 Hilbert series for spinning particles 61
6.4 Quantifying the effects of EOM, IBP, and Gram redundancy 64
– i –

JHEP10(2017)199
7 Non-linear realizations 65
7.1 Linearly transforming building blocks 66
7.2 Computing the Hilbert series 68
7.3 Summary 72
8 Discussion 73
A Character formulae for classical Lie groups 75
B Weyl integration formula 79
B.1 A simplification when f(g) is Weyl invariant 82
B.2 The measures for the classical Lie groups 83
C Parity 84
C.1 Representations and characters of O(2r) 84
C.2 Understanding the parity odd character: folding so2r 86
C.3 Hilbert series with parity 89
C.4 Examples 92
D Computation of ∆H 94
E Hilbert series for C[s12, s13, s14, s23, s24, s34]
S4 96
F Counting helicity amplitudes 97
G EOM for non-linear realizations 102
1 Introduction
The basic tenets of S-matrix theory and effective field theory are equivalent: the starting
point is to take assumed particle content and parameterize all possible scattering experiments. This is dictated by kinematics and symmetry principles. In the context of effective
field theory (EFT), this parameterization is embodied in the operator basis K of the EFT,
which is defined to be the set of all operators that lead to physically distinct phenomena.
The purpose of this work is to formalize the rules governing the operator basis and
investigate the structure they induce on K. By considering the set K in its own right, we
are aiming to get as much mileage from kinematics and selection rules as possible before
addressing specific dynamics. At a practical level, as well as imposing Lorentz invariance
(and other internal symmetries), it amounts to dealing with redundancies associated with
equations of motion (EOM) and total derivatives (also called integration by parts (IBP)
redundancies). At a more fundamental level, we are accounting for Poincar´e covariance of
single particle states together with Poincar´e invariance of the S-matrix.
– 1 –

JHEP10(2017)199
We focus on the exploration of operator bases in a wide class of relativistic EFTs in
d ≥ 2 spacetime dimensions. Our main purpose is to introduce and develop a number of
systematic methods to deal with EOM and IBP redundancies at all orders in the EFT
expansion. This treatment of course also provides a standard procedure to determine
low-order terms of an operator basis, a continuing topic of interest for various relativistic
phenomenological theories as experimental energy and precision thresholds are crossed.
One basic and very useful means of studying the operator basis is to consider the
partition function on K
H = TrKwb =
X
O∈K
wb

O

, (1.1)
where wb is some weighting function. We call H the Hilbert series of the operator basis, or
simply Hilbert series for short. The Hilbert series is a counting function, just as the usual
physical partition function (path integral) counts states in the Hilbert space weighted by
e
−βE. In many ways, the Hilbert series can be thought of as a partition function of the Smatrix. Loosely speaking, it captures the rank of the S-matrix by enumerating independent
observables. Hilbert series will play a central role in our study of operator bases.
Effective field theory is a description of the S-matrix, and as such can address questions
concerning the use of general physical principles to derive and implement — bootstrap —
consistency conditions with the goal of probing physical observables. A revival of older Smatrix theory ideas, e.g. [1], in the past 25 years has seen remarkable, useful, and beautiful
results based on unitarity and causality (for recent reviews see e.g. [2, 3]). Similar types of
general considerations, also discussed last century [4–6], found concrete implementation in
d > 2 CFTs a decade ago [7], spawning the modern CFT bootstrap program (see e.g. [8] for
an overview). The AdS/CFT correspondence [9] has demonstrated underlying connections
between these two areas [10–25].
More concretely, the AdS/CFT correspondence in the flat space limit of AdS indicates
that there is a (not entirely understood) correspondence between d-dimensional scattering
amplitudes and (d − 1)-dimensional conformal correlators [10, 26–28]. In [10] it was shown
that solutions to the crossing equations for scalar four point functions in CFTd−1 are in
one-to-one correspondence with operators in d-dimensions consisting of four scalar fields
and derivatives. In our analysis, this set is described by M4 in eq. (2.12), whose solution is
(see section 5) a freely generated ring in st + su + tu and stu where (s, t, u) are the usual
Mandelstam variables. The initial clue in [10] was a counting argument, that showed the
number of objects in M4 is the same as the number of solutions to the crossing equations.
The Hilbert series techniques developed in this paper allow an easy and straightforward
calculation of determining the numbers of operators in more general cases, and simple
algorithms we present aid in their explicit construction.
In a similar vein, when an n-point conformal correlator involves spinning objects, the
correlator is first decomposed into tensor structures which then multiply functions of the
conformal-cross ratios [29]. The number of such tensor structures is the same as the number
of such structures for corresponding n-point amplitudes in one higher dimension [29–32].
A general procedure for counting the tensor structures was recently given in [32]. Our
Hilbert series techniques capture this information and more: they account for not only the
– 2 –

JHEP10(2017)199
tensor structures but also the Mandelstam invariants (which serve as generators that can
be applied an infinite number of times, and appear as denominators in the Hilbert series),
as well as secondary invariants which can be used only once.1
At a superficial level, EFT may also offer some novelty in connecting modern amplitude and CFT ideas simply by the language typically used to discuss EFTs: EFTs are
frequently formulated in position space and discussed in terms of operators — similar to
CFT (largely on account of the operator-state correspondence) — while the actual physical
object described by the EFT is the S-matrix.
EFTs are very good at clearly isolating relevant degrees of freedom — this has given
birth to an entire zoo of EFTs in high energy physics, e.g. chiral lagrangians, HQET,
SCET, SM EFT, etc. In most discussions, however, EFTs are truncated (for very good
practical reasons), which can mask analytic properties. One hope in studying the entire set
of operators, embodied in K, is that it elucidates analytic properties more clearly. On the
other hand, the remarkable success of EFT is a serious hint that truncation is quantitatively
sensible, potentially even for studying strongly coupled field theories [33, 34].
Our presentation is somewhat lengthy — as well as containing new results and techniques, it also exhibits a number of self-contained, heuristic, and physics-oriented derivations of existing results in the (mainly mathematics) literature. The following summary
aims to both clarify the structure of this paper, and to make the distinction between new
results and new derivations/interpretations of known results; for the reader’s convenience,
separate summaries are included at the end of sections 3–7 to tabulate more detailed and
explicit results and formulae from each section. Section 2 aims to establish the logic of
operator bases from physical principles, as well as provide the reader with an overview of
the main ideas we present in the bulk of this work.
Section 2: the operator basis. The operator basis follows from the construction of
the S-matrix. We introduce what we term ‘single particle modules’, which consist of all
possible Lorentz spin operators that interpolate an asymptotic single particle state. In
essence, these modules are an abstraction of a field along with a tower of its derivatives
modulo EOM by definition. From this perspective, it is clear the EOM redundancy is
simply an on-shell condition; it is precisely this EOM — as used in LSZ reduction —
which provides the freedom to perform field redefinitions [35–37]. We subsequently build
operators via (tensor) products of these modules, thus accounting for EOM redundancy
across the operator basis.
Establishing the operator basis along this line of reasoning has distinct advantages.
It derives the rules governing K using on-shell quantities, bypassing the introduction of a
Lagrangian.2 This is not merely some pleasing alternative viewpoint — it often clarifies
the validity and use of certain rules. One example is the use of the free-field EOM. Another
is why covariant derivatives behave as commuting objects in our analysis. Both these rules
1For example, something containing the epsilon tensor, like µ1...µd
p
µ1
1
· · · p
µd
d
, only appears once since
two epsilon tensors multiplied together can be decomposed into products of the metric.
2Note that we are only advocating the idea of conceptually divorcing operator content (kinematics) from
Wilson coefficients (dynamics). The first can, and should, be established with only physical quantities. For
the latter, the Lagrangian remains an indispensable tool.
– 3 –

JHEP10(2017)199
are obvious from the perspective that Dkφ interpolates a single particle state. Moreover,
this picture allows us to give a physical derivation of the Hilbert series, which is outlined
at the end of section 2.
We then give an overview of the new techniques we use to further impose IBP. We find
three mathematical formulations for doing so, in terms of
(1) cohomology (O ∈ K are co-closed but not co-exact 0-forms),
(2) conformal representation theory (O ∈ K are scalar conformal primaries),
(3) an algebraic description (O ∈ K are elements of certain kinematic polynomial rings).
While all three formulations have been introduced at some level in our previous
work [38, 39], they are presented in full detail and in greater generality here.
Next, we discuss the treatment of linearly realized internal symmetries, covariant
derivatives, and topological terms; some of this methodology was pioneered in [40], and
also presented in [39]. A question about soft limits naturally leads to non-linearly realized
internal symmetries; we give an overview of what this implies for the operator basis and
take it up in full in section 7.
Section 3: conformal representations and characters. This section reviews results
in the representation theory of the conformal group in d dimensions necessary for treating
IBP via formulation (2) mentioned above. The use of character formulae for irreducible
representations of the conformal group is of particular importance. The treatment of conformal characters in d dimensions was worked out by Dolan in [41] and we have relied
heavily on this reference. However, we present a largely self-contained version for our purposes that elaborates on derivations and includes physical intuitions that supplement [41].
As character theory plays an important role in our analysis, we note here that
appendix A tabulates character formulae for the classical Lie groups. In appendix B we
derive the Weyl integration formula and provide the measures for the classical Lie groups.
While these results are textbook material, the treatment of the Weyl integral formula is
aimed to be more physics-oriented than that which is usually encountered.
Section 4: counting operators: Hilbert series. A new and central result of this work
is a matrix integral (group integral) formula for the Hilbert series of an operator basis, in
d ≥ 2 dimensions, eq. (4.16). The use of conformal representation theory — formulation
(2) — to handle IBP redundancy allows us to obtain a complete derivation of the Hilbert
series. This treatment is valid when the single particle modules form representations of the
conformal group — this encompasses a large class of EFTs that includes gauge theories
in four dimensions, and in particular the SM EFT. This was the approach used (but only
outlined) in d = 4 in our previous work [39] where we gave the application to the SM
EFT at mass dimension > 4; here we show how to derive the Hilbert series in arbitrary
spacetime dimension, including relevant operators with mass dimension ≤ d.
More precisely, we write H = H0 + ∆H, and present a matrix integral for H0; ∆H
corresponds to a finite number of operators not properly accounted for in H0. It is only
– 4 –

JHEP10(2017)199
in formulation (2), when the single particle modules correspond to unitary representations of the conformal group, that we are able to derive an explicit formula for ∆H. In
the general case, where the single particle modules are not unitary representations of the
conformal group, we emphasize that H0 is valid and relatively straightforward to derive
(see section 2 for a physical derivation, and section 7 for a derivation utilizing differential
forms). Moreover, our observations indicate that ∆H only pertains to certain marginal or
relevant operators — the cohomology picture allows us to understand its structure more
clearly which we discuss in section 7.
Hilbert series have been previously used in the particle physics literature to study flavor
invariants [42]. They were adapted in the two papers [40, 43] to deal with the problem of
finding Lorentz invariant operators involving multiple types of field, but only for the subset
of the operator basis where no more than one derivative appears in an operator. Hilbert
series for enumerating independent operators with any number of derivatives were studied
first for scalar EFTs in 0+ 1 dimensions in ref. [38], and for the Standard Model (SM) EFT
in ref. [39]. They have since found application in non-relativistic EFTs [44, 45]. Counting
of conformal primaries in free CFTs in d = 4 has also been addressed using topological
field theory [46].
We also explain in detail how to impose parity on the operator basis — moving from
SO(d) to O(d) invariance. Previous documentation of the character theory of the parity
odd and even pieces of O(d) can be found, contained to a few pages, in Weyl’s original
work [47]. We expand upon this, including a self-contained discussion on the ‘folding’ of a
Dynkin diagram, which explains the — at first mysterious — appearance of the sp algebra
in d = 2r dimensions. Many of these details are contained in appendix C.
Section 5: constructing operators: kinematic polynomial rings. This section
develops an algebraic description — formulation (3) — in order to explicitly build the
operator basis. The basic idea is to construct a ring in momentum whose elements are
Feyman rules. EOM and IBP redundancies manifest as kinematic constraints of on-shell
conditions and momentum conservation — they are implemented as an ideal in the ring
of momenta. As we shall see, the Hilbert series is an indispensable tool towards explicitly
constructing the operator basis: many algorithms (as well as human intuition) for finding
a basis rely on input that comes from the Hilbert series.
After giving a precise definition of the rings relevant for an operator basis involving
scalar fields, we use four point kinematics to showcase various aspects of the effects of
dimensionality, parity, and particle indistinguishability on the construction of the operators,
and we reflect on the connection to constructing physical scattering amplitudes. We then
prove some general properties of the rings (that they are Cohen-Macaulay), and discuss the
universal properties and application of these scalar rings to cases involving spin. We provide
a connection between the elements of the ring and conformal primaries, and finally detail
a construction algorithm which we use to construct the ring with five point kinematics in
the case of indistinguishable scalars.
The application of commutative algebra to the IBP problem was first explored in our
previous work in d = 1 dimension [38]. In this paper we elucidate the algebraic modules
– 5 –

JHEP10(2017)199
(quotient rings in particle momenta) that form the operator bases of EFTs in d ≥ 2
dimensions, given in eq. (5.15), thus providing a significant generalization of [38].
Section 6: applications and examples of Hilbert series. In this section we present
some novel calculations using our developed framework. Common to all of these examples
is how the Hilbert series reveals structure in the operator basis, such as primary and
secondary invariants (generators), information on relations between invariants (spacetime
rank conditions — termed Gram conditions — are particularly interesting), etc.. The case
studies are: section 6.1, studying Hilbert series for real scalar field in d = 4 dimensions,
and the impact of indistinguishability on the structure of the operator basis; section 6.2,
deriving a closed form expression for the Hilbert series of distinguishable scalars in d = 2, 3
dimensions, where Gram conditions are more readily understood; section 6.3, exploring
Hilbert series with spinning particles, in particular the relation to those involving only scalar
particles, and how this provides information on the tensor decomposition of scattering
amplitudes of spin; and section 6.4, quantifying how much EOM, IBP, and Gram conditions
“cut down” the operator basis (EOM and IBP give polynomial reductions, Gram constraints
give exponential reduction).
Section 7: non-linear realizations. In this section we show how to include invariance
of the operator basis under non-linearly realized internal symmetry groups. We follow
a linearization procedure, `a la CCZW [37, 48], and use this to give an identification of
the single particle modules. Having constructed this module (and thus dealt with EOM),
we appeal to formulation (1) and use Hodge theory to address the IBP redundancy. The
Hilbert series takes a form very similar to the case where the single particle modules coincide
with conformal irreps; here, however, we appeal to Hodge theory to determine (what turn
out to be) the relevant and marginal operators belonging to ∆H.
We conclude with a short discussion in section 8.
2 The operator basis
Under some mild physical assumptions, at low enough energies a relativistic system is
described either by an interacting CFT or an infrared free theory. We are concerned with
the latter, and we look to build the EFT to describe the S-matrix. We proceed on this
route by imposing the consequences of Poincar´e symmetry.
2.1 Single particle modules
Assume that we are given a set of particles that we have asymptotic access to — i.e. these
are particles which can be part of in and out states in scattering experiments. The single
particle states are specified by their mass m2 = p
2
, spin under the relevant little group, and
other possible internal quantum numbers. Let |p σi denote such a state with spin σ (for
now, we ignore other possible quantum numbers for simplicity of discussion). Following the
standard pathway to field theory [49], local fields Φl(x) are constructed which interpolate
this single particle state
h0|Φl(x)|p σi ∼ U
σ
l
(p)e
−ip·x
, (2.1)
– 6 –

JHEP10(2017)199
where l is some unspecified Lorentz index structure. Up to some normalization (hence the
∼ in the above equation), the right hand side is determined purely by properties of |p σi
under Poincar´e transformations. In turn, this dictates the field equation(s) obeyed by Φl(x).
There are many — in fact, infinite — different types of interpolating fields; equivalently,
there is an entire set of distinct wavefunctions U
σ
l
(p) consistent with locality. To capture
the most general set of local interactions, we must take all distinct interpolating fields.
The different types of interpolating fields are not mysterious. There is some basic
field φl which has a minimum number of Lorentz indices to specify the spin component
σ. Beyond this, the only available object on the r.h.s. of (2.1) is the momentum pµ,
corresponding to derivatives acting on φl. Importantly, these derivatives can only be added
in a manner consistent with the field equations obeyed by φl(x). It is worth elaborating
on this point. From
h0|φl(x)|p σi ∼ u
σ
l
(p)e
−ip·x
, (2.2)
and assuming φl(x) is linear in the creation operator a
†
p,σ, the field equations can be
determined via consistency with |p σi → U(Λ, a)|p σi with U(Λ, a) a Poincar´e transformation [49]. Specifically, every field obeys a Klein-Gordon equation due to the on-shell
condition p
2 = m2
; fields with spin will have a transverse condition p
µuσ
µ... = 0; and
spinning, massless fields have further constraints in the form of Bianchi identities. Taken
together, they are relativistic wave equations [50]. Because |p σi is an asymptotic particle
state, these look like free-field equations of motion but involve the physical mass m. They
are structurally equivalent to the linearized equation of motion obtained from the field
theory Lagrangian.3
We define the single particle module Rφlto be the set of all distinct interpolating
fields for |p σi, i.e. Rφlconsists of φl(x) together with an infinite tower of derivatives on
top of φl modulo EOM. Equivalently, Rφlcan be represented by the set of wavefunctions
{U
σ
l
(p)}. The correspondence between these two representations — interpolating fields
Φl(x) versus wavefunctions U
σ
l
(p) — is eq. (2.1), which is simply the starting point for
the familiar correspondence between operators and Feynman rules. In practice, it can be
thought of as simply a Fourier transform, although this slightly obscures the Hilbert space
state |p σi from which these objects arise. This dual momentum space picture will prove
useful, especially in giving a concrete algorithm to obtain K. For now, however, we stick
to the position space picture in terms of interpolating fields.
To clear up the abstraction, let’s look at a specific example. Consider some scalar
particle state, σ = 0. The possible interpolating fields are
h0|φ|pi ∼ e
−ip·x
h0|∂µφ|pi ∼ pµe
−ip·x
h0|∂{µ1∂µ2}φ|pi ∼ p{µ1pµ2}e
−ip·x
.
.
.
, (2.3)
3Recall that it is the linearized EOM which determines the propagator and is used in LSZ reduction.
– 7 –

JHEP10(2017)199
where {· · · } denotes the symmetric, traceless component — the trace is removed because
of the on-shell condition p
2 = m2
. The single particle module is
Rφ =


φ
∂µφ
∂{µ1∂µ2}φ
.
.
.


. (2.4)
For future reference, we note that Rφ coincides with the conformal representation of a free
scalar field.
As a second example, consider a massless spin-one particle. The basic interpolating
field is Fµν(x) = −Fνµ(x) giving the wavefunction u
σ
µν(p) = pµ
σ
ν
(p) − pν
σ
µ
(p) with 
σ
µ
(p)
the polarization vector. By on-shell p
2 = 0, transversality pµ

σ
µ
(p) = 0, and (obviously)
p[µpν] = 0, allowed wavefunctions take the form p{µ1. . . pµnp[µ}
σ
ν]
. Correspondingly, the
field equations are ∂
µFµν = µ1...µd ∂µ1Fµ2µ3 = ∂2Fµν = 0, leading to the single particle
module
RF =


Fµν
∂{µ1Fµ}ν
∂{µ1∂µ2Fµ}ν
.
.
.


. (2.5)
In four dimensions, RF coincides with the conformal representation for a free vector. Outside of four dimensions RF is not a unitary conformal representation (one indication of
this is that the coupling constant in the Maxwell action, Rd
dx
1
4g
2F
2
, is dimensionless only
in d = 4).
Let us briefly pause to emphasize a well known point concerning removing the EOM
redundancy. In the full fledged field theory — which requires additional structure such as
a Lagrangian and a renormalization prescription — operators proportional to the EOM
generically appear in the Lagrangian as one flows between various energy scales. Such
operators can always be removed by a field redefinition. (Here we emphasize that the valid
operation in a Lagrangian is performing a field redefinition, not plugging in the EOM.4 This
is well known and has been explicitly emphasized in the literature, e.g. [51].) The ability
to perform field redefinitions is formally justified by the LSZ reduction procedure [35–37];
it tells us that in computing the S-matrix elements, the only thing that matters is that
an interpolating field give the proper wavefunction (h0|φl(x)|p σi) for creating the single
particle state. This clearly allows for redefinitions of an interpolating field.
4A generic EFT Lagrangian is a truncated expansion L = L(0) + L(1) + · · · + L(n) with L(0) the leading
order term, L
(k)
suppressed by 1
Λk , and terms suppressed by more than 1
Λn dropped. An order k > 0
redundant operator 1
Λk O
δL(0)
δφ ⊂ L(k)
(proportional to the leading order EOM) can be eliminated in favor
of higher order terms through the field redefinition φ → φ −
1
Λk O, which changes the Lagrangian by
∆L =

δL
(0)
δφ +
δL
(1)
δφ + · · ·  −
1
Λk O

+
1
2
δ
2L
δφ2

−
1
Λk O
2
+
1
6
δ
3L
δφ3

−
1
Λk O
3
+ · · ·
The very first term cancels the redundant operator, while all the other terms give its higher order compensation. This is clearly different from plugging in the full EOM, which amounts to keeping only the first
variation terms in the ∆L above. However, in the special case of n = k = 1, the two are equivalent.
– 8 –

JHEP10(2017)199
2.2 The operator basis via cohomology and conformal representation theory
Local operators are built by taking products of the interpolating fields. Viewing composite
operators as simply a product of other operators is a perturbative statement, which is justified in our framework because the asymptotic multi-particle states in scattering are built as
a Fock space from the single particle states.5 Let J denote the set of all operators formed
from products of the interpolating fields, i.e. J is the set of all local operators modulo
equations of motion. Mathematically, J is a differential ring formed from implementing
the equations of motion as an ideal. Explicitly, for a single scalar field
J = C[φ; ∂µ]
.
h∂
2φi
= C[φ, ∂µφ, ∂{µ1∂µ2}φ, . . . ]. (2.6)
Making use of the single particle modules, J can equivalently be built by taking tensor
products of the RΦi. For the single scalar field we then have
J =
M∞
n=0
symn

Rφ

, (2.7)
where we take symmetric tensor products due to Bose statistics. In the case that the single
particle modules form free field representations of the conformal group, J is the set of
operators which participate in the operator state correspondence.6
The operator basis is clearly a subset of J . To select out K ⊂ J we need to apply
Poincar´e invariance of the S-matrix. Use crossing symmetry to take all particles as incoming and let |αi = |p1σ1; · · · ; pnσni denote an asymptotic multiparticle state. Then,
in order for h0|S|αi to be non-trivial, α must have the same quantum numbers as the
vacuum. In particular, it is a Lorentz scalar and carries no momentum, p
µ
1 + · · · + p
µ
n = 0.
Interactions must respect this invariance as well: operators are Lorentz singlets and carry
no momentum, meaning they cannot be a total derivative.
It is at least conceptually clear how to get Lorentz singlets, although determining independent scalars can be extraordinarily difficult due to SO(d) group relations like Fierz
identities, Gram determinants, etc. What is conceptually less obvious is how to determine operators up to a total derivative. This is an equivalence relation, Ol ∼ O0
l
if
Ol = O0
l + (∂O00)l
. Implementing this equivalence relation allows us to formally identify
the operator basis as the differential ring
K =

J

dJ
SO(d)
, (2.8)
where dJ denotes taking the derivative of every element of J , i.e. J

dJ is the set of
equivalence classes with relation ∼ defined above. The superscript SO(d) means that we
apply SO(d) invariance. Since we know that we want Lorentz scalar operators — and that
a scalar which is a total derivative must be the divergence of some vector — we can be
5
In other words, this is justified because we are perturbing free fields.
6
If there is a gauge symmetry, one further restricts J to gauge invariant operators.
– 9 –

JHEP10(2017)199
even more precise in the equivalence relation: the operator basis consists of co-closed but
not co-exact 0-forms.
7
The construction of the single particle modules is a great hint at how to handle the
equivalence up to total derivatives. Viewing Rφlas some column vector with φl at the top
of the multiplet followed by a tower of derivatives, e.g. eqs. (2.4), (2.5), we have solved the
total derivative equivalence problem for operators in J consisting of only one φl field plus
derivatives. In building J via tensor products of the RΦiclearly we solve total derivative
equivalence if we can decompose back into a sum of multiplets consisting of a non-total
derivative operator O followed by a tower of derivatives acting on O, schematically,


φl
∂φl
∂
2φl
.
.
.


Nn
∼
X
O


O
∂O
∂
2O
.
.
.


. (2.9)
These multiplets follow precisely the structure of conformal multiplets. Conformal representations are reviewed in detail in section 3, but the essential feature is that the derivative
is a lowering operator within the conformal algebra. What is obviously suggested is to
use conformal representation theory to organize the total derivative equivalence: we take
tensor products of the RΦiand decompose these into conformal representations. Only the
primary operators are not total derivatives. Lorentz invariance means we take scalar operators. Therefore, we arrive at the conclusion that the operator basis is spanned by scalar,
conformal primaries.
These conclusions about the conformal group are established rigorously when the single
particle modules are unitary representations of the conformal group. This is the case for
free scalars and spinors in any dimension as well as free spin (l, . . . , l, ±l) fields in even
dimensions [52] (see section 3 for notation). Note that this covers gauge fields in d = 4
where FL,R = F ± iFe correspond to spin (1, ±1) fields. Generically, the RΦi do not
coincide with unitary representations of the conformal group.8 However, our experience
indicates that this largely does not matter for determining the majority of K. We will see
an example of this when we study non-linear realizations in section 7. We will be liberal
with terminology and say “primary” and “descendant”, although it is to be understood
that, in general, there is no special conformal generator which makes these words precise.
2.3 The operator basis as Feynman rules
The operator basis can also be described in the language of Feynman rules. The route to
this description also proceeds via the single particle modules, but this time formulated in
7Some basic definitions of Hodge theory are reviewed in section 7.2.
8
In the general case, although the single particle modules mimic the structure of conformal representations, they are decisively not unitary representations. This is due to EOM shortening conditions not present
in unitary conformal representations. It is possible that these could be considered non-unitary representations, with ghosts accounting for the shortening conditions. See [53] for a related discussion concerning
Maxwell theory outside four dimensions.
– 10 –

JHEP10(2017)199
momentum space with the wavefunctions U
σ
l
(p). Focusing on the scalar particle, the wavefunctions in eq. (2.3) are simply polynomials in pµ with p
2
component removed, implying
Rφ = C[pµ]
.
hp
2
i
, (2.10)
from which
symn

Rφ

=
h
C[p
µ
1
, · · · , p
µ
n]
.
hp
2
1
, · · · , p2
n
i
iSn
, (2.11)
where the superscript Sn means to take polynomials symmetric under permutations
of the momenta. To get the independent, Lorentz invariant Feynman rules we take
the SO(d) invariant polynomials and enforce equivalence under momentum conservation
p
µ
1 + · · · + p
µ
n = 0. This last condition is accounted for by placing p
µ
1 +· · ·+p
µ
n in the ideal.
Hence the independent Feynman rules in eq. (2.11) are given by the ring9
Mn ≡
h
C[p
µ
1
, · · · , p
µ
n]
.
hp
µ
1 + · · · + p
µ
n, p2
1
, · · · , p2
n
i
iSO(d)×Sn
, (2.12)
and the operator basis (for a single scalar field) is
K =
M∞
n=0
Mn. (2.13)
The basic physical content of Mn is that it captures the objects an n-point amplitude
can depend on. Typically we think of an amplitude as polarization tensors dotted into a
Feynman amplitude of overall spin l (the n particles have arbitrary individual spin),
Aσ1,...,σn({σi}, {p
µ
i
}) = σ1· · · σn

lMl
({p
µ
i
}). (2.14)
The amplitude can be decomposed into a finite number of Lorentz singlet tensor structures
(tensor structure refers to little group indices) multiplying amplitudes which are functions
purely of the Mandelstam invariants sij = pi· pj ,
Aσ1,...,σn(i, pi) = X
I
g
I
σ1...σn
(i, pi)AI (sij ). (2.15)
Here, the little group tensors g
I
σ1...σn
are Lorentz scalar polynomials linear in each σi. An
analogous decomposition is done for CFT correlators [29]; holographic arguments suggest
that the conformal decomposition in (d − 1) dimensions corresponds to the amplitude
decomposition in d dimensions. To this point, the number of tensor structures — the
number of g
I above — coincides [29–32]. A general prescription for counting the number
of such structures was recently given in [32]. It essentially is the naive expectation: it is
the number of different helicity configurations one can take for the external particles. That
is, eq. (2.15) is the decomposition into helicity amplitudes [54].
9
In section 5 we will label these rings as M
SO(d)×Sn
n,K ; as this cumbersome notation is presently unnecessary
we use the simpler Mn.
– 11 –

JHEP10(2017)199
In terms of the operator basis, the decomposition in eq. (2.15) implies that the generalization of eq. (2.12) to include spinning particles will be some decomposition into polynomials f
I
(serving as appropriate avatars for the g
I
) multiplying the Mn,
Mn

{Φli}

∼
M
I
f
I

u
σi
li
, pi

Mn. (2.16)
We use a tilde here because the Mn appearing above need not be exactly identical to that
in eq. (2.12), nor even the same for each term in the sum (it is also not clear we can get
a clean direct sum decomposition). For example, SO(d) group relations could cause some
changes. The essential point is that the modules Mn in eq. (2.12) (with possibly different
permutation groups to account for identical versus distinguishable particles) are universal
to all aspects of the operator basis. This is precisely because they are analyzing possible
momentum dependence, which is an ingredient in all scattering processes. We therefore
aim in this work to develop a healthy understanding of the universal ingredient Mn, leaving
the precise description of the general case in eq. (2.16) to a future work.
2.4 Non-linear realizations
Our approach thus far has been to start with an IR free theory and use the symmetries
of the S-matrix — namely, Poincar´e symmetry — to build up the operator basis. Are
there any other assumptions that we can make within this framework? The hallmark of
IR free theories is the absence of long range interactions. If there are massless particles,
this means interactions vanish as p → 0. Suppose we have some massless scalar states
|p σ = 0 ii ≡ |π
i
pi with i = 1, . . . , n. To ensure the absence of scattering as p → 0, a
sufficient condition10 is if the interpolating fields vanish with momentum. In a suggestive
notation, the first such interpolating field in eq. (2.3) is
h0|j
i
µ
(x)|π
j
pi ∼ δ
ijpµe−ip·x
, (2.17)
which should be ringing bells about Goldstone’s theorem.
At this stage the field appearing in eq. (2.17) is simply some low-energy vector field
which (1) interpolates a scalar state and (2) is divergenceless because the scalar is massless.
From these two pieces of knowledge, all we can conclude is that the field has a derivative
acting in some unknown manner on a scalar function. To go further and determine this
field as some specific function requires additional input. We do not pursue this avenue
here; we refer to [55, 56] for the very interesting question about constructing EFTs from
soft-limits.
Equation (2.17) tells us that any derivatives acting on the vector interpolating field
must be traceless and symmetric, because p
2 = 0. This naturally makes one guess that the
appropriate single particle module is essentially the scalar module Rφ in eqs. (2.3)–(2.4),
but without the “top” component φ ∈ Rφ, i.e. delete all modes from Rφ which do not
vanish as p
µ → 0. Concretely, renaming the field in eq. (2.17) to ui
µ
(x),11 an ansatz for the
10At present, this claim is justified a posteriori from our field theory knowledge.
11The CCWZ construction does not directly work with the symmetry current ji
µ, but instead with the
Maurer-Cartan form u
i
µ, see section 7. The two are related by j
i
µ = Tr
X
i
ξuµξ
−1

with ξ = e
iπiXi
. Hence,
both u
i
µ and j
i
µ interpolate the single pion state, but differ when interpolating multi-pion states.
– 12 –

JHEP10(2017)199
appropriate single particle module is
h0|u
i
µ
|π
j
pi ∼ δ
ijpµe−ip·x
h0|D{µ1u
i
µ2}
|π
j
pi ∼ δ
ijp{µ1
pµ2}e
−ip·x
.
.
.
⇒ Ru =


u
i
µ
D{µ1u
i
µ2}
.
.
.

 . (2.18)
In section 7 we will show this ansatz for Ru is correct via the conventional CCWZ Lagrangian description of non-linear realizations [37, 48].
2.5 Gauge symmetries, topological terms and discrete spacetime symmetries
If the EFT has an internal symmetry group G, then the operators in K should be Ginvariant. At an abstract level, we simply append an additional superscript to eq. (2.8),
K =

J

dJ
SO(d)×G
. (2.19)
Some care should be taken to identify the appropriate degrees of freedom, such as when a
symmetry is non-linearly realized, as mentioned above.
Some comments should be made about massless particles with spin, which lead to gauge
symmetries. The construction outlined presently ultimately works with simply transforming objects, since it is the field strengths which interpolate single particle states. Of course,
there is a gauge potential field which the field strength is some number of exterior derivatives of, schematically f ∼ d
n
a, designed to guarantee the correct little group transformation (ensuring that the non-compact directions of ISO(d − 2) ⊃ SO(d − 2) act trivially).
For concreteness, let’s discuss the familiar vector case F = dA. The point is we work
with Fµν, not Aµ, as is apparent in eq. (2.5). Of course, we also promote ∂µ→Dµ =∂µ+Aµ.
In the case that there are multiple vector single particle states with a symmetry imposed
on them, we know this must correspond to a non-abelian gauge theory and we work with
Fµν = F
a
µνT
a
. We first note that gauge invariance is straightforward to impose because
we work with gauge covariant quantities like Fµν and Dµφl. Second, note that for the
purposes of constructing the operator basis, the covariant derivative will behave like a
partial derivative
h0|Dµφl|p σi = h0|∂µφl|p σi, (2.20)
because Aµ plays no role in interpolating the single particle state (for one thing, Aµφl has
two annihilation operators). This can also be justified by noting that [Dµ, Dν] ∼ Fµν, so
we can always replace DµDν → D(µDν) + Fµν (where the brackets denote symmetrization
of the indices) when constructing operators.
An important question is whether we mis-identify or omit operators by working with
the field strengths instead of the gauge fields. The answer is yes, and it is unsurprisingly
due to topological terms. For example, in even dimensions we will pick up the theta term

µ1···µdFµ1µ2
· · · Fµd−1µdeven though it is a total derivative, F ∧· · ·∧F = dA∧dA∧· · ·∧dA

.
Likewise, in odd dimensions we will not pick up the Chern-Simons term A∧dA∧· · ·∧dA (or
its non-abelian generalization), which is gauge invariant up to a total derivative. Similar
comments apply to other massless spinning fields, as well as to topological terms such as
– 13 –

JHEP10(2017)199
theta, Hopf, or Wess-Zumino terms in non-linear realizations (where instead of working
with pions, we work with the Maurer-Cartan forms).
Let us also comment on discrete spacetime symmetries P, T, and C. For calculations
in this work, we work in Euclidean space SO(d), where we can only have P and C. We
have made some effort to incorporate parity, primarily to allow us to probe the rings Mn
in eq. (2.12) by exploring the difference between SO(d) and O(d). We have not, however,
attempted to include charge conjugation, nor to systematically address the Wick rotation
back to Minkowski space where time-reversal becomes an optional symmetry.
2.6 A partition function for the operator basis
Now that we have outlined the definition of the operator basis in sections 2.1–2.3 above, we
can sketch the form that the partition function — Hilbert series — takes on the basis. As
we might expect from a partition function, we will find the Hilbert series a very interesting
and useful object for studying operator bases. Deferring a more precise description to the
following sections, here we outline a simple physical derivation of the Hilbert series.
Take a single particle module RΦ and label the states via a character χΦ. The character
is essentially a single particle partition function with weights for the energy (q) and angular
momentum (xi) of each state in the module. The tower of states in a single particle module
arise from translations, which is reflected in the character by a factor of ‘momentum’
P(q; xi), that is χΦ ∝ P.
Since asymptotic scattering states are built as a Fock space, the multi-particle partition function is constructed from the single-particle partition function using the plethystic
exponential (PE), which is the familiar generating function for free systems in statistical
mechanics (although the name may not be familiar).12 That is, PE[χΦ] is the partition
function on J (the PE is defined below in eq. (3.12)).
To now get at states in the operator basis, we need to enforce momentum conservation
and Lorentz invariance. Consider the multiparticle states in J organized as per the r.h.s.
of eq. (2.9). Since their characters are proportional to P, it is clear that multiplying by 1/P
will remove total derivative states from J ; in essence we are removing a factor of momentum
from every multiparticle module. Finally, Lorentz invariance is simply applied by averaging
over boosts and rotations, which is implemented using an SO(d) group integral over the
angular variables xi. That is, we find the Hilbert series, H, to take the schematic form,
H ∼
Z
dµSO(d)
1
P
PE[χΦ] . (2.21)
3 Conformal representations and characters
A central tool to identifying the operator spectrum is the use of characters. To each single
particle module we associate a character which labels its states by their scaling dimensions and transformation properties under the Lorentz group. When the single particle
module corresponds to a conformal representation, the associated character is a conformal
character.
12Crossing symmetry implies we can take all particles as incoming or outgoing, which is why we only
need to consider one set of multiparticle states.
– 14 –

JHEP10(2017)199
The representations of the conformal group and their characters can be used as a
powerful tool to address IBP redundancy, as we will show in section 4. For this purpose,
we review and summarize the necessary results in conformal representation theory. A
comprehensive and excellent treatment of conformal characters in arbitrary dimensions is
given by Dolan [41]; a somewhat gentler treatment in four dimensions can be found in [57].13
3.1 Unitary conformal representations
We work with the conformal group in d-dimensions SO(d, 2) ' SO(d + 2, C).14 The SO(d)
subgroup is the usual rotation group in Euclidean space R
d
: it has rank r = b
d
2
c which
means that its representations are labeled by r spin quantum numbers l = (l1, · · · , lr). The
extra two directions in the conformal group increase the rank by one, thereby giving us
another label ∆ for representations, called the scaling dimension as it is physically associated with the dilatation operator. As SO(d) is compact, the spin labels are quantized,
l1, · · · , lr ∈
1
2
Z; in contrast, the scaling dimension is continuous, ∆ ∈ R, as it is associated
with non-compact directions. In summary, irreducible representations (irreps) of the conformal group are labeled by r + 1 quantum numbers (−∆, l1, · · · , lr), where the minus sign
is a convention due to our working with SO(d + 2, C).15
Unitary representations of SO(d + 2, C) are constructed as follows: a highest weight
state is specified and the representation is filled out by applying the lowering operators.
In addition to the raising and lowering operators of SO(d), in SO(d + 2, C) the translation
generators Pµ are lowering operators while the special conformal generators Kµ are conjugate raising operators, i.e. P
†
µ = Kµ. Due to the non-compact nature, the translation
operators may be applied an infinite number of times without annihilating some lowest
weight state, implying unitary irreps are infinite dimensional.
Heuristically, this picture is easy to understand in terms of field theory operators. The
physical intuition comes from conformal field theories, where the state-operator correspondence implies that operators are organized into irreps of the conformal group. In essence,
unitary irreps consist of some operator Ol, called primary, of spin l and scaling dimension
∆ together with an infinite tower of derivatives acting on Ol, called descendants:
R[∆;l] ∼


Ol
∂µ1Ol
∂µ1 ∂µ2Ol
.
.
.


. (3.1)
13We adopt the conventions of [41] in our analysis, although we differ in notation on one point. For
characters of long and short irreducible representations [41] uses A[∆;l] and D[∆;l], respectively, while we
use χ[∆;l] and χe[∆;l], respectively.
14Our conventions on factors of i follow [41]. We work in the orthonormal basis, where the generators
of the Lie algebra are split into the Cartan subalgebra together with raising and lowering operators. In
this basis, weights of representations are eigenvalues of the Cartan generators. For a physics oriented
introduction, see e.g. [58]. We allow spinors, so we actually work with the covering group Spin(d + 2, C),
although we will not be careful to make this distinguishment throughout the text.
15This minus sign (with ∆ positive) leads to infinite dimensional representations for d ≥ 2. For d = 1,
∆ can be negative (the free scalar field has scaling dimension −1/2), which leads to finite dimensional
representations when ∆ ∈ −N/2 and explains the SL(2, C) structure uncovered in [38].
– 15 –

JHEP10(2017)199
Requiring a representation be unitary places conditions on ∆ and l. The conditions
on l are the familiar ones for finite dimensional irreps of SO(d): a unitary irrep is labeled
by l = (l1, · · · , lr), satisfies li ∈
1
2
Z and li − li+1 ∈ Z, with l1 ≥ · · · ≥ lr−1 ≥ |lr| for SO(2r)
and l1 ≥ · · · ≥ lr ≥ 0 for SO(2r + 1).16 Then for each l satisfying these conditions, ∆ needs
to satisfy a lower bound ∆ ≥ ∆lfor the irrep to be unitary. This lower bound is hence
called the unitarity bound, and is given by [41, 59]
∆ ≥ ∆l =



(d − 2)/2 for l = (0, · · · , 0)
(d − 1)/2 for l = ( 1
2
, · · · ,
1
2
)
l1 + d − pl − 1 for all other l
, (3.2)
where 1 ≤ pl ≤ r denotes the position (the serial number) of the last component in
l = (l1, l2, · · · , lr) that has the same absolute value as the first component l1, namely that
the components of l satisfy |l1| = |l2| = · · · = |lpl| > |lpl+1|.
Physically, the unitarity bound imposes representations to have scaling dimension
greater than or equal to that of free fields or conserved currents. When a bound is saturated, i.e. ∆ = ∆l
, some descendant obtained by applying ∂µ is annihilated: it leads to null
and subsequently negative norm states [60]. In such a case, these states are removed and
the irrep is called a short representation. Accordingly, unitary irreps that are not short
are sometimes referred to as long representations.
To gain intuition, let us specialize to l = (n, 0, · · · , 0) with n ∈ N (traceless symmetric
tensors with n indices), where the bounds read:
∆l =
(
(d − 2)/2 for n = 0
n + d − 2 for n > 0
. (3.3)
Saturation for n = 0 corresponds to the free scalar, while for n > 0 we have conserved
currents (n = 1 and 2 are a conserved current jµ and stress-tensor Tµν, respectively, while
n ≥ 3 are generalized higher spin conserved currents). In each instance, some descendant
is annihilated by the derivative action. For example, for a free scalar field φ the EOM
dictates ∂
2φ = 0; for Tµν, conservation dictates ∂µTµν = 0.
Our method involves working with free fields, using them as building blocks to construct the operator basis. In odd dimensions, the only free fields are scalars and spinors; in
even dimensions, we may have scalars, chiral spinors, (anti) self-dual d
2
-form field strengths,
and higher spin generalizations [52]. These representations are correspondingly labeled by
l = (s, · · · , s) with s = 0,
1
2
for odd d, and l = (s, · · · , s, ±s) with s ∈ N/2 for even d. Due
to the free field EOM, e.g. ∂
2φ = 0 for scalars, ∂ψ/ = 0 for fermions, etc., the free field
representations are short representations.
16These are the conditions such that the Dynkin labels (Λ1, · · · , Λr) are non-negative integers. In even
dimensions d = 2r, the Dynkin labels are Λi = li − li+1 for 1 ≤ i ≤ r − 1 and Λr = lr−1 + lr. In odd
dimensions d = 2r + 1, the Dynkin labels are Λi = li − li+1 for 1 ≤ i ≤ r − 1, and Λr = 2lr. Under
this convention, for integer values of li, (l1, . . . , lr) corresponds to the usual Young diagrams used to label
representations with l1 boxes in first row, l2 boxes in the second row, etc..
– 16 –

JHEP10(2017)199
3.2 Character formulae
In this section we reproduce character formulae [41] for unitary irreps of the conformal
group. The character for a representation R is the trace of a group element in that representation, χR
(g) = TrR(g) for g ∈ G. For a connected Lie group G, any g ∈ G can
be conjugated into the maximal torus T = U(1)rank(G), i.e. there exists h ∈ G such that
h
−1
gh ∈ T. This is simply a diagonalization theorem, generalizing the familiar statement
for G = U(N) that any unitary matrix can be diagonalized by another unitary matrix.
Since the trace is conjugation invariant, it depends only on the rank(G) = dim(T) parameters of the torus. For SO(d + 2, C) we parameterize the (r + 1)-dimensional torus
(recall, r = b
d
2
c) by the following variables: q, associated with the scaling dimension, and
x = (x1, . . . , xr) for the parameters of the SO(d) torus, i.e. q = e
iθq and xi = eiθi
, with
θq ∈ C and θi ∈ R.
Long representations. Consider a unitary irrep R[∆;l] of scaling dimension ∆ and spin
l = (l1, · · · , lr). If the irrep does not saturate a unitarity bound, i.e. ∆ > ∆l, then it takes
the form
R[∆;l] =
scaling dim spin
Ol ∆ l
∂µ1Ol ∆ + 1 sym1( ) ⊗ l
∂µ1 ∂µ2Ol ∆ + 2 sym2( ) ⊗ l
.
.
.
.
.
.
.
.
.
, (3.4)
where symn( ) is the representation formed by the nth symmetric product of the vector
representation, ↔ l = (1, 0, . . . , 0), of SO(d) (the derivative is a SO(d) vector and symmetrization comes because partial derivatives commute). A group element g ∈ SO(d+2, C)
acting on the above representation is an infinite dimensional matrix with block diagonal
components acting on the primary and descendants. Evidently, upon tracing over such a
matrix the character χ
(d)
[∆;l]
(q; x) is
χ
(d)
[∆;l]
(q; x) = X∞
n=0
q
∆+nχ
(d)
symn()
(x)χ
(d)
l
(x) = q
∆χ
(d)
l
(x)P
(d)
(q; x), (3.5)
where χ
(d)
l
(x) denotes the character of the spin l representation of SO(d) (see appendix A
for general formulae), and we have used the fact χR1⊗R2= χR1χR2. In the second equality
above, we have defined a quantity
P
(d)
(q; x) ≡
X∞
n=0
q
nχ
(d)
symn()
(x), (3.6)
which can be thought of as the momentum generating function: q
∆χ
(d)
l
(x) is the contribution from the primary block, while P
(d)
(q; x) generates the contributions from all the
descendants. This function can be computed as follows. In even dimensions, d = 2r, a
group element h ∈ SO(2r) in the vector representation has eigenvalues
h
(2r)

7→ diag(x1, x−1
1
, · · · , xr, x−1
r
).
– 17 –

JHEP10(2017)199
Because the representation symn() is formed by the nth fully symmetric products of
the vector components, each distinct degree-n monomial formed by the above eigenvalues
should show up precisely once in χ
(2r)
symn()
(x). Therefore
χ
(2r)
symn()
(x) = X
a1+¯a1+···+ar+¯ar=n

x1
a1
x
−1
1
a¯1
· · · xr
ar
x
−1
r
a¯r
.
Plugging this in and performing the sum in eq. (3.6) we get
P
(2r)
(q; x) = Yr
i=1
1
(1 − q xi)(1 − q/xi)
. (3.7)
Similarly, in odd dimensions, d = 2r + 1, we have
h
(2r+1)

7→ diag(1, x1, x−1
1
, · · · , xr, x−1
r
),
χ
(2r+1)
symn()
(x) = X
a0+a1+¯a1+···+ar+¯ar=n

1
a0
x1
a1
x
−1
1
a¯1
· · · xr
ar
x
−1
r
a¯r
,
and
P
(2r+1)(q; x) = 1
1 − q
Yr
i=1
1
(1 − q xi)(1 − q/xi)
. (3.8)
From the above, we note that for both even and odd dimension cases
P
(d)
(q; x) = X∞
n=0
q
nχ
(d)
symn()
(x) = 1
det (1 − qh(x)). (3.9)
This identity is central to many of the calculations in this work: a generating function for
symmetric tensor products of a representation V under a group G is given by
X∞
n=0
u
nχsymn(V )
(g) = 1
detV (1 − ug)
, (3.10)
for g ∈ G. Using log det = Tr log, the above can be rewritten into an object called the
plethystic exponential,
1
detV (1 − ug)
= exp X∞
m=1
1
m
u
mTrV (gm)
!
≡ PE[uχV(g)]. (3.11)
With the plethystic exponential, one can define the nth symmetric product of functions,
i.e. objects like symn[f(x)]: it is the u
n
coefficient of
PE[uf(x)] = exp "X∞
m=1
u
m
m
f(x
m)
#
. (3.12)
For example, one readily finds
sym2

f(x)

=
1
2

f(x)
2 + f(x2
)

,
sym3

f(x)

=
1
6

f(x)
3 + 3f(x)f(x2
) + 2f(x
3
)

,
– 18 –

JHEP10(2017)199
and so forth. With this definition, we see from eqs. (3.10) and (3.11) that χsymn(V )(x) is
the same as symn[χV(x)].17
For anti-symmetric (exterior) tensor products, ∧
n
(V ), a similar identity holds:
X∞
n=0
u
nχ∧n(V )
(g) = detV (1 + ug). (3.13)
Note that the sum truncates since the antisymmetric product ∧
n
(V ) vanishes for
n > dim(V ). In physics language, the difference compared to the symmetric case is a reflection of the statistics — it simply generalizes the familiar case of the fermionic/bosonic
partition function given by (1 ± u)
±1
respectively, with u = e
−β
. This fermionic generating
function can again be written into a (fermionic) plethystic exponential
detV (1 + ug) = exp X∞
m=1
(−1)m+1
m
u
mTrV (gm)
!
≡ PEf [uχV(g)]. (3.14)
Similarly to the definition of symn[f(x)], one can define the antisymmetric product of
functions ∧
n
[f(x)] as the u
n
coefficient of PEf [uf(x)]. With this definition, we obviously
have ∧
n
[χV(x)] = χ∧n(V )(x). Frequently we omit the subscript on PEf , as it is usually
clear by context what is meant.
Short representations. The character formulae are modified when a unitarity bound
is saturated, i.e. when ∆ = ∆lin eq. (3.2). Let us first look at some examples. Consider
the short representation formed by the free scalar field φ, with ∆ = ∆0 ≡ (d − 2)/2 and
l = 0 ≡ (0, · · · , 0). The shortening condition comes from the EOM ∂
2φ = 0, as a result
of which there are only traceless symmetric components ∂{µ1· · · ∂µn}φ in the descendants.
Thus the representation looks like
R[∆0;0] =
scaling dim spin
φ ∆0 0
∂µ1 φ ∆0 + 1
∂{µ1∂µ2}φ ∆0 + 2
∂{µ1∂µ2∂µ3}φ ∆0 + 3
.
.
.
.
.
.
.
.
.
, (3.15)
with  · · ·  | {z }
n
the Young diagram labeling the traceless symmetric representation of SO(d)
with n indices, corresponding to l = (n, 0, · · · , 0). The set of components ∂{µ1· · · ∂µn}φ is
obtained from ∂µ1· · · ∂µn φ by contracting two of the indices while leaving the others fully
symmetric. Therefore, we have
χ
(d)
(n,0,··· ,0)(x) =



χ
(d)
symn()
(x) n < 2
χ
(d)
symn()
(x) − χ
(d)
symn−2()
(x) n ≥ 2
. (3.16)
17A simple exercise to familiarize these operations is to work out some examples for SU(2). The doublet
character is χ2(α) = α + α
−1
. Check familiar statements like 2 × 2 = 3 + 1, sym2(2) = 3, etc.
– 19 –

JHEP10(2017)199
Using this, as well as eq. (3.6), we obtain the character for the short representation in
eq. (3.15) as
χe
(d)
[∆0;0]
(q; x) = X∞
n=0
q
∆0+nχ
(d)
(n,0,··· ,0)(x) = q
∆0
(1 − q
2
)P
(d)
(q; x), (3.17)
where we have used a tilde to emphasize that this is a short representation. This result is
rather simple to interpret. Using eq. (3.5) we can write it as
free φ : χe
(d)
[∆0;0] = χ
(d)
[∆0;0] − χ
(d)
[∆0+2;0]
, (3.18)
which clearly reflects subtracting off the states (∂
2φ, ∂µ∂2φ, ∂µ1 ∂µ2 ∂2φ, · · ·) from the long
multiplet (φ, ∂µφ, ∂µ1 ∂µ2 φ, · · ·).
Similar interpretations can be given to other short representations. For example, a
conserved current jµ has ∆ = d − 1 and l = (1, 0, · · · , 0). Current conservation dictates
∂
µ
jµ = 0, where ∂
µ
jµ itself is an operator with ∆ = d, l = 0. Thus the character is given by
conserved jµ : χe
(d)
[d−1;(1,0,··· ,0)] = χ
(d)
[d−1;(1,0,··· ,0)] − χ
(d)
[d;0]
. (3.19)
In some instances, we must subtract off another short representation, as opposed to
a long representation. An example of this is the left-handed field strength in four dimensions, FL µν = Fµν + F˜
µν with ∆ = 2 and l = (1, 1). The EOM and Bianchi identity
imply ∂
µFL µν = 0, so that descendant states proportional to (∂ · FL)ν should be removed.
However, the operator (∂ · FL)ν has ∆ = 3 and l = (1, 0), which is the same as a conserved current, and therefore saturates a unitarity bound itself. Manifestly one can see
this because ∂
µ
(∂ · FL)µ vanishes automatically by anti-symmetry. Hence, the character is
obtained by subtracting the short representation χe
(4)
[3;(1,0)] from χ
(4)
[2;(1,1)]:
4d field strength FL µν : χe
(4)
[2;(1,1)] = χ
(4)
[2;(1,1)] − χe
(4)
[3;(1,0)] (3.20a)
= χ
(4)
[2;(1,1)] − χ
(4)
[3;(1,0)] + χ
(4)
[4;(0,0)]. (3.20b)
The general shortening rule and notation for conformal characters. Let us
make some clarification about our notations on conformal characters. We will always
use χ
(d)
[∆;l]
(q; x), without a tilde, to denote the function in eq. (3.5). That is
χ
(d)
[∆;l]
(q; x) ≡ q
∆χ
(d)
l
(x)P
(d)
(q; x). (3.21)
On the other hand, we will use χe
(d)
[∆;l]
(q; x), with the tilde, to denote the actual conformal
character of the conformal representation labeled by [∆; l]. For long representations, χe is
just given by χ:
χe
(d)
[∆;l]
(q; x) = χ
(d)
[∆;l]
(q; x) , for ∆ > ∆l. (3.22)
For short representations (∆ = ∆l), χe is different from χ. As in the above examples, χe
(d)
[∆l;l]
is obtained from χ
(d)
[∆l;l]
by subtracting off another conformal character χe. The general
– 20 –

JHEP10(2017)199
shortening rule is18
χe
(d)
[∆l;l] =



χ
(d)
[∆l;l] − χe
(d)
[∆l+2;l−]
for l = 0
χ
(d)
[∆l;l] − χe
(d)
[∆l+1;l−]
for l 6= 0
, (3.23)
with the lowered spin l
− obtained from l by a simple replacement:
l
− ≡



l for l = ( 1
2
, · · · ,
1
2
) in odd d
l with lpl → lpl− sgn lpl

for all other cases
, (3.24)
where we recall from eq. (3.2) that lplis defined as the last component in l that has the
same absolute value as l1, and sgn is the standard signum function:
sgn(x) ≡



1 for x > 0
0 for x = 0
−1 for x < 0
.
Explicit examples of eq. (3.23) are given in eqs. (3.18), (3.19), and (3.20). For any χe, one
can use eq. (3.23) iteratively until the character being subtracted off corresponds to a long
representation. So it is clear that any χe is a linear combination of the χ. Note that in
this iteration, generically the χe being subtracted in eq. (3.23) is a short irrep itself. This
is because generically eq. (3.24) reduces plby 1, i.e. pl− = pl − 1; since ∆l− = ∆l + 1, the
values for ∆l− and pl− generically saturate the bound in eq. (3.2). The only exceptions are
when l = 0 and ( 1
2
, · · · ,
1
2
, ±
1
2
), or when pl = 1; in these cases the χe being subtracted is a
long representation and the iteration terminates.
3.3 Character orthogonality
For a compact Lie group, the characters of the irreps are orthonormal with respect to
integration over the group:
Z
dµG χ
∗
R1
(g)χR2(g) = δR1R2, (3.25)
where dµG is the invariant measure (Haar measure) on G. When the integrand is a class
function (conjugation invariant) — as clearly is the case for characters — the Haar measure
can be restricted to the torus and is given by the Weyl integration formula (see appendix B):
Z
dµG →
1
|W|
I Y
j
dxj
2πixj
Y
α∈rt(G)
(1 − x
α
). (3.26)
The product over α ∈ rt(G) is taken over all the roots of G, |W| is the order of the
Weyl group, and the contours are taken along |xi| = 1. We use the shorthand notation
18The characters for all short unitary conformal irreps are given in eqs. (3.25)-(3.27) and (3.32)-(3.34)
of [41]. Here we only summarize the results, and refer the reader to [41] for the proof.
– 21 –

JHEP10(2017)199
x
α ≡ x
α1
1
· · · x
αr
r
for α = (α1, · · · , αr). The above can be simplified to a product over only
the positive roots, see eq. (B.11), which is quite useful for practical calculations. The Haar
measures for the classical groups are tabulated in appendix B.
The above results do not immediately generalize to non-compact groups, such as the
conformal group. However, for the specific representations of SO(d + 2, C) we use in this
work, there is a notion of character orthogonality that we can make use of. As we work in a
free field limit, the scaling dimension of operators coincides with the canonical dimension.
In d ≥ 2 dimensions, this implies that all values of ∆ are positive, half-integer. In this
case, the characters χ
(d)
[∆;l]
defined in eq. (3.21) with ∆ ∈ Z/2 are orthonormal with respect
to integration over the maximal compact subgroup of SO(d + 2, C), namely SO(d + 2):
Z
dµ χ(d) ∗
[∆; l]
(q; x)χ
(d)
[∆0; l
0
]
(q; x) = Zdµ χ(d)
[∆; l]

q
−1
; x
−1

χ
(d)
[∆0; l
0
]
(q; x) = δ∆∆0δll0 , (3.27)
where the Haar measure dµ (restricted to the torus) is given by19
Z
dµ =
I
dq
2πiq Z
dµSO(d)(x)
1
P(d)(q; x)P(d)(q−1; x−1)
. (3.28)
With the explicit expression of the character in eq. (3.21), it is trivial to check that
eq. (3.27) holds (using eq. (3.25) for the SO(d) characters). We emphasize that the modified
characters χe for short irreps are not orthonormal with respect to this measure, as can be
seen from the fact that the χe are linear combinations of the χ. We will have to carefully
account for this non-orthonormality.
As a technical matter, one has to keep in mind the covering group Spin(d + 2, C) in
applying the contour integrals of eqs. (3.26) and (3.28). In particular, if the theory under
consideration has either half-integer scaling dimensions or spinors, then we are in the double
cover Spin(d+ 2, C) of SO(d+ 2, C). In the characters, this appears as possible square roots
of the arguments q and x. For simplicity of discussion, let us focus on half-integer scaling
dimensions. Then the integral over q = e
iθq
, needs to be extended to the double cover:
I
|q|=1
dq
2πiq
f(q) = Z 2π
0
dθq
2π
f(q) →
Z 4π
0
dθq
4π
f(q) = I
|q|=1
dq
2πiq
f(q
2
), (3.29)
that is, one leaves the dq/(2πiq) piece alone and replaces q → q
2
everywhere else in the
integrand.
3.4 Summary
Conformal representations are labeled by their scaling dimension ∆ and spin l = (l1, · · · , lr).
In d ≥ 2 dimensions, unitary irreps are infinite dimensional. Structurally, they consist of a
primary operator O∆,l of scaling dimension ∆ and spin l together with an infinite number
of descendants consisting of derivatives acting on O∆,l.
19This measure is normalized so that eq. (3.27) holds. Up to a proportionality constant it is just the
measure for SO(d + 2): dµ = (2r + 2)dµSO(d+2) for both d = 2r and d = 2r + 1, with dµSO(d+2) given in
eqs. (B.14) and (B.16) (replace xr+1 → q in these formulas to obtain eq. (3.28)).
– 22 –

JHEP10(2017)199
A long irrep does not saturate a unitarity bound. Its character is given by
χ[∆;l](q, x) = q
∆χl
(x)P(q; x), for ∆ > ∆l, (3.30)
where χl(x) are the SO(d) spin-l characters with detailed expressions given in appendix A,
and the momentum generating function P(q; x) is
P(q; x) ≡
X∞
n=0
q
nχsymn()
(x) =



Yr
i=1
1
(1 − q xi)(1 − q/xi)
d = 2r
1
1 − q
Yr
i=1
1
(1 − q xi)(1 − q/xi)
d = 2r + 1
. (3.31)
A short irrep saturates a unitarity bound, ∆ = ∆l. In this case, some descendant state
becomes null; this state and its descendants are removed to form the short multiplet. The
general shortening rule is summarized in eq. (3.23), from which we readily see that the χe are
linear combinations of the χ. Some explicit examples of this are given in eqs. (3.18), (3.19),
and (3.20); we reproduce the free scalar character here:
χe[∆0;0] = χ[∆0;0] − χ[∆0+2;0] = q
∆0
(1 − q
2
)P(q; x). (3.32)
In the free field limit, where all scaling dimensions are positive half-integer, the characters χ[∆;l]
(q; x) are orthonormal with respect to an integration over SO(d+ 2), the maximal
compact subgroup of SO(d + 2, C)
Z
dµ χ∗
[∆;l]χ[∆0;l
0
] = δ∆∆0δll0 , (3.33)
with the Haar measure given by eq. (3.28).
We frequently make use of symmetric and anti-symmetric products of representations.
The plethystic exponential serves as a generating function for them:
X∞
n=0
u
nχsymn(V )
(g) = 1
detV (1 − ug)
= PE [uχV(g)] , (3.34a)
X∞
n=0
u
nχ∧n(V )
(g) = detV (1 + ug) = PEf [uχV(g)] , (3.34b)
Finally, a comment on notation. In this section we have used a superscript to denote
what spacetime dimensionality functions are in, e.g. χ
(d)
[∆;l]
(q; x) = q
∆χ
(d)
l
(x)P
(d)
(q; x). Such
a notation is cumbersome. Since the meaning is generally clear in context, we will typically
drop the superscript, as we have done in this summary.
4 Counting operators: Hilbert series
We now proceed to building the Hilbert series as a partition function on the operator basis
K. As discussed in the section 2, the essential idea is to consider the enlarged operator
– 23 –

JHEP10(2017)199
space J and select out K ⊂ J . J is built from tensor products of single particle modules
RΦi. In the special case that the RΦiare representations of the conformal group, then J
itself forms a (reducible) representation of the conformal group; decomposing J back into
conformal irreps, we identify K as the scalar primaries.
To explicitly obtain the Hilbert series, we associate characters χΦi(q, x) to the RΦi,
allowing us to define a generating function for J . The piece corresponding to K is then
selected using character orthogonality, such that we ultimately arrive at a matrix integral
expression for the Hilbert series.
We stress that the reduction from J to K can also be addressed without recourse
to conformal representation theory. We will show in section 7.2 how the cohomological
nature of the IBP redundancy allows us to obtain the Hilbert series using the language of
differential forms.
We begin by deriving an explicit integral expression for the Hilbert series for a real
scalar in d dimensions. Along the way, we show how the physical partition function can
be obtained rather simply from our formalism. We next present the straightforward generalization to multiple fields and possible internal gauge and global symmetries. It is then
explained how to include parity if one wishes to consider parity invariant EFTs; this will
prove useful for the study of the real scalar field presented in section 5. Some of the
derivation and details in these first sections are rather technical and bear little weight on
practical computations of H. For this reason we give a summary of the main expression
for the Hilbert series in section 4.4, emphasizing its basic ingredients.
4.1 Deriving a matrix integral formula for the Hilbert series
For clarity of presentation, we will derive the Hilbert series for a real scalar field φ in
d-dimensions. The modifications to include multiple fields, symmetries etc. are described
in the following subsection.
The character generating function Z(φ, q, x) for J . We start with the single particle module for a real scalar field, eq. (2.4),
Rφ =


φ
∂µ1 φ
∂{µ1∂µ2}φ
∂{µ1∂µ2∂µ3}φ
.
.
.


.
The corresponding weighted character is (see eqs. (3.17) and (3.32))
χRφ
(q, x) = X∞
k=0
q
∆0+kχ(k,0,...,0)(x).
Recall that the operator space J is constructed by taking symmetric tensor products of Rφ,
eq. (2.7). Therefore, a generating function which labels states in J is readily constructed
– 24 –

JHEP10(2017)199
from χRφwith the plethystic exponential (see eqs. (3.10) and (3.11)). We call this the
character generating function and denote it by Z,
Z(φ, q, x) = X∞
n=0
φ
nχsymn(Rφ)
(q, x) = PEhφ χRφ(q, x)
i
. (4.1)
IBP addressed by conformal representation theory. The key insight is that the
single particle module forms precisely the free scalar representation of the conformal group:
Rφ = R[∆0,0], and so Z(φ, q, x) = PEhφ χRφ
i
= PEφ χe[∆0,0]

. Therefore, the operator
space J generated by Rφ will also form a conformal representation. We just need to
decompose J into conformal irreps, and then the highest weight state in each irrep, namely
the primary operator, is what will survive the IBP redundancy. Then the operator basis
K is just the operator space formed by the scalar primaries. We now follow this strategy
to define the Hilbert series H(φ, p) from the character generating function Z(φ, q, x).
Characters nicely keep track of the decomposition into conformal irreps:
symn

R[∆0;0]

=
X
∆,l
b
(n)
∆,l R[∆;l] =⇒ χesymn([∆0;0]) =
X
∆,l
b
(n)
∆,l χe[∆;l]
, (4.2)
with b
(n)
∆,l some unknown multiplicities.20 Hence, we can rewrite the character generating
function as
Z(φ, q, x) = 1 +X∞
n=1
φ
nX
∆,l
b
(n)
∆,lχe[∆;l] = 1 +X
∆,l
C∆,l(φ)χe[∆;l], (4.3)
where we have separated out the n = 0 piece for convenience, and performed the sum over
n with the definition C∆,l(φ) ≡
P∞
n=1 φ
n
b
(n)
∆,l. Keeping only the scalar primaries amounts
to replacing each χe[∆;l] with p
∆δl,0. Therefore, the Hilbert series is defined as
H(φ, p) ≡ 1 +X
∆,l
C∆,l(φ)p
∆δl,0 = 1 +X
∆
C∆,0(φ)p
∆. (4.4)
C∆,0(φ) gives the number of operators of dimension ∆, weighted by the number of fields φ
in the a given operator. For example, in four dimensions at ∆ = 8 we have two operators,
φ
8 and [(∂µφ)2
]
2
, so we anticipate that C8,0(φ) = φ
8 + φ4
.
Computing the multiplicities C∆,0(φ). Now it is clear that to obtain the Hilbert
series, our task is to compute the weighted multiplicities C∆,0(φ). They can be projected
out from Z(φ, q, x) using character orthonormality (eq. (3.33)), which we reproduce here:
Z
dµ χ∗
[∆;l]χ[∆0;l
0
] = δ∆∆0δll0 ,
20In general, the sum over ∆ on the r.h.s. of eq. (4.2) should be an integral over ∆, as the scaling dimension
is allowed to be continuous in the conformal group. However, as our starting point is to take tensor products
of free field representations that have integer or half-integer scaling dimensions, the representations that
show up in the decomposition have ∆ ∈ Z/2. In this sense, ∆ is effectively quantized for our purposes and
the sum in eq. (4.2), as opposed to an integral, is appropriate.
– 25 –

JHEP10(2017)199
where the Haar measure dµ is given in eq. (3.28). Note that this orthonormality relation
is among the χ, not the χe.
21 However, the χe are linear combinations of the χ, so we first
express eq. (4.3) purely in terms of the χ, and then make use of the above orthonormality
relation to project out the coefficients. Carrying out this procedure carefully, we find
∆ 6= ∆0 + 2, d : C∆,0(φ) = Zdµ χ∗
[∆;0]

Z − 1

, (4.5a)
∆ = ∆0 + 2 : C∆0+2,0(φ) = Zdµ χ
∗
[∆0+2;0] + χ
∗
[∆0;0]
Z − 1
, (4.5b)
∆ = d : Cd,0(φ) = Zdµ χ
∗
[d;0] + χ
∗
[d−1;(1,0,...,0)]Z − 1

. (4.5c)
Eq. (4.5a) gives the generic expression for C∆,0(φ), but there are two exceptional cases
at ∆ = ∆0 + 2 and ∆ = d.
22 They stem from the overlaps between the χe and the χ. For
example, using
χe[∆0;0] = χ[∆0;0] − χ[∆0+2;0],
we have
Z − 1 ⊃ C∆0,0χe[∆0;0] + C∆0+2,0χe[∆0+2;0]
= C∆0,0χ[∆0;0] + (C∆0+2,0 − C∆0,0)χ[∆0+2;0]. (4.6)
Therefore, the coefficient C∆0+2,0 is given by eq. (4.5b).
To properly compute the C∆,0, we need to pay attention to all short irreps χe[∆;l]in
eq. (4.3) that include an l = 0 component when written as linear combinations of the χ[∆;l].
From eq. (3.23), it is not hard to see that apart from the χe[∆0;0]already discussed above,
all possible such short irreps are
χe[±r] ≡ χe[d−r;(1,1,...,1,1,±1)] = χ[±r] − χe[r−1],
χe[r−1] ≡ χe[d−(r−1);(1,1,...,1,1,0)] = χ[r−1] − χe[r−2],
χe[r−2] ≡ χe[d−(r−2);(1,1,...,1,0,0)] = χ[r−2] − χe[r−3], (4.7)
.
.
.
.
.
.
χe[1] ≡ χe[d−1;(1,0,...,0,0,0)] = χ[1] − χ[d;0],
where we have used obvious shorthand notations for the subscripts. Rewriting the χe into
the χ, the recursive nature exhibited in eq. (4.7) allows us to absorb all the nontrivial
21We remind the reader, per eqs. (3.21)–(3.24), that χ (no tilde) is defined as a function while χe is the
actual character for a conformal representation. This distinction is important for the next several equations
to carefully derive H(φ, p); outside of this context we typically use χ and χe for characters of long and short
irreps, respectively.
22In two dimensions ∆0 + 2 = d = 2 and instead of the two equations (4.5b) and (4.5c), we have the
single equation C2,0(φ) = Rdµχ
∗
[2;0] + χ
∗
[1;1] + χ
∗
[0;0]Z − 1

.
– 26 –

JHEP10(2017)199
overlaps into χe[1]:
Z − 1 ⊃ C[±r]χe[±r] + C[r−1]χe[r−1] + C[r−2]χe[r−2] + · · · + C[1]χe[1] + Cd,0χ[d;0]
= C
0
[1]χe[1] + Cd,0χ[d;0] + · · ·
= C
0
[1]χ[1] +

Cd,0 − C
0
[1]
χ[d;0] + · · · , (4.8)
where the + · · · terms in the second and third lines contain χ[±r], χ[r−1], . . . , χ[2], which are
orthogonal to χ[1] and χ[d;0]. Therefore, the coefficient Cd,0 is given by eq. (4.5c).
Computing H(φ, p) from the character generating function Z(φ, q, x). To compute the Hilbert series, we plug the C∆,0 results in eq. (4.5) into eq. (4.4):
H(φ, p) = 1 + Zdµ "X
∆
p
∆χ∗
[∆;0] + p
∆0+2χ∗
[∆0;0] + p
dχ∗
[d−1;(1,0,...,0)]#
(Z − 1). (4.9)
Let us massage this into a more useful form. First focusing on the sum
X
∆
p
∆χ∗
[∆;0] =
X∞
n=0

p
q
∆0+ n
2
P

q
−1
; x
−1

=
1
1 − (p/q)
1/2

p
q
∆0
P

q
−1
; x
−1

,
we get
Z
dµ "X
∆
p
∆χ∗
[∆;0]
#
(Z − 1) = ZdµSO(d)
I
dq
2πi
1
q
1
P(q; x)
1
1 − (p/q)
1/2

p
q
∆0
(Z − 1)
=
Z
dµSO(d)
1
P(p; x)
[Z(φ, p, x) − 1]
=
Z
dµSO(d)
1
P(p; x)
Z(φ, p, x) − 1 − (−p)
d
. (4.10)
In the first line above, the square root in the integrand indicates that the proper measure
dµ is that for the double cover group. Practically, this means that we should send q → q
2
in the integrand, as explained around eq. (3.29). After doing so, in the second line, the
integral evaluates to the residue at the single pole q =
√p inside the contour |q| = 1.23
Finally, in the last line, we have used the fact that
1
P(p; x)
= det

1 − p h(x)

=
X
d
n=0
(−p)
nχ∧n()
(x), (4.11)
which follows from eq. (3.13).
With this result, we write the Hilbert series in eq. (4.9) as H(φ, p)=H0(φ, p)+∆H(φ, p)
with
H0(φ, p) ≡
Z
dµSO(d)
1
P(p; x)
Z(φ, p, x), (4.12)
∆H(φ, p) ≡ (−1)d+1p
d+p∆0+2Z
dµ χ∗
[∆0;0]

Z−1

+p
d
Z
dµ χ∗
[d−1;(1,0,...,0)]
Z−1

. (4.13)
23Note that both 1/P(q; x) and Z(φ, q, x) are analytic functions inside the contour, since |x| = 1, |φ| < 1,
and |p| < 1. The expression (p/q)
∆0
(Z −1) is regular at q = 0 because the expansion of (Z −1) starts with
order q
∆0
, as is obvious from eq. (4.1).
– 27 –

JHEP10(2017)199
The last two terms in ∆H(φ, p) are evaluated in a similar way as above:
p
∆0+2 Z
dµ χ∗
[∆0;0]

Z − 1

= p
∆0+2 Z
dµSO(d)
I
dq
2πi
1
q
1
P(q
2; x)
1
q
2∆0

Z(φ, q2, x) − 1

= p
∆0+2 Z
dµSO(d) Z(φ, q2, x)




q
2∆0
= p
∆0+2 Z
dµSO(d)Z(φ, q, x)




q∆0
,
where in the first line we have sent q → q
2
in the integrand as a consequence of using the
double cover measure, and in going from the first to the second line we made use of the
fact that the expansion of Z(φ, q2, x) − 1

begins at q
2∆0
. Similarly,
p
d
Z
dµ χ∗
[d−1;(1,0,...,0)]
Z − 1

= p
d
Z
dµSO(d)χ(x)

1
P(q; x)

Z(φ, q, x) − 1


