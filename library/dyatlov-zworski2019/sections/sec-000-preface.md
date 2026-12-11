---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-000-preface
section_title: "PREFACE"
section_number: null
pages: 3-11
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
Mathematicians are Frenchmen of sorts: whatever one says to
them they translate into their own language and then it becomes
something entirely diﬀerent.
Johann Wolfgang von Goethe, Maximen und Reﬂexionen, 1840
The purpose of this book is to provide a broad introduction to the theory
of scattering resonances.
Scattering resonances appear in many branches of mathematics, physics
and engineering. They generalize eigenvalues or bound states for systems in
which energy can scatter to inﬁnity. A typical state has then a rate of oscil-
lation (just as a bound state does) and a rate of decay. Although the notion
is intrinsically dynamical, an elegant mathematical formulation comes from
considering meromorphic continuations of Green’s functions or scattering
matrices. The poles of these meromorphic continuations capture the phys-
ical information by identifying the rate of oscillations with the real part of
a pole and the rate of decay with its imaginary part. The resonant state,
which is the corresponding wave function, then appears in the residue of the
meromorphically continued operator. An example from pure mathematics
is given by the zeros of the Riemann zeta function: they are, essentially, the
resonances of the Laplacian on the modular surface. The Riemann hypoth-
esis then states that the decay rates for the modular surface are all either
0 or 1
4. A standard example from physics is given by shape resonances cre-
ated when the interaction region is separated from free space by a potential
barrier. The decay rate is then exponentially small in a way depending on
the width of the barrier.
3
4
PREFACE
In the book we provide an introduction to mathematical techniques used
in the study of scattering resonances, concentrating on simplest models but
providing references to modern literature and indications of what happens
in more general situations. Some chapters (such as Chapter 2 and 3) are
meant to be easily accessible and others (such as Chapter 5) somewhat more
demanding. The rather substantial set of appendices provides detailed ac-
counts of most methods needed in the text. A diagram representing the
dependencies of various sections is presented at the end of Chapter 1. The
choice of topics is necessarily determined by the research interests of the
authors and many important aspects of the subject are not covered. We
also stayed away from exciting but technical developments such as precise
asymptotics for shape resonances, fractal Weyl laws, resonance gaps for
chaotic systems or the applications of scattering theory to hyperbolic dy-
namical systems – see the survey [Zw17] for an overview and references.
SD was introduced to scattering resonances by MZ who in turn had
the good fortune to be introduced to this ﬁeld by Richard Melrose.
We
would like to thank him for his generous guidance and insights and for his
foundational results on resonance counting and trace formulas.
The view point and many discoveries of Johannes Sj¨ostrand changed
the subject in a profound way. MZ was privileged to maintain a long col-
laboration with him and would like to thank him for sharing his ideas and
expertise over the years.
Many other colleagues and collaborators have contributed to our under-
standing of the subject and special thanks are due to Ivana Alexandrova,
Jean-Fran¸cois Bony, David Bindel, Paul Brumer, Nicolas Burq, Tanya Chris-
tiansen, Kiril Datchev, Fr´ed´eric Faure, JeﬀGalkowski, Colin Guillarmou,
Laurent Guillop´e, Bernard Helﬀer, Peter Hintz, Michael Hitrik, Long Jin,
Ulrich Kuhl, Andr´e Martinez, William H. Miller, Shu Nakamura, Fr´ed´eric
Naud, St´ephane Nonnenmacher, Galina Perelman, Vesselin Petkov, Jim Ral-
ston, Antˆonio S´a Barreto, Hart Smith, Plamen Stefanov, Siu-Hung Tang,
Jared Wunsch, Andr´as Vasy and Georgi Vodev.
The project of writing this book started during lectures given at Uni-
versit´e de Paris-Nord in the Spring of 2011 by MZ and attended by SD. We
are grateful for the support of the Chaire d’Excellence at the Laboratoire
Analyse, G´eom´etrie et Applications there and for the generous hospitality
extended by the Laboratoire to the authors in 2011. Particular thanks are
due to Jean-Marc Delort, Alain Grigis, David Dos Santos Ferreira and Ma-
her Zerzeri.
Chapter 2 developed from notes on one dimensional scattering written
by Siu-Hung Tang and MZ in 2001 [TZ01] – we are grateful for his help on
that project and for allowing us to use that material.
PREFACE
5
Simon Becker’s careful reading of the ﬁnal version eliminated count-
less mistakes: we and the readers of this book owe him a great debt. We
are are also particularly grateful to Alexis Drouot, Benjamin K¨uster, Hari
Manoharan, Alberto Parmeggiani, Euan Spence, Jian Wang, Tobias Weich,
Mengxuan Yang and the three anonymous reviewers of the book for their
helpful comments and corrections.
Peter Hintz helped us with the translation of Goethe’s maxim for the
epigraph.
During the writing of this book SD was partially supported by the Clay
Research Fellowship, Sloan Research Fellowship and the National Science
Foundation grant DMS-1749858. MZ was partially supported by the Na-
tional Science Foundation grants DMS-1201417, DMS-1500852 and by a
2017/2018 Simons Fellowship.
Contents
Preface
3
Chapter 1.
Introduction
11
§1.1.
Resonances in scattering theory
11
§1.2.
Semiclassical study of resonances
17
§1.3.
Some examples
18
§1.4.
Overview
23
Part 1. POTENTIAL SCATTERING
Chapter 2.
Scattering resonances in dimension one
31
§2.1.
Outgoing and incoming solutions
32
§2.2.
Meromorphic continuation
36
§2.3.
Expansions of scattered waves
49
§2.4.
Scattering matrix in dimension one
55
§2.5.
Asymptotics for the counting function
62
§2.6.
Trace and Breit–Wigner formulas
69
§2.7.
Complex scaling in one dimension
81
§2.8.
Semiclassical study of resonances
92
§2.9.
Notes
102
§2.10.
Exercises
103
Chapter 3.
Scattering resonances in odd dimensions
105
§3.1.
Free resolvent in odd dimensions
106
§3.2.
Meromorphic continuation
118
7
8
Contents
§3.3.
Resolvent at zero energy
126
§3.4.
Upper bounds on the number of resonances
135
§3.5.
Complex valued potentials with no resonances
139
§3.6.
Outgoing solutions and Rellich’s theorem
141
§3.7.
The scattering matrix
152
§3.8.
More on distorted plane waves
165
§3.9.
The Birman–Kre˘ın trace formula
169
§3.10.
The Melrose trace formula
187
§3.11.
Scattering asymptotics
197
§3.12.
Existence of resonances for real potentials
215
§3.13.
Notes
217
§3.14.
Exercises
220
Part 2. GEOMETRIC SCATTERING
Chapter 4.
Black box scattering in Rn
225
§4.1.
General assumptions
226
§4.2.
Meromorphic continuation
231
§4.3.
Upper bounds on the number of resonances
243
§4.4.
Plane waves and the scattering matrix
258
§4.5.
Complex scaling
275
§4.6.
Singularities and resonance free regions
296
§4.7.
Notes
308
§4.8.
Exercises
310
Chapter 5.
Scattering on hyperbolic manifolds
313
§5.1.
Asymptotically hyperbolic manifolds
315
§5.2.
A motivating example
322
§5.3.
The modiﬁed Laplacian
325
§5.4.
Phase space dynamics
331
§5.5.
Propagation estimates
340
§5.6.
Meromorphic continuation
349
§5.7.
Applications to general relativity
359
§5.8.
Notes
370
§5.9.
Exercises
372
Part 3. RESONANCES IN THE SEMICLASSICAL LIMIT
Contents
9
Chapter 6.
Resonance free regions
379
§6.1.
Geometry of trapping
381
§6.2.
Resonances in strips
388
§6.3.
Normally hyperbolic trapping
400
§6.4.
Logarithmic resonance free regions
411
§6.5.
Lower bounds on resonance widths
416
§6.6.
Notes
426
§6.7.
Exercises
429
Chapter 7.
Resonances and trapping
433
§7.1.
Lower bounds on the resolvent
434
§7.2.
Semiclassical growth estimates
440
§7.3.
From quasimodes to resonances
445
§7.4.
The Sj¨ostrand trace formula
454
§7.5.
Resonance expansions for strong trapping
464
§7.6.
Notes
475
§7.7.
Exercises
476
Part 4. APPENDICES
Appendix A.
Notation
483
§A.1.
Basic notation
483
§A.2.
Functions
484
§A.3.
Spaces of functions
485
§A.4.
Operators
485
§A.5.
Estimates
486
§A.6.
Tempered distributions
487
§A.7.
Distributions on manifolds and Schwartz kernels
488
Appendix B.
Spectral theory
491
§B.1.
Spectral theory of self-adjoint operators
491
§B.2.
Functional calculus
496
§B.3.
Singular values
496
§B.4.
The trace class
500
§B.5.
Weyl inequalities and Fredholm determinants
505
§B.6.
Lidski˘ı’s theorem
512
§B.7.
Notes
514
10
Contents
§B.8.
Exercises
514
Appendix C.
Fredholm theory
515
§C.1.
Grushin problems
515
§C.2.
Fredholm operators
517
§C.3.
Meromorphic continuation of operators
521
§C.4.
Gohberg–Sigal theory
524
§C.5.
Notes
532
§C.6.
Exercises
532
Appendix D.
Complex analysis
535
§D.1.
General facts
535
§D.2.
Entire functions
539
Appendix E.
Semiclassical analysis
543
§E.1.
Pseudodiﬀerential operators
544
§E.2.
Wavefront sets and ellipticity
564
§E.3.
Semiclassical defect measures
574
§E.4.
Propagation estimates
577
§E.5.
Hyperbolic estimates
594
§E.6.
Notes
610
§E.7.
Exercises
611
Bibliography
621
Index
637
Chapter 1
