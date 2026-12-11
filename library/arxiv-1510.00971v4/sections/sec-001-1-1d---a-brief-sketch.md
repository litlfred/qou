---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-001-1-1d---a-brief-sketch
section_title: "1D - a brief sketch"
section_number: 1
pages: 4-4
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
In this section, we survey brieﬂy what is commonly called Floquet
(or Floquet-Lyapunov) theory [154, 274, 275], the main tool in study-
ing periodic linear ODEs and systems of ODEs.
Its basics can be
found in many ODE textbooks, e.g. in [8, 9, 69, 70]. There are also
nice books and surveys dedicated to (mostly spectral theory of) the
periodic ODEs of the second order, see e.g. [11,105,118,276], [26, Sec-
tion 2.8], [357, Ch. 5], [386, Ch. XXI] and [333, Section XIII.16] (see
also [106, and references therein] for the case of singular potentials).
I want to attract the reader’s attention to the not suﬃciently well
known amazing treatise [400], which contains an enormous amount of
information concerning periodic ODEs and systems of ODEs, including
Hamiltonian and canonical systems, parametric resonance, stability do-
mains, various applications, etc. Here, we will touch upon a few basic
things only.
1.1. Euler’s theorem. Consider a linear system of ODEs
(1.1)
dx
dt = Cx, t ∈R, x ∈Cn,
with a constant n × n matrix C. Then all its solutions look as follows:
x(t) = eCtx0,
where x0 is the initial value of x(t). One thus obtains the following
Euler’s theorem [129], which can be found in any ODE textbook:
Theorem 1.1. All solutions of (1.1) are linear combinations of the
exponential-polynomial solutions of the form
(1.2)
x(t) = eiλt
X
j∈Z,j≥0
pjtj,
where iλ is an eigenvalue of C and the sum is ﬁnite.
If C has no Jordan blocks, then only j = 0 is present in (1.2).
