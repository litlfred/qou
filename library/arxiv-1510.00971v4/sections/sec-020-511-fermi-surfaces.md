---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-020-511-fermi-surfaces
section_title: "Fermi surfaces"
section_number: 5.11
pages: 38-40
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
central ones in the solid state theory, as one can see from any solid
state textbook, e.g. [12, 64, 226, 410]. There are plenty of books and
databases dedicated to Fermi surfaces of various crystals, e.g. [81, 82,
13The article [256] also contained the detailed spectral analysis of quantum graph
models of all possible types of carbon nanotubes.
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
39
141,192,409–411]. The reason is that many physical properties of, e.g.,
metals depend upon the geometry of its Fermi surface. We will try
to show that questions about the analytic geometry of Fermi surfaces
are intimately related to some basic spectral and other properties of
the relevant operator. Answering these questions is usually extremely
hard (see, e.g., the Gieseker, Kn¨orrer, and Trubowitz’ book [174], and
a shorter survey [173], devoted solely to the case of a discrete periodic
Schr¨odinger operator on Z2).
To deﬁne a Fermi surface, let us consider the (real or complex) dis-
persion relation BH as the graph of the multiple valued function
k ∈Cn 7→σ(H(k)).
Deﬁnition 5.30. The Fermi surface14 Fλ,H of H at a scalar value λ
is the λ-level set of the dispersion relation. I.e.,
Complex Fermi surface is:
Fλ,H,C := {k ∈Cn | (k, λ) ∈BH,C}
= {k ∈Cn | H(k)u = λu has a non-zero solution}.
Real Fermi surface for a real λ is:
Fλ,H := {k ∈Rn | (k, λ) ∈BH}
= {k ∈Rn | H(k)u = λu has a non-zero solution}.
An obvious statement is:
Lemma 5.31. The Fermi surface is Γ∗-periodic.
The following result follows from its analog for the Bloch variety BH:
Theorem 5.32. Fλ,H is the zero set of an entire function f(k) of the
same exponential order as for BH (see Theorem 5.14).
The following result, which holds in a very general setting of elliptic
periodic operators (compare with Theorem 5.20) is useful:
Theorem 5.33. At any energy level λ ∈R, the real Fermi surface
either has measure zero in Rn, or it coincides with the whole Rn (and
thus the complex Fermi surface at this level is Cn).
Remark 5.34.
(1) In physics, the name Fermi surface is used only for a speciﬁc
real level of the energy λ, the so called Fermi level λF [12,
64,226,410]. It is convenient for us, though, to consider Fermi
surfaces at arbitrary levels.
14Also called isoenergy surface.
40
PETER KUCHMENT
(2) The deﬁnition of the Fermi surface seems to be rather innocu-
ous. Just to impress on you its possible complexity, Fig. 15
presents the Fermi surface of Niobium (Nb).
Figure 15. The Fermi surface of Niobium (Nb). The
picture is borrowed from the URL [141], where one can
ﬁnd many more (often more complex) pictures of Fermi
surfaces.
Conjecture 5.35. The Fermi surface for H = −∆+V (x) is irreducible
(modulo Γ∗) for λ ∈R, possibly except for a discrete set of values of λ.
This conjecture has been proven by Gieseker, Kn¨orrer, and Trubowitz
for discrete Schr¨odinger operator on Z2 [173, 174] and in the case of
continuous Schr¨odinger operator with periodic electric potential in di-
mensions n = 2, 3 and separable potential V (x) = P Vj(xj), as well as
in 3D for potential U(x1, x2) + V (x3), where the axis xj are oriented
along the basis vectors of Γ [259].
As we will see in Section 6.6, the “esoteric” question of irreducibility
of the Fermi surface is closely related to the question of absence of
impurity eigenvalues embedded into the continuous spectrum.
