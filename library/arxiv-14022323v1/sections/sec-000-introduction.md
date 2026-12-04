---
doc_id: arxiv-14022323v1
doc_title: "Deformed phase space for 3d loop gravity and hyperbolic discrete geometries"
section_id: sec-000-introduction
section_title: "Introduction"
section_number: null
pages: 2-3
source_pdf: arxiv-1402.2323v1.pdf
source_sha256: f1882e3b56971717
toc_source: inferred
doc_brief: "Deformed phase space for 3d loop gravity and hyperbolic discrete geometries — 22 sections: Front matter; Introduction; LQG phase space and its deformatio"
---
3D gravity is an interesting laboratory to explore the quantization of gravity. It retains all the main features of 4d
gravity but is much simpler since it is a topological ﬁeld theory and admits a ﬁnite number of (topological) degrees of
freedom [1], which can be solved and quantized exactly. In the main diﬀerent quantization frameworks, Chern-Simons,
spinfoam and loop quantum gravity (LQG), the cosmological constant Λ is taken as a coupling constant on the same
grounds as Newton’s constant for gravity GN.
When Λ = 0, all of these frameworks can be used to describe the quantum gravity regime. It is possible to
construct bridges between each of them so that they are indeed consistent [2–5]. An interesting feature is that in all
three frameworks, a quantum group -the Drinfeld double- appears as the natural symmetry structure [2, 4].
When Λ ⁄= 0, things get more intricate. The Chern-Simons and spinfoam approaches show that the use of a
quantum group is necessary to encode Λ ⁄= 0 [6, 7]. Furthermore both approaches can be related explicitly [8]. Note
that in the cases of a Lorentzian signature or a negative cosmological constant Λ < 0, these two approaches do not
yet provide a deﬁnite answer since the representations of the associated non-compact quantum groups are not yet
entirely understood. The LQG case is rather diﬀerent and trickier. Indeed Λ appears as a coupling constant in the
quantum Hamiltonian constraint, and one does not know how to solve it on the kinematical Hilbert space if Λ ⁄= 0.
Moreover, these kinematical states of geometry are standard spin network states, which are not deﬁned in terms of
a quantum group. This discrepancy is surprising since one would expect the dynamics of 3D loop quantum gravity
for Λ⁄= 0 to be given by the Turaev-Viro spinfoam model (similarly to 3D loop quantum gravity for Λ = 0 deﬁned
by the Ponzano-Regge spinfoam model) and thus described in terms of quantum group spin networks. Nevertheless,
observables for 3D LQG were recently deﬁned in terms of a quantum gauge group (Uq(su(2)) withq real) and studied
in details [10, 11]. This analysis showed that the theory for Λ < 0 can indeed be interpreted as describing quantum
hyperbolic geometries, as one could expect.
The key question is then: how does such quantum group structure appear in the LQG framework ? On the one hand,
we have the classical action for gravity with Λ ⁄= 0, with its canonical analysis, constraint algebra and geometrical
interpretation as constant curvature geometries. On the other hand, we have a candidate quantum theory deﬁned
in terms of a quantum gauge group and associated spin network observables and admitting a good geometrical
interpretation. The goal is now to connect the two frameworks. See [9] for an early attempt to tackle this issue.
In the present article, we do not fully answer this question yet, but we provide an essential step towards the ﬁnal
answer of this question, by introducing a classical phase space for 3D loop quantum gravity with Λ < 0 which can be
interpreted as a classical representation of a quantum gauge group symmetry and whose quantization is expected to
lead to the observables of quantum hyperbolic geometries as introduced in [10, 11].
More precisely, we know very well how to discretize the Hamiltonian formulation of the BF action, with Λ = 0,
using standard lattice gauge theory tools [5, 12, 13]. Such discrete theory can then be quantized to give rise to LQG
and the Ponzano-Regge spinfoam model. Hence, we would like to construct the analogue of such discrete theory and
deal with discrete hyperbolic/spherical geometries, which upon quantization would lead to spin network deﬁned in
terms of quantum groups and hopefully the dynamics given by the Turaev-Viro model.
We provide here such a model. The key technical innovation is the use of the Heisenberg double which describes the
general framework for phase spaces based on groups [14, 15]. In particular, using this formalism, one can show that
T∗SU(2) can be described by the Euclidian group ISO(3), equipped with a symplectic structure. This allows to deform
T∗SU(2) to the case where momentum space (i.e. the ﬂux space) is curved. In this case 1, the relevant phase space
becomes SL(2, C). We can then deform the usual lattice gauge construction using the deformed Heisenberg double.
We have constructed a set of two ﬁrst class constraints, the Gauss constraint which encode the SU(2) invariance at the
vertices of the lattice as well as the ﬂatness constraint which encodes the invariance under some deformed translations
(since we are dealing with homogeneously curved geometries). In the SL(2 , C) case, the symmetries are non-trivial in
the sense that they are equipped with non-trivial Poisson brackets. The symmetry groups are actually Poisson-Lie
groups, which are the classical version of the notion of quantum group [17]. We have showed that the model we
have constructed is topological and explored the geometrical meaning of the constraints. Just as in the ﬂat case, the
Gauss constraint is geometrically equivalent to the (hyperbolic) cosine law and the ﬂatness constraint is equivalent
to evaluating the extrinsic curvature in terms of the dihedral angles. By construction, we have the classical Drinﬂed
double as symmetry structure, both in the ﬂat case (ISO(3)) and the curved case (SL(2 , C)).
The discrete lattice gauge theory we have constructed resembles therefore very much to what we would obtain by
discretizing a 3DBF theory with a cosmological constant. However the precise link between such a continuum theory
and our discrete theory still has to be identiﬁed. The quantization of our model will be discussed in the outlook.
The scheme of the article goes as follows. In Section I, we recall the Heisenberg double formalism and in particular
how the standard T∗SU(2) phase space can be described by the group ISO(3). We recall then how SL(2 , C) can also
be seen as a phase space and how T∗SU(2) is recovered from it in a suitable limit. In Section II, we recall the notion
of Poisson symmetries, which are given here by Poisson Lie groups, the classical version of a quantum group. In
particular we explain how the classical Drinfeld double appears as the symmetry structure of the Heisenberg double.
In the SL(2, C) case, a deformed notion of translation is obtained. We also provide the inﬁnitesimal realization of
the diﬀerent symmetries (rotations and (deformed) translations), in terms of Poisson brackets. In Section III, we
deﬁne the lattice gauge theory model by putting on each edge of the lattice the relevant Heisenberg double. A useful
graphical representation for this is to use ribbons instead of lines. We provide the deﬁnition of a set of ﬁrst class
constraints and show how they relate to the inﬁnitesimal symmetries discussed in Section II. In Section IV, we describe
the geometric meaning of the constraints. In Section V, we show that the discrete models we have deﬁned, either in
terms of ISO(3) or SL(2 , C) are topological. We also provide, in appendix, the details of the phase space structure
for SL(2, C) as well as the proofs for the realization of the inﬁnitesimal symmetries in terms of the Poisson brackets.
