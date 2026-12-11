---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-087-c1-grushin-problems
section_title: "C.1. Grushin problems"
section_number: null
pages: 515-517
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
Linear algebra. The Schur complement formula for two-by-two systems
of matrices states that if
 P
R−
R+
R+−
−1
=
 E
E+
E−
E−+

,
then P is invertible if and only if E−+ is invertible, with
(C.1.1)
P −1 = E −E+E−1
−+E−,
E−1
−+ = R+−−R+P −1R−.
Generalization. We can generalize to problems of the form
(C.1.2)
 P
R−
R+
R+−
  u
u−

=
 v
v+

515
516
C. GRUSHIN PROBLEMS
where
P : X1 →X2,
R+ : X1 →X+,
R−: X−→X2,
R+−: X−→X+.
are bounded operators on Banach spaces X1, X2, X+, X−. If the operator
(C.1.2) has a bounded inverse from X2 ⊕X+ →X1 ⊕X−then, just as
for matrices, invertibility of P is equivalent to the invertibility of E−+ and
(C.1.1) holds.
DEFINITION C.1. When R−+ = 0 we call (C.1.2) a Grushin problem:
 P
R−
R+
0
  u
u−

=
 v
v+

,
P : X1 →X2,
R+ : X1 →X+,
R−: X−→X2,
(C.1.3)
If the Grushin problem (C.1.3) is invertible, we call it well-posed and we
write its inverse as follows:
(C.1.4)
 u
u−

=
 E
E+
E−
E−+
  v
v+

for operators
E : X2 →X1,
E−+ : X+ →X−,
E+ : X+ →X1,
E−: X2 →X−.
In practice, we start with an operator P and build a Grushin problem
by choosing R± so taht (C.1.3) is invertible.
The following lemma is immediate:
LEMMA C.2 (The operators in a Grushin problem). If (C.1.3) is
well-posed, then the operators R+, E−are surjective, and the operators E+,
R−are injective.
The next lemma is a result of a Neumann series calculation:
LEMMA C.3 (Perturbation of a Grushin problem). Suppose that
(C.1.3) is well posed with the inverse given by (C.1.4). If A : X1 →X2 is a
bounded operator satisfying
(C.1.5)
max (∥EA∥X1→X1, ∥AE∥X2→X2) < 1.
Then the Grushin problem
(C.1.6)
 P + A
R−
R+
0

,
is well posed with the inverse
 F
F+
F−
F−+

,
