---
doc_id: dyatlov-zworski2019
doc_title: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley"
section_id: sec-043-chapter-5-scattering-on-hyperbolic-manifolds
section_title: "Chapter 5. Scattering on hyperbolic manifolds"
section_number: null
pages: 313-315
source_pdf: dyatlov-zworski2019.pdf
source_sha256: 694d0542c6e2ce66
toc_source: outline
doc_brief: "MATHEMATICAL THEORY OF SCATTERING RESONANCES Version 1.0 (August 19, 2022) Semyon Dyatlov, UC Berkeley and MIT Maciej Zworski, UC Berkeley — 107 sections: Front matter; PREFACE; Chapter 1. Introductio"
---
HYPERBOLIC
MANIFOLDS
5.1 Asymptotically hyperbolic manifolds
5.2 A motivating example
5.3 The modiﬁed Laplacian
5.4 Phase space dynamics
5.5 Propagation estimates
5.6 Meromorphic continuation
5.7 Applications to general relativity
5.8 Notes
5.9 Exercises
In this chapter, we show meromorphic continuation of the resolvent of
the Laplacian on complete asymptotically hyperbolic Riemannian manifolds.
A basic example is given by the hyperbolic space Hn, which can be viewed
as the open unit ball in Rn with the metric
(5.0.1)
g = 4
dw2
(1 −|w|2)2 ,
w ∈BRn(0, 1).
A larger family of examples is provided by convex co-compact hyperbolic
surfaces, which are complete two-dimensional Riemannian manifolds of con-
stant sectional curvature −1 whose inﬁnite ends are funnels, that is they
313
314
5. SCATTERING ON HYPERBOLIC MANIFOLDS
have the form
(5.0.2)
[0, ∞)v × S1
θ,
S1 = R/ℓZ, ℓ> 0;
g = dv2 + (cosh v)2dθ2.
Convex co-compact hyperbolic surfaces can be viewed as the quotients of H2
by certain discrete subgroups of its isometry group PSL(2; R), and have ap-
plications in algebra and number theory [Bo16], [BGS11]. From the point
of view of this book they give fundamental examples of hyperbolic trapped
sets and are a model object to study the eﬀects of hyperbolic trapping on
distribution of resonances.
We take a geometric approach to scattering on hyperbolic manifolds
and consider more general asymptotically hyperbolic ends, whose metrics
approach (5.0.2) in a certain sense as v →+∞, and satisfy an additional
evenness assumption. We follow a modiﬁed version of the microlocal ap-
proach of Vasy [Va12] – see [Zw16] for an introduction to the method in
the non-semiclassical setting. Here we emphasize that in addition to estab-
lishing the meromorphic continuation of the resolvent, the method works
well in the semiclassical limit. That makes the methods of Part 3 applica-
ble in scattering on asymptotically hyperbolic manifolds and, as indicated
in §5.7, black hole backgrounds.
On an asymptotically hyperbolic manifold of dimension n, the scattering
resolvent is the meromorphic continuation of
(5.0.3)

−∆g −λ2 −(n −1)2
4
−1
: L2(M) →L2(M),
Im λ > 0,
to the entire complex plane. Compared to Euclidean scattering, we have an
additional (n −1)2/4 term, which is related to the fact that the essential
spectrum of −∆g is [(n −1)2/4, ∞).
An explanation of this shift of the
spectral parameter is provided below in (5.2.9).
In the Euclidean case, the method of complex scaling described in §4.5
provides meromorphic continuation of the resolvent by relating it to a re-
solvent of a non-self-adjoint operator, Pθ, such that Pθ −λ2 is a Fredholm
operator for arg λ > −θ (see Theorem 4.37). In the case of asymptotically
hyperbolic manifolds the resolvent (5.0.3) is related to the inverse P(λ)−1
for a family of operators P(λ) – see (5.2.13) for a model case and Deﬁni-
tion 5.11 for the general case. The main point is that P(λ) is a family of
Fredholm operators on suitably deﬁned spaces – see Proposition 5.9 for the
Fredholm property in a model case and Theorem 5.30 for the general case.
Unlike the method of complex scaling in which resonances with arg λ > −θ
are identiﬁed with eigenvalues, λ2, of Pθ, the Fredholm property works in
strips: P(λ) has the Fredholm property in {Im λ > −C} on spaces which
depend on C.
