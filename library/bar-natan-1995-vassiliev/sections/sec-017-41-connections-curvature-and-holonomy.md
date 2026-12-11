---
doc_id: bar-natan-1995-vassiliev
doc_title: "On the Vassiliev knot invariants"
section_id: sec-017-41-connections-curvature-and-holonomy
section_title: "Connections, curvature, and holonomy"
section_number: 4.1
pages: 21-22
source_pdf: bar-natan-1995-vassiliev.pdf
source_sha256: 16c9299481b99ed1
toc_source: inferred
doc_brief: "On the Vassiliev knot invariants — The theory of knot invariants of ﬁnite type (Vassiliev invariants) is described."
---
nection is a 1-form whose values are in the algebra of endomorphisms of the ﬁber. One would
like to know how much of the theory of connections can be generalized to the case of 1-forms
with values in an arbitrary associative algebra. As was shown by K-T. Chen [12], much of
the theory persists in the more general case. Let us brieﬂy review some aspects of Chen’s
theory.
Let X be a smooth manifold and let A be a topological algebra over the real numbers R
(or the complex numbers C), with a unit 1. An A-valued connection Ωon X is an A-valued
1-form Ωon X. Its curvature FΩis the A-valued 2-form FΩ= dΩ+ Ω∧Ω, where the
deﬁnitions of the exterior diﬀerentiation operator d and of the wedge product ∧are precisely
the same as the corresponding deﬁnitions in the case of matrix valued forms. The notion
of “parallel transport” also has a generalization in the new context: Let B : I →X be a
smooth map from some interval I = [a, b] to X. Deﬁne the holonomy hB,Ωof Ωalong B to
be the function hB,Ω: I →A which satisﬁes
hB,Ω(a) = 1;
∂
∂thB,Ω(t) = Ω

˙B(t)

hB,Ω(t),
(t ∈I)
if such a function exists and is unique. In many interesting cases, hB,Ωexists and is given
(see e.g. [12]) by the following “iterated integral” formula:
hB,Ω(t) = 1 +
∞
X
m=1
Z
a≤t1≤...≤tm≤t
(B∗Ω)(tm) · . . . · (B∗Ω)(t1).
(11)
(In this formula B∗Ωdenotes the pullback of Ωto I via B).
Furthermore, just like in
the standard theory of connections, if FΩ≡0 (‘Ωis ﬂat’), then hB,Ωis invariant under
homotopies of B that preserve its endpoints.
In the case of interest for us, A will be the completion of a graded algebra of ﬁnite type over
the complex numbers — the direct product of the ﬁnite dimensional (over C) homogeneous
components of a graded algebra. The connection Ωwill be homogeneous of degree 1. In
this case the mth term hm,B,Ωin (11) is homogeneous of degree m, and there is no problem
with the convergence of the sum there. Also, as each term lives in a diﬀerent degree, Chen’s
theory implies that each term is invariant under homotopies of B that preserve its endpoints.
21
These assertions are not very hard to verify directly from the deﬁnition of hm,B,Ωas a multiple
integral.
