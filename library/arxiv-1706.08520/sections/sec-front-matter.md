---
doc_id: arxiv-1706.08520v1
doc_title: "Typeset in JHEP format IPMU17-0083"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-3
source_pdf: 1706.08520v1.pdf
source_sha256: e54cd4b54826eea8
toc_source: outline
---
Typeset in JHEP format
IPMU17-0083
Operator bases, S-matrices, and their partition
functions
Brian Henning,a Xiaochuan Lu,b Tom Meliac,d,e and Hitoshi Murayama c,d,e
aDepartment of Physics, Yale University, New Haven, Connecticut 06511, USA
bDepartment of Physics, University of California, Davis, California 95616, USA
cDepartment of Physics, University of California, Berkeley, California 94720, USA
dTheoretical Physics Group, Lawrence Berkeley National Laboratory, Berkeley, California 94720,
USA
eKavli Institute for the Physics and Mathematics of the Universe (WPI), Todai Institutes for
Advanced Study, University of Tokyo, Kashiwa 277-8583, Japan
E-mail: brian.henning@yale.edu, xclu@davis.edu, tmelia@lbl.gov,
hitoshi@berkeley.edu, hitoshi.murayama@ipmu.jp
Abstract: Relativistic quantum systems that admit scattering experiments are quan-
titatively described by eﬀective ﬁeld theories, whereS-matrix kinematics and symmetry
considerations are encoded in the operator spectrum of the EFT. In this paper we use
the S-matrix to derive the structure of the EFT operator basis, providing complementary
descriptions in (i) position space utilizing the conformal algebra and cohomology and (ii)
momentumspaceviaanalgebraicformulationintermsofaringofmomentawithkinematics
implemented as an ideal. These frameworks systematically handle redundancies associated
with equations of motion (on-shell) and integration by parts (momentum conservation).
We introduce a partition function, termed the Hilbert series, to enumerate the operator
basis—correspondingly, theS-matrix—and derive a matrix integral expression to compute
the Hilbert series. The expression is general, easily applied in any spacetime dimension,
with arbitrary ﬁeld content and (linearly realized) symmetries.
In addition to counting, we discuss construction of the basis. Simple algorithms follow
from the algebraic formulation in momentum space. We explicitly compute the basis for
operators involving up ton = 5 scalar ﬁelds. This construction universally applies to ﬁelds
with spin, since the operator basis for scalars encodes the momentum dependence ofn-point
amplitudes.
We discuss in detail the operator basis for non-linearly realized symmetries. In the
presence of massless particles, there is freedom to impose additional structure on theS-
matrix in the form of soft limits. The most naïve implementation for massless scalars leads
to the operator basis for pions, which we conﬁrm using the standard CCWZ formulation
for non-linear realizations.
Although primarily discussed in the language of EFT, some of our results—conceptual
and quantitative—may be of broader use in studying conformal ﬁeld theories as well as the
AdS/CFT correspondence.
arXiv:1706.08520v1  [hep-th]  26 Jun 2017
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
3.2 Character formulae 16
3.3 Character orthogonality 21
3.4 Summary 22
4 Counting operators: Hilbert series 23
4.1 Deriving a matrix integral formula for the Hilbert series 24
4.2 Multiple ﬁelds and internal symmetries 29
4.3 Parity invariance: from SO(d) to O(d) 31
4.4 Reweighting and summary of main formulas 33
5 Constructing operators: kinematic polynomial rings 35
5.1 Polynomial ring in particle momenta 36
5.2 Tour of the four point ring 39
5.3 Interpreting the ring in terms of operators and amplitudes 42
5.4 Constructing the basis at highern: generators and algebraic properties 43
5.4.1 The Cohen-Macaulay property 44
5.4.2 A set of primary invariants in the absence of Gram conditions 47
5.4.3 Relationship between J andK 48
5.4.4 Generalizations with spin 48
5.5 Conformal primaries and elements ofMG
n,K 49
5.6 Algorithms for operator construction and then = 5 basis 50
5.6.1 The n = 5 operator basis 52
5.7 Summary 54
6 Applications and examples of Hilbert series 55
6.1 Hilbert series for a real scalar ﬁeld ind = 4 56
6.2 Closed form Hilbert series forn distinguishable scalars ind = 2, 3 59
6.3 Hilbert series for spinning particles 62
6.4 Quantifying the eﬀects of EOM, IBP, and Gram redundancy 65
– i –
7 Non-linear realizations 66
7.1 Linearly transforming building blocks 67
7.2 Computing the Hilbert series 69
7.3 Summary 73
8 Discussion 74
A Character formulae for classical Lie groups 76
B Weyl integration formula 80
B.1 A simpliﬁcation whenf(g) is Weyl invariant 83
B.2 The measures for the classical Lie groups 84
C Parity 86
C.1 Representations and characters ofO(2r) 86
C.2 Understanding the parity odd character: foldingso2r 87
C.3 Hilbert series with parity 91
C.4 Examples 93
D Computation of ∆H 96
E Hilbert series for C[s12,s 13,s 14,s 23,s 24,s 34]S4 98
F Counting helicity amplitudes 99
G EOM for non-linear realizations 105
