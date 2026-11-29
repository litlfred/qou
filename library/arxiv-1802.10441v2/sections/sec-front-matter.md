---
doc_id: arxiv-1802.10441v2
doc_title: "A Primer on Resurgent Transseries and Their Asymptotics"
section_id: sec-front-matter
section_title: "Front matter"
section_number: null
pages: 1-3
source_pdf: 1802.10441v2.pdf
source_sha256: 09567e3c413cfb2c
toc_source: outline
doc_brief: "A Primer on Resurgent Transseries and Their Asymptotics — The computation of observables in general interacting theories, be them quantum mechanical, ﬁeld, gauge or string theories, is a non-trivial"
---
Prepared for submission to JHEP
NSF-ITP-17-153
A Primer on Resurgent Transseries and Their Asymptotics
Inˆes Aniceto,a,b G¨ok¸ce Ba¸sar,c Ricardo Schiappa a,d
aKavli Institute for Theoretical Physics, University of California,
Santa Barbara, CA 93106, United States of America
bInstitute of Physics, Jagiellonian University, ul. Lojasiewicza 11, 30-348 Krak´ow, Poland
cDepartment of Physics, University of Illinois, Chicago, IL 60607, United States of America
dCAMGSD, Departamento de Matem´atica, Instituto Superior T´ecnico,
Universidade de Lisboa, 1049-001 Lisboa, Portugal
E-mail: ines@th.if.uj.edu.pl, gbasar@uic.edu,
schiappa@math.tecnico.ulisboa.pt
Abstract:
The computation of observables in general interacting theories, be them quantum
mechanical, ﬁeld, gauge or string theories, is a non-trivial problem which in many cases can
only be addressed by resorting to perturbative methods. In most physically interesting problems
these perturbative expansions result in asymptotic series with zero radius of convergence. These
asymptotic series then require the use of resurgence and transseries in order for the associated
observables to become nonperturbatively well-deﬁned. Resurgence encodes the complete large-
order asymptotic behaviour of the coeﬃcients from a perturbative expansion, generically in terms
of (multi) instanton sectors and for each problem in terms of its Stokes constants. Some observ-
ables arise from linear problems, and have a ﬁnite number of instanton sectors and associated
Stokes constants; some other observables arise from nonlinear problems, and have an inﬁnite
number of instanton sectors and Stokes constants. By means of two very explicit examples, and
with emphasis on a pedagogical style of presentation, this work aims at serving as a primer
on the aforementioned resurgent, large-order asymptotics of general perturbative expansions.
This includes discussions of transseries, Stokes phenomena, generalized steepest-descent meth-
ods, Borel transforms, nonlinear resonance, and alien calculus. Furthermore, resurgent proper-
ties of transseries—usually described mathematically via alien calculus—are recast in equivalent
physical languages: either a “statistical mechanical” language, as motions in chains and lattices;
or a “conformal ﬁeld theoretical” language, with underlying Virasoro-like algebraic structures.
Keywords: Resurgence, Transseries, Perturbation Theory, (Multi) Instantons, Renormalons,
Nonperturbative Path Integrals, Large-Order Behaviour, Asymptotics, Stokes Phenomena, Stokes
Constants, Lefschetz Thimbles, Complex Saddles, Borel Transform, Resonance, Alien Calculus
ArXiv ePrint: 1802.10441
arXiv:1802.10441v2  [hep-th]  31 Jan 2019
Contents
1
Introduction
2
2
Resurgent Analysis of a Quartic-Potential Integral
6
2.1
Phase Diagram from Stokes Phenomena
8
2.2
Basic Formulae for Resurgent Analysis
12
2.3
Asymptotics and Large-Order Behaviour: Partition Function
17
2.4
First Steps Towards Nonlinear Resurgent Analysis
20
2.5
Stokes Constants of Partition Function versus Free Energy
37
2.6
Asymptotics and Large-Order Behaviour: Free Energy
43
3
Lefschetz Thimbles for Linear Problems
57
4
Borel Transforms for Nonlinear Problems
66
5
Physical Resurgence: From Lattices to Virasoro Algebras
78
6
Resurgent Analysis of an Elliptic-Potential Integral
101
6.1
Phase Diagram from Stokes Phenomena
103
6.2
Basic Formulae for Resurgent Analysis
107
6.3
Asymptotics and Large-Order Behaviour: Partition Function
114
6.4
First Steps Towards Nonlinear Resurgent Analysis
116
6.5
Stokes Constants of Partition Function versus Free Energy
125
6.6
Asymptotics and Large-Order Behaviour: Free Energy
128
6.7
Nonlinear Resonance and Transseries Structures
136
6.8
Linear Resonant-Asymptotics: Partition Function
140
6.9
First Steps Towards Nonlinear Resonant Analysis
141
6.10 Stokes Constants of Partition Function versus Free Energy: Resonance
149
6.11 Nonlinear Resonant-Asymptotics: Free Energy
150
A Further Details on Alien Calculus
157
B Stokes Lines Within the WKB Expansion
168
C On the Nature of Strong-Coupling Expansions
171
D Recurrence Relations for Free Energies
174
E Further Details on Borel Transforms
177
– 1 –
