---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-079-b2-functional-calculus
section_title: "B.2. Functional calculus"
section_number: null
pages: 496-496
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
If A is a self-adjoint operator on a Hilbert space H and ϕ ∈L∞(R), the
spectral theorem (see Theorem B.8 for the statement and notation used
here) shows that we can deﬁne ϕ(A)x for x ∈D(A) by
ϕ(A)x := U∗Mϕ(f)Ux.
Since ϕ(A) is bounded and D(A) is dense this deﬁnes a bounded operator
ϕ(A) ∈L(H).
If ϕ ∈C∞
c (R) (or even ϕ ∈C2
c (R)) an elegant and useful formula for ϕ(A)
was given by Helﬀer–Sj¨ostrand – see Dimassi–Sj¨ostrand [DS99, Chapter 8]
for proofs and for references.
To present the Helﬀer–Sj¨ostrand formula we recall the notion of an al-
most analytic extension: we say that eϕ ∈C∞
c (C) is an almost analytic
extension of ϕ ∈C∞
c (R) if
(B.2.1)
eϕ|R = ϕ,
¯∂z eϕ(z) = O(| Im z|∞).
(Here ¯∂z := 1
2(∂x +i∂y), z = x+iy, is the Cauchy–Riemann operator.) Such
extensions can always be found – see [DS99, Chapter 8] or [H¨oI, after the
proof of Theorem 3.1.11].
Using this concept, for ϕ ∈C∞
c (R),
(B.2.2)
ϕ(A) = 1
π
Z
C
¯∂z eϕ(z)(A −z)−1dm(z),
where dm(z) = dxdy – see [DS99, Theorem 8.1]. In view of (B.2.1), the
integral converges in the sense of Riemann integration of operators in L(H).
