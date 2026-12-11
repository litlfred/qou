---
doc_id: arxiv-q-alg-9606021v4
doc_title: "arXiv:q-alg/9606021v4 3 Jun 1999"
section_id: sec-001-11-reminders-about-quasi-triangular-quasi-hopf-a
section_title: "Reminders about quasi-triangular quasi-Hopf algebras"
section_number: 1.1
pages: 1-2
source_pdf: 9606021v4.pdf
source_sha256: e87d99469d6e8214
toc_source: inferred
doc_brief: "arXiv:q-alg/9606021v4 3 Jun 1999 — We present a formalism within which the relationship (discovered by Drinfel’d in [Dr1, Dr2]) between associators (for quasi-triangular quasi-Hopf algebras) and (a"
---
Reminders about quasi-triangular quasi-Hopf algebras
1
1.2.
What we do
2
1.3.
Acknowledgement
4
2.
The basic deﬁnitions
4
2.1.
Parenthesized braids and GT
4
2.2.
Parenthesized chord diagrams and GRT
8
3.
Isomorphisms and associators
11
4.
The Main Theorem
15
4.1.
The statement, consequences, and ﬁrst reduction
15
4.2.
More on the group \
GRT
15
4.3.
The second reduction
18
4.4.
A cohomological interlude
19
4.5.
Proof of the semi-classical hexagon equation
20
5.
Just for completeness
22
References
24
1. Introduction
1.1. Reminders about quasi-triangular quasi-Hopf algebras. A quasi-triangular quasi-
Hopf algebra [Dr1] is an algebra A together with a not-quite-cocommutative and not-quite-
coassociative coproduct ∆, whose failure to be cocommutative is “controlled” by some ele-
ment R ∈A⊗2 and whose failure to be coassociative is “controlled” by some element Φ ∈A⊗3
Date: This edition: Oct. 19, 1998;
First edition: June 21, 1996.
This article is available electronically at http://www.ma.huji.ac.il/∼drorbn, and at
http://xxx.lanl.gov/abs/q-alg/9606021.
1
2
DROR BAR-NATAN
(for more details, see [Dr1] or [Ka, SS]). For the representations of A to form a tensor cate-
gory, R and Φ have to obey the so-called “pentagon”
and “hexagon”
± equations (see
section 3). In [Dr1] Drinfel’d ﬁnds a “universal” formula (RKZ, ΦKZ) for a solution of
and
± by considering holonomies of the so-called Knizhnik-Zamolodchikov connection. The
formula RKZ is very simple — RKZ is in a clear sense “an exponential”. The formula ΦKZ
is somewhat less satisfactory, as it requires analysis — diﬀerential equations and/or iterated
integrals whose values are most likely transcendental numbers [Dr1, LM1, Za].
In [Dr2]
Drinfel’d proves that there is an iterative algebraic procedure for ﬁnding a universal formula
for a solution (R, Φ) of
,
± (with R = RKZ), and that such a universal formula (called
an associator) can be found iteratively and over the rationals.
Associators (and the iterative procedure for constructing them) are important in the theory
of ﬁnite-type invariants of knots (Vassiliev invariants) [B-N5, B-N3, Ca, Ka, LM1, Pi] and of
3-manifolds [LMO, Le]. Recently, Etingof and Kazhdan [EK1, EK2] used associators to show
that any Lie bialgebra can be quantized. Their results become algorithmically computable
once we know that an associator can be found iteratively.1
Unfortunately, Drinfel’d’s paper is complicated and hard to read. It involves the intro-
duction, almost “out of thin air”, of two groups, d
GT and \
GRT, that act on the set [
ASS
of all associators. Both groups act simply transitively on [
ASS, with d
GT acting on the
right and \
GRT on the left, and the two actions commute. He then studies these groups
and their actions on [
ASS to deduce the existence of formulae better then ΦKZ. Drinfel’d’s
“Grothendieck-Teichmuller” group d
GT is closely related to number theory and the group
Gal(¯Q/Q). See [Dr2, Sc]. \
GRT is in some sense a “gRaded” version of d
GT, explaining why
Drinfel’d inserted an R in the middle of its name.
