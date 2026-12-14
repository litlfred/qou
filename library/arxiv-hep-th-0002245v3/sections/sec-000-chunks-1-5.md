---
doc_id: arxiv-hep-th-0002245v3
doc_title: "Local BRST cohomology in gauge theories"
section_id: sec-000-chunks-1-5
section_title: "chunk of 120 liness 1-5"
pages: 1-5
source_file: 0002245v3.pdf.txt
source_sha256: be719287c2bcfc85
toc_source: none (split by chunk of 120 lines, agent manual ingest)
text_source: supplied-text
doc_brief: "Local BRST cohomology in gauge theories — 21 sections: chunk of 120 liness 1-5; chunk of 120 liness 6-10; chunk of 120 liness 11-15"
---
arXiv:hep-th/0002245v3 13 Nov 2000
hep-th/0002245
ITP-UH-03/00
ULB-TH-00/05
Journal reference:
Physics Reports, Volume 338, Number 5, November 2000, pp. 439-569
Local BRST cohomology in gauge theories
Glenn Barnich a,b, Friedemann Brandt
c
, Marc Henneaux a,d
a Physique Th´eorique et Math´ematique, Universit´e Libre de Bruxelles,
Boulevard du Triomphe, Campus Plaine C.P. 231, B-1050 Bruxelles, Belgium b Departament de F´ısica Te`orica, Universitat de Val`encia, C. Dr. Moliner 50,
E-46100 Burjassot (Val`encia), Spain
c
Institut f¨ur Theoretische Physik, Universit¨at Hannover, Appelstr. 2,
D-30167 Hannover, Germany
d Centro de Estudios Cient´ıficos, Casilla 1469, Valdivia, Chile
E-mail: gbarnich@ulb.ac.be, brandt@itp.uni-hannover.de, henneaux@ulb.ac.be
Abstract
The general solution of the anomaly consistency condition (Wess-Zumino
equation) has been found recently for Yang-Mills gauge theory. The general
form of the counterterms arising in the renormalization of gauge invariant operators (Kluberg-Stern and Zuber conjecture) and in gauge theories of the YangMills type with non power counting renormalizable couplings has also been
worked out in any number of spacetime dimensions. This Physics Report is
devoted to reviewing in a self-contained manner these results and their proofs.
This involves computing cohomology groups of the differential introduced by
Becchi, Rouet, Stora and Tyutin, with the sources of the BRST variations of the
fields (“antifields”) included in the problem. Applications of this computation
to other physical questions (classical deformations of the action, conservation
laws) are also considered. The general algebraic techniques developed in the
Report can be applied to other gauge theories, for which relevant references
are given.

Contents
1 Conventions and notation 4
2 Introduction 5
2.1 Purpose of report . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5
2.2 Gauge theories of the Yang-Mills type . . . . . . . . . . . . . . . . . . 5
2.3 Relevance of BRST cohomology . . . . . . . . . . . . . . . . . . . . . 8
2.4 Cohomology and antifields . . . . . . . . . . . . . . . . . . . . . . . . 13
2.5 Further comments . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14
2.6 Appendix 2.A: Gauge-fixing and antighosts . . . . . . . . . . . . . . . 14
2.7 Appendix 2.B: Contractible pairs . . . . . . . . . . . . . . . . . . . . 18
3 Outline of report 20
4 Locality - Algebraic Poincar´e lemma: H(d) 22
4.1 Local functions and jet-spaces . . . . . . . . . . . . . . . . . . . . . . 22
4.2 Local functionals - Local p-forms . . . . . . . . . . . . . . . . . . . . 23
4.3 Total and Euler-Lagrange derivatives . . . . . . . . . . . . . . . . . . 23
4.4 Relation between local functionals and local functions . . . . . . . . . 24
4.5 Algebraic Poincar´e lemma - H(d) . . . . . . . . . . . . . . . . . . . . 25
4.6 Cohomology of d in the complex of x-independent local forms . . . . 27
4.7 Effective field theories . . . . . . . . . . . . . . . . . . . . . . . . . . 28
4.8 A guide to the literature . . . . . . . . . . . . . . . . . . . . . . . . . 28
5 Equations of motion and Koszul-Tate differential: H(δ) 29
5.1 Regularity conditions . . . . . . . . . . . . . . . . . . . . . . . . . . . 29
5.1.1 Stationary surface . . . . . . . . . . . . . . . . . . . . . . . . . 29
5.1.2 Noether identities . . . . . . . . . . . . . . . . . . . . . . . . . 29
5.1.3 Statement of regularity conditions . . . . . . . . . . . . . . . . 30
5.1.4 Weakly vanishing forms . . . . . . . . . . . . . . . . . . . . . 33
5.2 Koszul-Tate resolution . . . . . . . . . . . . . . . . . . . . . . . . . . 33
5.3 Effective field theories . . . . . . . . . . . . . . . . . . . . . . . . . . 35
6 Conservation laws and symmetries: H(δ|d) 36
6.1 Cohomological version of Noether’s first theorem . . . . . . . . . . . . 36
6.2 Characteristic cohomology and H(δ|d) . . . . . . . . . . . . . . . . . 39
6.3 Ghosts and H(δ|d) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41
6.4 General results on H(δ|d) . . . . . . . . . . . . . . . . . . . . . . . . 42
6.4.1 Cauchy order . . . . . . . . . . . . . . . . . . . . . . . . . . . 42
6.4.2 Linearizable theories . . . . . . . . . . . . . . . . . . . . . . . 43
6.4.3 Control of locality. Normal theories . . . . . . . . . . . . . . . 44
6.4.4 Global reducibility identities and Hn
2
(δ|d) . . . . . . . . . . . . 45
6.4.5 Results for Yang-Mills gauge models . . . . . . . . . . . . . . 46
6.5 Comments . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48
1

6.6 Appendix 6.A: Noether’s second theorem . . . . . . . . . . . . . . . . 48
6.7 Appendix 6.B: Proofs of theorems 6.4, 6.5 and 6.6 . . . . . . . . . . . 52
7 Homological perturbation theory 56
7.1 The longitudinal differential γ . . . . . . . . . . . . . . . . . . . . . . 56
7.2 Decomposition of BRST cohomology . . . . . . . . . . . . . . . . . . 57
7.3 Bounded antifield number . . . . . . . . . . . . . . . . . . . . . . . . 59
7.4 Comments . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60
8 Lie algebra cohomology: H(s) and H(γ) in Yang-Mills type theories 61
8.1 Eliminating the derivatives of the ghosts . . . . . . . . . . . . . . . . 61
8.2 Lie algebra cohomology with coefficients in a representation . . . . . 62
8.3 H(s) versus H(γ) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63
8.4 Whitehead’s theorem . . . . . . . . . . . . . . . . . . . . . . . . . . . 64
8.5 Lie algebra cohomology - Primitive elements . . . . . . . . . . . . . . 65
8.6 Implications for the renormalization of local gauge invariant operators 68
8.7 Appendix 8.A: Proof of theorem 8.1 . . . . . . . . . . . . . . . . . . . 68
9 Descent equations: H(s|d) 70
9.1 Introduction . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70
9.2 General properties of the descent equations . . . . . . . . . . . . . . . 70
9.3 Lifts and obstructions . . . . . . . . . . . . . . . . . . . . . . . . . . 72
9.4 Length of chains and structure of H(s|d) . . . . . . . . . . . . . . . . 73
9.5 Descent equations with weaker assumptions on H(d) . . . . . . . . . 75
9.6 Cohomology of s + d . . . . . . . . . . . . . . . . . . . . . . . . . . . 77
9.7 Appendix 9.A: Proof of theorem 9.1 . . . . . . . . . . . . . . . . . . . 78
9.8 Appendix 9.B: Proof of theorem 9.2 . . . . . . . . . . . . . . . . . . . 79
10 Cohomology in the small algebra 81
10.1 Definition of small algebra . . . . . . . . . . . . . . . . . . . . . . . . 81
10.2 Universal algebra . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81
10.3 Cohomology of d in the small algebra . . . . . . . . . . . . . . . . . . 84
10.4 Cohomology of sA . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84
10.5 Cohomology of s in the small algebra . . . . . . . . . . . . . . . . . . 86
10.6 Transgression formulae . . . . . . . . . . . . . . . . . . . . . . . . . . 87
10.7 H(s|d) in the small algebra . . . . . . . . . . . . . . . . . . . . . . . . 90
10.8 H0,n(s|d) and H1,n(s|d) in the small algebra . . . . . . . . . . . . . . 91
10.9 Examples . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93
11 General solution of the consistency condition in Yang-Mills type
theories 95
11.1 Assumptions . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95
11.2 Outline of the derivation and result . . . . . . . . . . . . . . . . . . . 97
11.2.1 Solutions with a trivial descent. . . . . . . . . . . . . . . . . . 98
11.2.2 Lifts and equivariant characteristic cohomology . . . . . . . . 98
2

11.2.3 Solutions with a nontrivial descent . . . . . . . . . . . . . . . 100
11.3 Main result and its proof . . . . . . . . . . . . . . . . . . . . . . . . . 103
11.4 Appendix 11.A: 2-dimensional pure Yang-Mills theory . . . . . . . . . 110
12 Discussion of the results for Yang-Mills type theories 113
12.1 H−1,n(s|d): Global symmetries and Noether currents . . . . . . . . . 113
12.1.1 Solutions of the consistency condition at negative ghost number 113
12.1.2 Structure of global symmetries and conserved currents. . . . . 114
12.1.3 Examples. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115
12.2 H0,n(s|d): Deformations and BRST-invariant counterterms . . . . . . 117
12.3 H1,n(s|d): Anomalies . . . . . . . . . . . . . . . . . . . . . . . . . . . 119
12.4 The cohomological groups Hg,n(s|d) with g > 1 . . . . . . . . . . . . 121
12.5 Appendix 12.A: Gauge covariance of global symmetries . . . . . . . . 121
13 Free abelian gauge fields 123
13.1 Pecularities of free abelian gauge fields . . . . . . . . . . . . . . . . . 123
13.2 Results . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123
13.2.1 Results in form-degree p = n − 1 . . . . . . . . . . . . . . . . 123
13.2.2 Results in form-degree p = n . . . . . . . . . . . . . . . . . . . 125
13.3 Uniqueness of Yang-Mills cubic vertex . . . . . . . . . . . . . . . . . 127
14 Three-dimensional Chern-Simons theory 130
14.1 Introduction – H(s) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130
14.2 BRST cohomology in the case of x-dependent forms . . . . . . . . . . 131
14.3 BRST cohomology in the case of Poincar´e invariant forms . . . . . . 132
14.4 Examples . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133
15 References for other gauge theories 134
Acknowledgements 135
Bibliography 136
3

1 Conventions and notation
Spacetime. Greek indices from the middle of the alphabet generally are spacetime
indices, µ = 0, 1, . . ., n−1. We work in n-dimensional Minkowskian space with metric
ηµν = diag(−1, +1, ..., +1). The spacetime coordinates are denoted by x
µ
. The LeviCivita tensor ǫ
µ1...µn is completely antisymmetric in all its indices with ǫ01...n−1 = 1.
Its indices are lowered with the metric ηµν. The differentials dxµ anticommute, the
volume element is denoted by d
nx,
dxµdxν = dxµ ∧ dxν = −dxνdxµ, dnx = dx0 ∧ . . . ∧ dxn−1.
Gauge theories of the Yang-Mills type. The gauge group is denoted by G,
its Lie algebra by G. Capital Latin indices from the middle of the alphabet I, J, . . .
generally refer to a basis for G. The structure constants of the Lie algebra in that
basis are denoted by fIJ
K.
The gauge coupling constant(s) are denoted by e and are explicitly displayed in the
formulae. However, in most formulae we use a collective notation which does not
distinguish the different gauge coupling constants when the gauge group is the direct
product of several (abelian or simple) factors.
The covariant derivative is defined by Dµ = ∂µ − eAI
µ ρ(eI ) where {eI} is a basis of G
and ρ a representation of G. The field strength is defined by F
I
µν = ∂µAIν − ∂νAIµ +
e fJK
IAJ
µAK
ν
, the corresponding 2-form by F
I =
1
2
F
I
µν dxµdxν
.
General. The Einstein summation convention over repeated upper or lower indices
generally applies.
Complete symmetrization is denoted by ordinary brackets (· · ·), complete antisymmetrization by square brackets [· · ·] including the normalization factor:
M(µ1...µk) =
1
k!
X
σ∈Sk
Mµσ(1)...µσ(k), M[µ1...µk] =
1
k!
X
σ∈Sk
(−)
σMµσ(1)...µσ(k)
,
where the sums run over all elements σ of the permutation group S
k
of k objects and
(−)
σ
is 1 for an even and −1 for an odd permutation.
Dependence of a function f on a set of fields φ
i and a finite number of their derivatives
is collectively denoted by f([φ]),
f([φ]) ≡ f(φ
i
, ∂µφ
i
, . . ., ∂(µ1...µr)φ
i
).
All our derivatives are left derivatives.
The antifield of a field φ
i
is denoted by φ
∗
i
; for instance the antifield corresponding
to the Yang-Mills gauge potential AI
µ
is A
∗µ
I
.
The Hodge dual of a p-form ω is denoted by ⋆ω,
ω =
1
p!
dxµ1
. . .dxµp ωµ1...µp, ⋆ω =
1
p!(n − p)! dxµ1
. . .dxµn−p
ǫµ1...µn ω
µn−p+1...µn
.
4

2 Introduction
2.1 Purpose of report
Gauge symmetries underlie all known fundamental interactions. While the existence
of the gravitational force can be viewed as a consequence of the invariance of the laws
of physics under arbitrary spacetime diffeomorphisms, the non-gravitational interactions are dictated by the invariance under an internal non-Abelian gauge symmetry.
It has been appreciated in the last twenty years or so that many physical questions concerning local gauge theories can be powerfully reformulated in terms of local
BRST cohomology. The BRST differential was initially introduced in the context
of perturbative quantum Yang-Mills theory in four dimensions [45, 46, 47, 48, 209].
One of the aims was to relate the Slavnov-Taylor identities [188, 200] underlying the
proof of power-counting renormalizability [145, 146, 147, 148, 168, 169, 170, 171] to
an invariance of the gauge-fixed action (for a recent historical account, see [233]).
However, it was quickly realized that the scope of BRST theory is much wider. It
can not only be formulated for any theory with a gauge freedom, but also it is quite
useful at a purely classical level.
The purpose of this report is to discuss in detail the local BRST cohomology for
gauge theories of the Yang-Mills type. We do so by emphasizing whenever possible
the general properties of the BRST cohomology that remain valid in other contexts.
At the end of the report, we give some references to papers where the local BRST
cohomology is computed for other gauge theories by means of similar techniques.
2.2 Gauge theories of the Yang-Mills type
We first define the BRST differential in the Yang-Mills context. The Yang-Mills gauge
potential is a one-form, which we denote by AI = dxµAI
µ
. The gauge group can be
any finite dimensional group of the form G = G0 ×G1, where G0 is Abelian and G1 is
semi-simple. In practice, G is compact so that G0 is a product of U(1) factors while
G1 is compact and semi-simple. This makes the standard Yang-Mills kinetic term
definite positive. However, it will not be necessary to make this assumption for the
cohomological calculation. This is important as non-compact gauge groups arise in
gravity or supergravity. The Lie algebra of the gauge group is denoted by G.
The matter fields are denoted by ψ
i
and can be bosonic or fermionic. They
are assumed to transform linearly under the gauge group according to a completely
reducible representation. The corresponding representation matrices of G are denoted
by TI and the structure constants of G in that basis are written fIJ
K,
[TI , TJ] = fIJ
KTK . (2.1)
The field strengths and the covariant derivatives of the matter fields are denoted
by F
I
µν and Dµψ
i
respectively,
F
I
µν = ∂µA
I
ν − ∂νA
I
µ + e fJK
IA
J
µA
K
ν
, (2.2)
Dµψ
i = ∂µψi + e AI
µT
i
Ijψ
j
. (2.3)
5

Here e denotes the gauge coupling constant(s) (one for each simple or abelian factor).
The (infinitesimal) gauge transformations read
δǫA
I
µ = Dµǫ
I
, δǫψ
i = −e ǫITi
Ijψ
j
, (2.4)
where the ǫ
I are the ”gauge parameters” and
Dµǫ
I = ∂µǫI + e fJK
IA
J
µ
ǫ
K. (2.5)
In the BRST formalism, the gauge parameters are replaced by anticommuting fields
C
I
; these are the “ghost fields” of [104, 84, 102].
The Lagrangian L is a function of the fields and their derivatives up to a finite
order (“local function”),
L = L([A
I
µ
], [ψ
i
]) (2.6)
(see section 1 for our notation and conventions). It is invariant under the gauge
transformations (2.4) up to a total derivative, δǫL = ∂µk
µ
for some k
µ
that may be
zero. The detailed form of the Lagrangian is left open at this stage except that we
assume that the matter sector does not carry a gauge-invariance of its own, so that
(2.4) are the only gauge symmetries. This requirement is made for definiteness. The
matter fields could carry further gauge symmetries (e.g., p-form gauge symmetries)
which would bring in further ghosts; these could be discussed along the same lines
but for definiteness and simplicity, we exclude this possibility.
A theory with the above field content and gauge symmetries is said to be of the
“Yang-Mills type”. Specific forms of the Lagrangian are L = (−1/4)δIJF
I
µνF
Jµν
,
for which δǫL = 0 (Yang-Mills original theory [229]) or d
3xL = Tr(AdA + (e/3)A3
)
which is invariant only up to a non-vanishing surface term, δǫL = ∂µk
µ with kµ 6= 0
(Chern-Simons theory in 3 dimensions [80]).
We shall also consider “effective Yang-Mills theories” for which the Lagrangian
contains all possible terms compatible with gauge invariance [119, 224] and thus
involves derivatives of arbitrarily high order.
In physical applications one usually assumes, of course, that L is in addition
Lorentz or Poincar´e invariant. The cohomological considerations actually go through
without this assumption.
The BRST differential acts in an enlarged space that contains not only the original
fields and the ghosts, but also sources for the BRST variations of the fields and
the ghosts. These sources are denoted by A
∗µ
I
, ψ
∗
i and C
∗
I
respectively, and have
Grassmann parity opposite to the one of the corresponding fields. They have been
introduced in order to control how the BRST symmetry gets renormalized [45, 46,
47, 231, 232]. They play a crucial role in the BV construction [28, 29, 30] where they
are known as the antifields; for this reason, they will be indifferently called antifields
or BRST sources here.
The BRST-differential decomposes into the sum of two differentials
s = δ + γ (2.7)
6

with δ and γ acting as
Z δZ γZ
AI
µ
0 DµC
I
ψ
i 0 −e CIT
i
Ijψ
j
C
I 0
1
2
e fKJ
I C
JCK
C
∗
I −DµA
∗µ
I − e ψ∗
i T
i
Ijψ
j
e fJI
K C
JC∗
K
A
∗µ
I L
µ
I
e fJI
K C
JA
∗µ
K
ψ
∗
i Li e CIψ
∗
j T
j
Ii
(2.8)
where
DµC
I = ∂µCI + e fJK
IA
J
µC
K (2.9)
DµA
∗µ
I = ∂µA
∗µ
I − e fJI
KA
J
µA
∗µ
K (2.10)
L
µ
I =
δL
δAI
µ
, Li = (−)
ǫi
δL
δψi
. (2.11)
Here δL/δφ denotes the Euler-Lagrange derivative of L with respect to φ (taken from
the left), and ǫiis the Grassmann parity of ψ
i
(ǫi = 0 for a boson, ǫi = 1 for a
fermion). The parity dependent sign in Li originates from the convention that δ is
defined through Euler-Lagrange right-derivatives of L.
δ, γ (and thus s) are extended to the derivatives of the variables by the rules
δ∂µ = ∂µδ, γ∂µ = ∂µγ. These rules imply δd + dδ = γd + dγ = sd + ds = 0, where d
is the exterior spacetime derivative d = dxµ∂µ, because dxµis odd. Furthermore, δ,
γ, s and d act as left (anti-)derivations, e.g., δ(ab) = (δa)b + (−1)ǫaaδb, where ǫa is
the Grassmann parity of a.
The BRST differential is usually not presented in the above manner in the literature; we shall make contact with the more familiar formulation in the appendix
2.A below. However, we point out already that on the fields AI
µ
, ψ
i and the ghosts
C
I
, s reduces to γ and the BRST transformation takes the familiar form of a “gauge
transformation in which the gauge parameters are replaced by the ghosts” (for the
fields AI
µ
and ψ
i
), combined with sCI =
1
2
efKJ
IC
JCK in order to achieve nilpotency.
The differential δ, known as the Koszul-Tate differential, acts non-trivially only on
the antifields. It turns out to play an equally important rˆole in the formalism.
The decomposition (2.7) is related to the various gradings that one introduces in
the algebra generated by the fields, ghosts and antifields. The gradings are the pure
ghost number puregh, the antifield number antifd and the (total) ghost number gh.
They are not independent but related through
gh = puregh − antifd. (2.12)
The antifield number is also known as “antighost number”. The gradings of the basic
7

variables are given by
Z puregh(Z) antifd(Z) gh(Z)
AI
µ
0 0 0
ψ
i 0 0 0
C
I 1 0 1
C
∗
I
0 2 −2
A
∗µ
I
0 1 −1
ψ
∗
i 0 1 −1
(2.13)
The BRST differential and the differentials δ and γ all increase the ghost number
by one unit. The differential δ does so by decreasing the antifield number by one unit
while leaving the pure ghost number unchanged, while γ does so by increasing the
pure ghost number by one unit while leaving the antifield number unchanged. Thus,
one has antifd(δ) = −1 and antifd(γ) = 0. The decomposition (2.7) corresponds to an
expansion of s according to the antifield number, s =
P
k≥−1
sk, with antifd(sk) = k,
s−1 = δ and s0 = γ. For Yang-Mills gauge models, the expansion stops at γ. For
generic gauge theories, in particular theories with open algebras, there are higherorder terms sk, k ≥ 1 (when the gauge algebra closes off-shell, s1, s2, . . . vanish on
the fields, but not necessarily on the antifields).
2.3 Relevance of BRST cohomology
As stated above, the BRST symmetry provides an extremely efficient tool for investigating many aspects of a gauge theory. We review in this subsection the contexts
in which it is useful. We shall only list the physical questions connected with BRST
cohomological groups without making explicitly the connection here. This connection
can be found in the references listed in the course of the discussion. [Some comments
on the link between the BRST symmetry and perturbative renormalization are surveyed – very briefly – in appendix 2.A below to indicate the connection with the
gauge-fixed formulation in which these questions arose first.]
A crucial feature of the BRST differential s is that it is a differential, i.e., it
squares to zero,
s
2 = 0. (2.14)
In Yang-Mills type theories (and in other gauge theories for which s = δ + γ) this is
equivalent to the fact that δ and γ are differentials that anticommute,
δ
2 = 0, δγ + γδ = 0, γ2 = 0. (2.15)
The BRST cohomology is defined as follows. First, the BRST cocycles A are
objects that are “BRST -closed”, i.e., in the kernel of s,
sA = 0. (2.16)
8

Because s squares to zero, the BRST-coboundaries, i.e., the objects that are BRSTexact (in the image of s) are automatically closed,
A = sB ⇒ sA = 0. (2.17)
The BRST-cohomology is defined as the quotient space Ker s/Im s,
H(s) = Ker s
Im s
. (2.18)
An element in H(s) is an equivalence class of BRST-cocycles, where two BRSTcocycles are identified if they differ by a BRST-coboundary. One defines similarly
H(δ) and H(γ).
One can consider the BRST cohomology in the space of local functions or in the
space of local functionals. In the first instance, the “cochains” are local functions,
i.e., are functions of the fields, the ghosts, the antifields and a finite number of their
derivatives. In the second instance, the cochains are local functionals i.e., integrals of
local volume-forms, A =
R
a, a = f dnx, where f is a local function in the above sense
(n denotes the spacetime dimension). When rewritten in terms of the integrands
(see subsection 4.4), the BRST cocycle and coboundary conditions s
R
a = 0 and
R
a = s
R
b become respectively
sa + dm = 0 (cocycle condition), (2.19)
a = sb + dn (coboundary condition), (2.20)
for some local (n − 1)-forms m and n. For this reason, we shall reserve the notation
H(s) for the BRST cohomology in the space of local functions and denote by H(s|d)
the BRST cohomology in the space of local functionals. So H(s|d) is defined by (2.19)
and (2.20), while H(s) is defined by
sa = 0 (cocycle condition), (2.21)
a = sb (coboundary condition). (2.22)
In both cases, a and b (and m, n) are local forms.
One may of course fix the ghost number and consider cochains with definite
ghost number. At ghost number j, the corresponding groups are denoted Hj(s)
and Hj,n(s|d) respectively, where in the latter instance the cochains have form-degree
equal to the spacetime dimension n. The calculation of Hj,n(s|d) is more complicated
than that of Hj(s) because one must allow for the possibility to integrate by parts.
It is useful to consider the problem defined by (2.19), (2.20) for other values p of the
form-degree. The corresponding cohomology groups are denoted by Hj,p(s|d).
Both cohomologies H(s) and H(s|d) capture important physical information
