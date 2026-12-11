---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-073-a3-spaces-of-functions
section_title: "A.3. Spaces of functions"
section_number: null
pages: 485-486
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
Here we present basic notation for functions and distributions on Rn: tem-
pered distributions are discussed in §A.6 the case of manifolds is discussed
in §A.7 and §E.1.8.
• C∞(Rn) denotes the space of smooth functions on Rn and C∞
c (Rn) the
space of smooth functions of compact support, that is of smooth functions
which vanish outside of a compact set.
• D′(Rn) denotes the space of distributions on Rn (dual space of C∞
c (Rn))
and E′(Rn) the space of distributions with compact supports (dual space of
C∞(Rn) – see [H¨oI, §2.1, §2.3] respectively.
• L2(Rn) denotes the space of square integrable functions with respect
to the Lebesgue measure on Rn. We also write
L2
comp(Rn) := {u ∈L2(Rn) : ∃R > 0 |x| > R =⇒|u(x)| = 0}.
L2
loc(Rn) := {u ∈D′(Rn) : ∀χ ∈C∞
c (Rn) χu ∈L2(Rn)}.
The same notation is used in the case of Sobolev spaces, Hs(Rn).
A.4. OPERATORS
We present our notational conventions for operators. Spectral and Fredholm
theories of operators are presented in Appendices B and C.
• A∗= adjoint of the operator A
[A, B] = adA B = AB −BA = commutator of A and B
σ(A) = symbol of the pseudodiﬀerential operator A
Spec(A) = spectrum of A.
tr(A) = trace of A.
486
A. ESTIMATES
• If A : X →Y is a bounded linear operator, we deﬁne the operator
norm
∥A∥:= sup{∥Au∥Y | ∥u∥X ≤1}.
We will often write this norm as
∥A∥X→Y
when we want to emphasize the spaces between which A maps.
The space of bounded linear operators from X to Y is denoted L(X, Y );
and the space of bounded linear operators from X to itself is denoted L(X).
