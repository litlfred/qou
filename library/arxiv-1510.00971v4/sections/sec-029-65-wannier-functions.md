---
doc_id: arxiv-1510.00971v4
doc_title: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS"
section_id: sec-029-65-wannier-functions
section_title: "Wannier functions"
section_number: 6.5
pages: 55-57
source_pdf: 1510.00971v4.pdf
source_sha256: 456f1fff4cb8bf15
toc_source: outline
doc_brief: "AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS — The article surveys the main topics, techniques, and results of the theory of periodic operators arising in mathemati- cal physics and other areas."
---
periodic case of plane waves eiξ·x, which are localized in Fourier domain.
Standard Fourier transform converts the plane waves into delta func-
tions, which are localized in the physical space. One wonders whether
there is an analog of the delta function basis for the periodic situation,
and if yes, whether such functions are useful. The answer is a “yes” for
both questions, although new non-trivial issues arise here.
The functions in question are called Wannier functions, which are
used frequently in numerical computations in solid state physics and
photonic crystal theory [62,63,280], since they lead to nice discretiza-
tions, close to the tight-binding models. One expects (in analogy with
56
PETER KUCHMENT
the plane waves and delta functions) that they could arise as inverse
Floquet transforms w.r.t. the crystal momentum, of Bloch functions.
Let us try to be more precise.
Deﬁnition 6.22. Suppose that we have a Bloch function φk(x) (see
(6.2)) that depends “suﬃciently nicely” on the quasi-momentum k.
The corresponding Wannier function is deﬁned as follows:
(6.13)
w(x) :=
Z
T∗φk(x)dk.
Standard Fourier series argument shows that smoothness of φk
with respect to k translates into decay of w(x). For instance,
inﬁnite diﬀerentiability implies that the L2-norm of w(x) on a cube
decays faster than algebraically with the shift of the cube to inﬁnity.
Analogously, analyticity of φk would produce exponential decay of the
Wannier function.
Suppose now that one has a multiple band S consisting of m bands
of the spectrum, which is separated from the rest of the spectrum by
gaps. As it was discussed in Section 5.12, one obtains an m-dimensional
analytic Bloch bundle over T∗. If this bundle is analytically trivial, it
has an analytic basis of Bloch functions: φk,1, ...., φk,m. It is a simple
exercise to see (e.g., [250]) that the corresponding exponentially de-
caying Wannier functions wj =
R
T∗φk,jdk and all their Γ-shifts form a
basis (which can also be made orthonormal under appropriate choice
of Bloch functions) in the spectral subspace of the operator H that
corresponds to the isolated part of the spectrum S.
This construction does not work, if the Bloch bundle is not analyt-
ically trivial. An incarnation of Oka’s principle, due to Grauert [180],
shows that the only obstacle is topological: if the Bloch bundle is
topologically trivial, then it is automatically analytically trivial (see
also [405] for the related discussions). For a while this issue had not
been understood and there was a belief that nice Wannier bases always
exist, till Thouless showed [384] that in presence of magnetic terms in
a periodic Schr¨odinger operator, the Bloch bundle can be non-trivial
(such non-triviality also arises in topological insulators [29]). Many
eﬀorts have been concentrated on establishing suﬃcient conditions of
the triviality, as well as on eﬃcient ﬁnding the Wannier bases (see,
e.g., [250,280,281,303,314,315, and references therein]).
In the presence of the topological obstacle, however, no basis of (even
slowly decaying) Wannier functions exists [250]. However, it was shown
that instead of the (non-existing) analytic basis of the bundle, one can
always ﬁnd a “nice” Parseval frame (i.e., a “nice” overdetermined sys-
tem) of exponentially decaying Wannier functions [250]. Rather crude
AN OVERVIEW OF PERIODIC ELLIPTIC OPERATORS
57
estimates on the number of extra functions needed is also provided
in [250].
However, in physical dimensions, instead of m families of
Wannier functions, one only needs (m + 1) of these [13].
