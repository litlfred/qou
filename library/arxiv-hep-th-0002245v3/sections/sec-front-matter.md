---
doc_id: arxiv-hep-th-0002245v3
doc_title: "arXiv:hep-th/0002245v3 13 Nov 2000"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-5
source_pdf: 0002245v3.pdf
source_sha256: 5ee9e6cfdd557a06
toc_source: inferred
---
arXiv:hep-th/0002245v3  13 Nov 2000
hep-th/0002245
ITP-UH-03/00
ULB-TH-00/05
Journal reference:
Physics Reports, Volume 338, Number 5, November 2000, pp. 43 9-569
Local BRST cohomology in gauge theories
Glenn Barnich a,b, Friedemann Brandt c, Marc Henneaux a,d
a Physique Th´ eorique et Math´ ematique, Universit´ e Libre de Bruxelles,
Boulevard du Triomphe, Campus Plaine C.P. 231, B-1050 Bruxe lles, Belgium
b Departament de F ´ ısica Te` orica, Universitat de Val` encia, C. Dr. Moliner 50,
E-46100 Burjassot (Val` encia), Spain
c Institut f¨ ur Theoretische Physik, Universit¨ at Hannover, Appelstr. 2,
D-30167 Hannover, Germany
d Centro de Estudios Cient ´ ıﬁcos, Casilla 1469, Valdivia, Ch ile
E-mail: gbarnich@ulb.ac.be, brandt@itp.uni-hannover.d e, henneaux@ulb.ac.be
Abstract
The general solution of the anomaly consistency condition ( Wess-Zumino
equation) has been found recently for Yang-Mills gauge theo ry. The general
form of the counterterms arising in the renormalization of g auge invariant oper-
ators (Kluberg-Stern and Zuber conjecture) and in gauge the ories of the Yang-
Mills type with non power counting renormalizable coupling s has also been
worked out in any number of spacetime dimensions. This Physi cs Report is
devoted to reviewing in a self-contained manner these resul ts and their proofs.
This involves computing cohomology groups of the diﬀerenti al introduced by
Becchi, Rouet, Stora and Tyutin, with the sources of the BRST variations of the
ﬁelds (“antiﬁelds”) included in the problem. Applications of this computation
to other physical questions (classical deformations of the action, conservation
laws) are also considered. The general algebraic technique s developed in the
Report can be applied to other gauge theories, for which rele vant references
are given.
Contents
1 Conventions and notation 4
2 Introduction 5
2.1 Purpose of report . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 5
2.2 Gauge theories of the Yang-Mills type . . . . . . . . . . . . . . . . . . 5
2.3 Relevance of BRST cohomology . . . . . . . . . . . . . . . . . . . . . 8
2.4 Cohomology and antiﬁelds . . . . . . . . . . . . . . . . . . . . . . . . 13
2.5 Further comments . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 14
2.6 Appendix 2.A: Gauge-ﬁxing and antighosts . . . . . . . . . . . . . . . 14
2.7 Appendix 2.B: Contractible pairs . . . . . . . . . . . . . . . . . . . . 18
3 Outline of report 20
4 Locality - Algebraic Poincar´ e lemma: H(d) 22
4.1 Local functions and jet-spaces . . . . . . . . . . . . . . . . . . . . . . 22
4.2 Local functionals - Local p-forms . . . . . . . . . . . . . . . . . . . . 23
4.3 Total and Euler-Lagrange derivatives . . . . . . . . . . . . . . . . . . 23
4.4 Relation between local functionals and local functions . . . . . . . . . 24
4.5 Algebraic Poincar´ e lemma - H(d) . . . . . . . . . . . . . . . . . . . . 25
4.6 Cohomology of d in the complex of x-independent local forms . . . . 27
4.7 Eﬀective ﬁeld theories . . . . . . . . . . . . . . . . . . . . . . . . . . 28
4.8 A guide to the literature . . . . . . . . . . . . . . . . . . . . . . . . . 28
5 Equations of motion and Koszul-Tate diﬀerential: H(δ) 29
5.1 Regularity conditions . . . . . . . . . . . . . . . . . . . . . . . . . . . 2 9
5.1.1 Stationary surface . . . . . . . . . . . . . . . . . . . . . . . . . 29
5.1.2 Noether identities . . . . . . . . . . . . . . . . . . . . . . . . . 29
5.1.3 Statement of regularity conditions . . . . . . . . . . . . . . . . 30
5.1.4 Weakly vanishing forms . . . . . . . . . . . . . . . . . . . . . 33
5.2 Koszul-Tate resolution . . . . . . . . . . . . . . . . . . . . . . . . . . 3 3
5.3 Eﬀective ﬁeld theories . . . . . . . . . . . . . . . . . . . . . . . . . . 35
6 Conservation laws and symmetries: H(δ|d) 36
6.1 Cohomological version of Noether’s ﬁrst theorem . . . . . . . . . . . . 36
6.2 Characteristic cohomology and H(δ|d) . . . . . . . . . . . . . . . . . 39
6.3 Ghosts and H(δ|d) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 41
6.4 General results on H(δ|d) . . . . . . . . . . . . . . . . . . . . . . . . 42
6.4.1 Cauchy order . . . . . . . . . . . . . . . . . . . . . . . . . . . 42
6.4.2 Linearizable theories . . . . . . . . . . . . . . . . . . . . . . . 43
6.4.3 Control of locality. Normal theories . . . . . . . . . . . . . . . 44
6.4.4 Global reducibility identities and H n
2 (δ|d) . . . . . . . . . . . . 45
6.4.5 Results for Yang-Mills gauge models . . . . . . . . . . . . . . 4 6
6.5 Comments . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 48
6.6 Appendix 6.A: Noether’s second theorem . . . . . . . . . . . . . . . . 48
6.7 Appendix 6.B: Proofs of theorems 6.4, 6.5 and 6.6 . . . . . . . . . . . 52
7 Homological perturbation theory 56
7.1 The longitudinal diﬀerential γ . . . . . . . . . . . . . . . . . . . . . . 56
7.2 Decomposition of BRST cohomology . . . . . . . . . . . . . . . . . . 5 7
7.3 Bounded antiﬁeld number . . . . . . . . . . . . . . . . . . . . . . . . 59
7.4 Comments . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 60
8 Lie algebra cohomology: H(s) and H(γ) in Yang-Mills type theories 61
8.1 Eliminating the derivatives of the ghosts . . . . . . . . . . . . . . . . 61
8.2 Lie algebra cohomology with coeﬃcients in a representat ion . . . . . 62
8.3 H(s) versus H(γ) . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 63
8.4 Whitehead’s theorem . . . . . . . . . . . . . . . . . . . . . . . . . . . 64
8.5 Lie algebra cohomology - Primitive elements . . . . . . . . . . . . . . 65
8.6 Implications for the renormalization of local gauge inv ariant operators 68
8.7 Appendix 8.A: Proof of theorem 8.1 . . . . . . . . . . . . . . . . . . . 68
9 Descent equations: H(s|d) 70
9.1 Introduction . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 70
9.2 General properties of the descent equations . . . . . . . . . . . . . . . 70
9.3 Lifts and obstructions . . . . . . . . . . . . . . . . . . . . . . . . . . 72
9.4 Length of chains and structure of H(s|d) . . . . . . . . . . . . . . . . 73
9.5 Descent equations with weaker assumptions on H(d) . . . . . . . . . 75
9.6 Cohomology of s +d . . . . . . . . . . . . . . . . . . . . . . . . . . . 77
9.7 Appendix 9.A: Proof of theorem 9.1 . . . . . . . . . . . . . . . . . . . 78
9.8 Appendix 9.B: Proof of theorem 9.2 . . . . . . . . . . . . . . . . . . . 79
10 Cohomology in the small algebra 81
10.1 Deﬁnition of small algebra . . . . . . . . . . . . . . . . . . . . . . . . 81
10.2 Universal algebra . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 81
10.3 Cohomology of d in the small algebra . . . . . . . . . . . . . . . . . . 84
10.4 Cohomology of sA . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 84
10.5 Cohomology of s in the small algebra . . . . . . . . . . . . . . . . . . 86
10.6 Transgression formulae . . . . . . . . . . . . . . . . . . . . . . . . . . 87
10.7 H(s|d) in the small algebra . . . . . . . . . . . . . . . . . . . . . . . . 90
10.8 H 0,n(s|d) and H 1,n(s|d) in the small algebra . . . . . . . . . . . . . . 91
10.9 Examples . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 93
11 General solution of the consistency condition in Yang-Mi lls type
theories 95
11.1 Assumptions . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 95
11.2 Outline of the derivation and result . . . . . . . . . . . . . . . . . . . 97
11.2.1 Solutions with a trivial descent. . . . . . . . . . . . . . . . . . 98
11.2.2 Lifts and equivariant characteristic cohomology . . . . . . . . 98
11.2.3 Solutions with a nontrivial descent . . . . . . . . . . . . . . . 100
11.3 Main result and its proof . . . . . . . . . . . . . . . . . . . . . . . . . 1 03
11.4 Appendix 11.A: 2-dimensional pure Yang-Mills theory . . . . . . . . . 110
12 Discussion of the results for Yang-Mills type theories 11 3
12.1 H −1,n(s|d): Global symmetries and Noether currents . . . . . . . . . 113
12.1.1 Solutions of the consistency condition at negative g host number 113
12.1.2 Structure of global symmetries and conserved curren ts. . . . . 114
12.1.3 Examples. . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 115
12.2 H 0,n(s|d): Deformations and BRST-invariant counterterms . . . . . . 11 7
12.3 H 1,n(s|d): Anomalies . . . . . . . . . . . . . . . . . . . . . . . . . . . 119
12.4 The cohomological groups H g,n(s|d) with g >1 . . . . . . . . . . . . 121
12.5 Appendix 12.A: Gauge covariance of global symmetries . . . . . . . . 121
13 Free abelian gauge ﬁelds 123
13.1 Pecularities of free abelian gauge ﬁelds . . . . . . . . . . . . . . . . . 123
13.2 Results . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 123
13.2.1 Results in form-degree p =n − 1 . . . . . . . . . . . . . . . . 123
13.2.2 Results in form-degree p =n . . . . . . . . . . . . . . . . . . . 125
13.3 Uniqueness of Yang-Mills cubic vertex . . . . . . . . . . . . . . . . . 127
14 Three-dimensional Chern-Simons theory 130
14.1 Introduction – H(s) . . . . . . . . . . . . . . . . . . . . . . . . . . . . 130
14.2 BRST cohomology in the case of x-dependent forms . . . . . . . . . . 131
14.3 BRST cohomology in the case of Poincar´ e invariant form s . . . . . . 132
14.4 Examples . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . . 133
15 References for other gauge theories 134
Acknowledgements 135
Bibliography 136
