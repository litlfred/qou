---
doc_id: arxiv-2404.11550v3
doc_title: "Modular resurgent structures"
section_id: sec-000-introduction
section_title: "Introduction"
section_number: null
pages: 2-4
source_pdf: arxiv-2404.11550v3.pdf
source_sha256: e54620fc3f2b343a
toc_source: outline
---
Introduction
1
2
Basics of resurgence and quantum modularity
3
2.1
Resurgent asymptotic series
4
2.2
Quantum modular forms
6
3
Modular resurgence
8
3.1
New perspectives on resurgence via L-functions
8
3.2
Modular resurgent structures
14
4
Examples of modular resurgent series
17
4.1
From topological strings
17
4.2
From Maass cusp forms
21
4.3
From cusp forms
26
5
Conclusions
28
References
29
1
Introduction
Resurgence, summability, and quantum modularity are active areas of research involving several
communities, whose interactions have so far mostly been explored through examples arising from
quantum Chern–Simons (CS) theory, particularly those related to the quantum invariants of knots
and 3-manifolds. Motivated by the study of quantum invariants of 3-manifolds [1], quantum modular
forms were introduced by Zagier in [2]. Since then, new examples have been constructed [3–5], and
their role in quantum CS theory has been investigated both for 3-manifold invariants [6–10] and for
knot invariants [11–13]. In parallel, the perturbative nature of complex CS theory has led to the
study of resurgent structures and summability in quantum invariants of both 3-manifolds [14–16] and
knots [17–19]. While the interplay between the analytic and arithmetic properties of these invariants
was first described in [20], a general theory that integrates these three perspectives into a unified
framework is still missing. In this paper, we take a first step to address this gap.
We take advantage of the abundant amount of information gathered from the in-depth resurgent
analysis of the spectral trace of the toric Calabi–Yau (CY) threefold known as local P2 performed by
the second author in [21]. This satisfies a full-fledged strong-weak resurgent symmetry and special
modularity and summability properties that we present in the companion paper [22]. Generalizing
the cardinal features of this example, we describe a new class of resurgent asymptotic series whose
median resummation produces holomorphic quantum modular forms in the sense of Zagier [2, 23].
This newly proposed framework, which we refer to as modular resurgence, deeply relies on the key
role played by the Stokes constants and the q-series acting as their generating functions. Our results
naturally lead us to present the definition of a modular resurgent series (MRS), that is, a Gevrey-1
asymptotic series whose Borel plane displays an infinite tower of equally spaced singularities, the
– 1 –
secondary resurgent series are trivial, and the Stokes constants are coefficients of an L-function. The
resurgent structure of such series is called a modular resurgent structure.
Definition (Def. 3.2). A Gevrey-1 asymptotic series ˜g ∈CJyK has a modular resurgent structure if
the following conditions hold.
1. The Borel transform B[˜g] ∈C{ζ} has a tower of singularities at the locations ζm = Am,
m ∈Z̸=0, for some constant A ∈C, in the complex ζ-plane.
2. For every m ∈Z̸=0, the resurgent series at the singularity ζm is the constant function Sm ∈C,
i.e., the Stokes constant.
3. The Stokes constants Sm, m ∈Z̸=0, are the coefficients of two L-functions
L+(s) =
X
m>0
Sm
ms ,
L−(s) = −
X
m>0
S−m
ms .
(1.1)
A Gevrey-1 asymptotic series with a modular resurgent structure is a modular resurgent series.
It follows from the definition that, after the change of variable y 7→−A
2πiy, the discontinuity of
˜g(y) across its Stokes line equals the generating q-series f(y) of the Stokes constants with q = e2πiy.
The latter can be equivalently expressed as inverse Mellin transform of the L-functions L±(s).
Under mild assumptions, we show that a global network of exact relations connects the complete
resurgent structures of canonical pairs of MRSs ˜g,˜f ∈C[[y]], in the same way that the weak and
strong coupling perturbative expansions of the spectral trace of local P2 are related by an exact
resurgent symmetry [21, 22]. This construction, which we refer to as modular resurgence paradigm,
rests on the analytic properties of the L-functions L±(s), L′
±(s), s ∈C, whose coefficients are the
Stokes constants {Sm}, {Rm}, m ∈Z̸=0, of the MRSs ˜g,˜f, respectively. In particular, each MRS
can be identified with the asymptotic expansion for y →0 of the discontinuity of the other after
a change of variable, while the corresponding L-functions analytically continue each other as they
share a combined functional equation. We illustrate the paradigm schematically via the commutative
diagram below, where f(y) and g(y) are the q-series with q = e2πiy that generate the Stokes constants
of the asymptotic series ˜g(y) and ˜f(y), respectively. We refer the reader to Section 3 for a detailed
explanation of the arguments behind it.
L′
±(s)
disc[˜f](−A′
2πiy) = g(y)
˜g(y)
{Sm}
{Rm}
˜f(y)
f(y) = disc[˜g](−A
2πiy)
L±(s)
inverse Mellin
functional equation
y→0
resurgence
L-function
L-function
resurgence
y→0
inverse Mellin
(1.2)
Guided by a diverse set of examples that provide supporting evidence, we propose that certain
q-series whose asymptotic expansion has a modular resurgent structure are holomorphic quantum
modular forms and can be reconstructed via median resummation.
– 2 –
Conjecture (Conj. 1). Let g: H →C be a q-series where q = e2πiy. If its Mellin transform is
an L-function and its asymptotic expansion ˜g(y) as y →0 with ℑ(y) > 0 has a modular resurgent
structure, then the median resummation of ˜g(y) reconstructs the original function g(y), that is,
Smed
θ
[˜g](y) = g(y) ,
y ∈H ∩{ℜ(e−iθy) > 0} ,
(1.3)
where θ is the argument of the singularities in the Borel plane.
Conjecture (Conj. 2). Let g: H →C be a q-series where q = e2πiy. If its asymptotic expansion ˜g(y)
as y →0 with ℑ(y) > 0 has a modular resurgent structure, then the function g(y) is a holomorphic
quantum modular form for a subgroup Γ ⊆SL2(Z).
Beyond the original example of the spectral trace of local P2 of [21, 22], which provided a
blueprint for this work and is revisited in Section 4.1, our conjectural statements are proven in
Theorems 4.2 and 4.3 for a large class of examples originating from the theory of Maass cusp forms.
In particular, due to Maass [24], it is well-known that a Maass cusp form can be equivalently
described in terms of a suitable pair of L-functions.
Appealing to results of [25], we show that
these pairs of L-functions naturally give rise to MRSs when the spectral parameter of the Maass
cusp form is 1/2. Finally, we prove in Theorem 4.4 that MRSs occur in the asymptotic expansion
of holomorphic functions that are built from general cusp forms at the cost of breaking modular
invariance. These holomorphic functions are not in the form of q-series and yet are shown to verify
the same summability and quantum modular properties. We expect further examples of MRSs and
evidence of our conjectures to come from the study of quantum invariants of knots and 3-manifolds,
combinatorics, and topological strings on (toric) CY threefolds.
This paper is organized as follows. In Section 2, we review the basic ingredients in the resurgent
analysis of formal power series and the definition of (holomorphic) quantum modular forms.
In
Section 3, we delve into the analytic number-theoretic characterization of those resurgent structures
that give rise to quantum modular forms according to the newly introduced paradigm of modular
resurgence. We then present the definition of a modular resurgent series, which we conjecture to have
the quantum modularity and summability properties described above. In Section 4, we review the
example of the spectral trace of local P2, briefly summarizing the strong-weak resurgent symmetry
of [22], prove our conjectures for a set of examples originating from the theory of Maass cusp forms,
and analyse the case of more general modular forms. Finally, in Section 5, we conclude and mention
further perspectives and questions to be addressed in future works.
