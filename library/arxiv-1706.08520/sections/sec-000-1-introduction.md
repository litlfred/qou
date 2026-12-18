---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-000-1-introduction
section_title: "Introduction"
section_number: 1
pages: 3-8
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
The basic tenets ofS-matrix theory and eﬀective ﬁeld theory are equivalent: the starting
point is to take assumed particle content and parameterize all possible scattering experi-
ments. This is dictated by kinematics and symmetry principles. In the context of eﬀective
ﬁeld theory (EFT), this parameterization is embodied in the operator basisK of the EFT,
which is deﬁned to be the set of all operators that lead to physically distinct phenomena.
The purpose of this work is to formalize the rules governing the operator basis and
investigate the structure they induce onK. By considering the setK in its own right, we
are aiming to get as much mileage from kinematics and selection rules as possible before
addressing speciﬁc dynamics. At a practical level, as well as imposing Lorentz invariance
(and other internal symmetries), it amounts to dealing with redundancies associated with
equations of motion (EOM) and total derivatives (also called integration by parts (IBP)
redundancies). At a more fundamental level, we are accounting for Poincaré covariance of
single particle states together with Poincaré invariance of theS-matrix.
– 1 –
WefocusontheexplorationofoperatorbasesinawideclassofrelativisticEFTsin d≥ 2
spacetimedimensions. Ourmainpurposeistointroduceanddevelopanumberofsystematic
methods to deal with EOM and IBP redundancies at all orders in the EFT expansion. This
treatment of course also provides a standard procedure to determine low-order terms of
an operator basis, a continuing topic of interest for various relativistic phenomenological
theories as experimental energy and precision thresholds are crossed.
One basic and very useful means of studying the operator basis is to consider the
partition function onK
H = TrKˆw =
∑
O∈K
ˆw
(
O
)
, (1.1)
where ˆw is some weighting function. We callH the Hilbert series of the operator basis, or
simply Hilbert seriesfor short. The Hilbert series is a counting function, just as the usual
physical partition function (path integral) counts states in the Hilbert space weighted by
e−βE. In many ways, the Hilbert series can be thought of as a partition function of theS-
matrix. Loosely speaking, it captures the rank of theS-matrix by enumerating independent
observables. Hilbert series will play a central role in our study of operator bases.
Eﬀective ﬁeld theory is a description of theS-matrix, and as such can address questions
concerning the use of general physical principles to derive and implement—bootstrap—
consistency conditions with the goal of probing physical observables. A revival of olderS-
matrix theory ideas,e.g. [1], in the past 25 years has seen remarkable, useful, and beautiful
results based on unitarity and causality (for recent reviews seee.g. [2, 3]). Similar types of
general considerations, also discussed last century [4–6], found concrete implementation in
d> 2 CFTs a decade ago [7], spawning the modern CFT bootstrap program (seee.g. [8] for
an overview). The AdS/CFT correspondence [9] has demonstrated underlying connections
between these two areas [10–25].
More concretely, the AdS/CFT correspondence in the ﬂat space limit of AdS indicates
that there is a (not entirely understood) correspondence betweend-dimensional scattering
amplitudes and (d− 1)-dimensional conformal correlators [10, 26–28]. In [10] it was shown
that solutions to the crossing equations for scalar four point functions in CFTd−1 are in
one-to-one correspondence with operators ind-dimensions consisting of four scalar ﬁelds
and derivatives. In our analysis, this set is described byM4 in eq. (2.12), whose solution
is (see sec. 5) a freely generated ring inst +su +tu and stu where (s,t,u ) are the usual
Mandelstam variables. The initial clue in [10] was a counting argument, that showed the
number of objects inM4 is the same as the number of solutions to the crossing equations.
The Hilbert series techniques developed in this paper allow an easy and straightforward
calculation of determining the numbers of operators in more general cases, and simple
algorithms we present aid in their explicit construction.
In a similar vein, when ann-point conformal correlator involves spinning objects, the
correlator is ﬁrst decomposed into tensor structures which then multiply functions of the
conformal-cross ratios [29]. The number of such tensor structures is the same as the number
of such structures for correspondingn-point amplitudes in one higher dimension [29–32].
A general procedure for counting the tensor structures was recently given in [32]. Our
Hilbert series techniques capture this information and more: they account for not only the
– 2 –
tensor structures but also the Mandelstam invariants (which serve as generators that can
be applied an inﬁnite number of times, and appear as denominators in the Hilbert series),
as well as secondary invariants which can be used only once.1
At a superﬁcial level, EFT may also oﬀer some novelty in connecting modern amplitude
and CFT ideas simply by the language typically used to discuss EFTs: EFTs are frequently
formulatedinpositionspaceanddiscussedintermsofoperators—similartoCFT(largelyon
account of the operator–state correspondence)—while the actual physical object described
by the EFT is theS-matrix.
EFTs are very good at clearly isolating relevant degrees of freedom—this has given
birth to an entire zoo of EFTs in high energy physics,e.g. chiral lagrangians, HQET,
SCET, SM EFT, etc. In most discussions, however, EFTs are truncated (for very good
practical reasons), which can mask analytic properties. One hope in studying the entire set
of operators, embodied inK, is that it elucidates analytic properties more clearly. On the
other hand, the remarkable success of EFT is a serious hint that truncation is quantitatively
sensible, potentially even for studying strongly coupled ﬁeld theories [33, 34].
Our presentation is somewhat lengthy—as well as containing new results and tech-
niques, it also exhibits a number of self-contained, heuristic, and physics-oriented deriva-
tions of existing results in the (mainly mathematics) literature. The following summary
aims to both clarify the structure of this paper, and to make the distinction between new
results and new derivations/interpretations of known results; for the reader’s convenience,
separate summaries are included at the end of Sections 3–7 to tabulate more detailed and
explicit results and formulae from each section. Section 2 aims to establish the logic of
operator bases from physical principles, as well as provide the reader with an overview of
the main ideas we present in the bulk of this work.
Section 2: The operator basis. The operator basis follows from the construction
of the S-matrix. We introduce what we term ‘single particle modules’, which consist of
all possible Lorentz spin operators that interpolate an asymptotic single particle state. In
essence, these modules are an abstraction of a ﬁeld along with a tower of its derivatives
modulo EOM by deﬁnition. From this perspective, it is clear the EOM redundancy is
simply an on-shell condition; it is precisely this EOM—as used in LSZ reduction—which
provides the freedom to perform ﬁeld redeﬁnitions [35–37]. We subsequently build operators
via (tensor) products of these modules, thus accounting for EOM redundancy across the
operator basis.
Establishing the operator basis along this line of reasoning has distinct advantages.
It derives the rules governingK using on-shell quantities, bypassing the introduction of a
Lagrangian.2 This is not merely some pleasing alternative viewpoint—it often clariﬁes the
validity and use of certain rules. One example is the use of the free-ﬁeld EOM. Another is
why covariant derivatives behave as commuting objects in our analysis. Both these rules
1For example, something containing the epsilon tensor, likeϵµ1...µdpµ1
1 ··· pµd
d , only appears once since
two epsilon tensors multiplied together can be decomposed into products of the metric.
2Note that we are only advocating the idea of conceptually divorcing operator content (kinematics) from
Wilson coeﬃcients (dynamics). The ﬁrst can, and should, be established with only physical quantities. For
the latter, the Lagrangian remains an indispensable tool.
– 3 –
are obvious from the perspective thatDkφ interpolates a single particle state. Moreover,
this picture allows us to give a physical derivation of the Hilbert series, which is outlined
at the end of sec. 2.
We then give an overview of the new techniques we use to further impose IBP. We ﬁnd
three mathematical formulations for doing so, in terms of
(1) cohomology (O∈K are co-closed but not co-exact 0-forms),
(2) conformal representation theory (O∈K are scalar conformal primaries),
(3) an algebraic description (O∈K are elements of certain kinematic polynomial rings).
Whileallthreeformulationshavebeenintroducedatsomelevelinourpreviouswork[38,39],
they are presented in full detail and in greater generality here.
Next, wediscussthetreatmentoflinearlyrealizedinternalsymmetries, covariantderiva-
tives, and topological terms; some of this methodology was pioneered in [40], and also pre-
sented in [39]. A question about soft limits naturally leads to non-linearly realized internal
symmetries; we give an overview of what this implies for the operator basis and take it up
in full in section 7.
Section 3: Conformal representations and characters. This section reviews
results in the representation theory of the conformal group ind dimensions necessary for
treating IBP via formulation (2) mentioned above. The use of character formulae for irre-
ducible representations of the conformal group is of particular importance. The treatment
of conformal characters ind dimensions was worked out by Dolan in [41] and we have relied
heavily on this reference. However, we present a largely self-contained version for our pur-
poses that elaborates on derivations and includes physical intuitions that supplement [41].
As character theory plays an important role in our analysis, we note here that Ap-
pendix A tabulates character formulae for the classical Lie groups. In Appendix B we
derive the Weyl integration formula and provide the measures for the classical Lie groups.
While these results are textbook material, the treatment of the Weyl integral formula is
aimed to be more physics-oriented than that which is usually encountered.
Section 4: Counting operators: Hilbert series.A new and central result of this
work is a matrix integral (group integral) formula for the Hilbert series of an operator basis,
in d≥ 2 dimensions, eq. (4.16). The use of conformal representation theory—formulation
(2)—to handle IBP redundancy allows us to obtain a complete derivation of the Hilbert
series. This treatment is valid when the single particle modules form representations of
the conformal group—this encompasses a large class of EFTs that includes gauge theories
in four dimensions, and in particular the SM EFT. This was the approach used (but only
outlined) ind = 4 in our previous work [39] where we gave the application to the SM EFT
at mass dimension> 4; here we show how to derive the Hilbert series in arbitrary spacetime
dimension, including relevant operators with mass dimension≤d.
More precisely, we writeH = H0 + ∆H, and present a matrix integral forH0; ∆H
corresponds to a ﬁnite number of operators not properly accounted for inH0. It is only in
formulation (2), when the single particle modules correspond to unitary representations of
– 4 –
the conformal group, that we are able toderive an explicit formula for∆H. In the general
case, where the single particle modules are not unitary representations of the conformal
group, we emphasize thatH0 is valid and relatively straightforward to derive (see sec. 2 for
a physical derivation, and sec. 7 for a derivation utilizing diﬀerential forms). Moreover, our
observations indicate that∆H only pertains to certain marginal or relevant operators—the
cohomology picture allows us to understand its structure more clearly which we discuss in
sec. 7.
Hilbert series have been previously used in the particle physics literature to study ﬂavor
invariants [42]. They were adapted in the two papers [40, 43] to deal with the problem of
ﬁnding Lorentz invariant operators involving multiple types of ﬁeld, but only for the subset
of the operator basis where no more than one derivative appears in an operator. Hilbert
series for enumerating independent operators with any number of derivatives were studied
ﬁrst for scalar EFTs in0 + 1dimensions in ref. [38], and for the Standard Model (SM) EFT
in ref. [39]. They have since found application in non-relativistic EFTs [44, 45]. Counting
of conformal primaries in free CFTs ind = 4 has also been addressed using topological ﬁeld
theory [46].
We also explain in detail how to impose parity on the operator basis—moving from
SO(d) to O(d) invariance. Previous documentation of the character theory of the parity
odd and even pieces ofO(d) can be found, contained to a few pages, in Weyl’s original
work [47]. We expand upon this, including a self-contained discussion on the ‘folding’ of a
Dynkin diagram, which explains the—at ﬁrst mysterious—appearance of thesp algebra in
d = 2r dimensions. Many of these details are contained in Appendix C.
Section 5: Constructing operators: kinematic polynomial rings.This section
develops an algebraic description—formulation (3)—in order to explicitly build the operator
basis. The basic idea is to construct a ring in momentum whose elements are Feyman rules.
EOM and IBP redundancies manifest as kinematic constraints of on-shell conditions and
momentum conservation—they are implemented as an ideal in the ring of momenta. As
we shall see, the Hilbert series is an indispensable tool towards explicitly constructing the
operator basis: many algorithms (as well as human intuition) for ﬁnding a basis rely on
input that comes from the Hilbert series.
After giving a precise deﬁnition of the rings relevant for an operator basis involving
scalar ﬁelds, we use four point kinematics to showcase various aspects of the eﬀects of
dimensionality, parity, and particle indistinguishability on the construction of the operators,
and we reﬂect on the connection to constructing physical scattering amplitudes. We then
prove some general properties of the rings (that they are Cohen-Macaulay), and discuss the
universal properties and application of these scalar rings to cases involving spin. We provide
a connection between the elements of the ring and conformal primaries, and ﬁnally detail
a construction algorithm which we use to construct the ring with ﬁve point kinematics in
the case of indistinguishable scalars.
The application of commutative algebra to the IBP problem was ﬁrst explored in our
previous work in d = 1 dimension [38]. In this paper we elucidate the algebraic mod-
ules (quotient rings in particle momenta) that form the operator bases of EFTs ind≥ 2
dimensions, given in eq. (5.15), thus providing a signiﬁcant generalization of [38].
– 5 –
Section 6: Applications and examples of Hilbert series. In this section we
present some novel calculations using our developed framework. Common to all of these
