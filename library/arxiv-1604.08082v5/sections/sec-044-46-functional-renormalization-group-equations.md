---
doc_id: arxiv-1604.08082v5
doc_title: "The QCD Running Coupling"
section_id: sec-044-46-functional-renormalization-group-equations
section_title: "Functional renormalization group equations"
section_number: 4.6
pages: 99-101
source_pdf: 1604.08082v5.pdf
source_sha256: d14351349b433fa3
toc_source: outline
doc_brief: "The QCD Running Coupling — 122 sections: Front matter; Preamble; Phenomenological overview: QCD and"
---
Functional renormalization group equations
The functional renormalization group (FRG) framework is similar to the SDE ap-
proach. The central objects are Green’s functions (although, only dressed ones, while
SDE must include both bare and dressed functions) and the method provides an inﬁnite
system of “ﬂow equations”, or “exact renormalization group equations”, which fully de-
scribe the underlying quantum ﬁeld theory in continuous Euclidean space-time. Thus,
the FRG equations and SDE must in principle share the same solutions. In practice, the
diﬀerent approximations needed to solve the FRG equations and the SDE can introduce
diﬀerences. Those can be used to assess the uncertainties on the solutions. Thereby, just
like SDE and Lattice beneﬁted from their connection and complementarity, the FRG
approach provides yet another complementary framework.
The starting point of the FRG method is to deﬁne an IR cut-oﬀk above which
the theory is well understood and perturbatively calculable.
Then the value of k is
lowered to access the nonperturbative domain. The cut-oﬀtakes the form of a regulator
added to the classical action. In eﬀect, it adds a large, momentum-dependent, mass
to the ﬁeld, suppressing the low modes of momenta below k [258]. A ﬂow equation
for the Green’s functions expresses how those depend on k [343]. This ﬂow equation is
obtained by ﬁrst partially deriving the generating functional of the quantum ﬁeld theory
which describes its dependence with respect to k. This yields the ﬂow equation for the
generating functional Γk[φ]
∂
∂kΓk[φ] = 1
2Tr
∂
∂kRk
Γ(2)
k [φ] + Rk
,
(4.50)
where Rk is the regulator which decouples the infrared modes with momentum below
99
the sliding scale k and Γ(2)
k , the second functional derivative, is the full inverse prop-
agator modiﬁed by the presence of the regulator Rk.
The trace stands for the sum
over momenta, ﬁelds and internal indices. The Wetterich equation (4.50) is an exact
ﬂow equation for Γk[φ] which has a one-loop structure, in contrast with the multi-loop
diagram structure characteristic of perturbation theory.
The system of ﬂow equations for the Green’s functions are obtained by successively
deriving the ﬂow equation of the generating functional with respect to the source or ﬁeld
terms in the action. Once the k →0 limit is reached, the cut-oﬀdisappears and all the
slow modes of the quantum ﬁeld theory are integrated out in the solution. One thus has
an analytic, nonperturbative method for investigating strongly interacting quantum ﬁeld
theories. The FRG method is particularly relevant to the study of running couplings
since they can be deﬁned from the Green’s functions as in other approaches.
The FRG equations thus provide the correct RG-scaling expected from the theory.
As veriﬁcation, the pure Yang–Mills expectation for the UV running of αs(Q2) has been
recovered within the FRG framework [344]. In practice, the inﬁnite system of equations
must be truncated. As it is the case of the SDE formalism, the truncation introduces
uncertainties which can be diﬃcult to fully assess. Furthermore, multiple choices of
regulator are possible, which introduces some arbitrariness. For a review of the FRG
method and a discussion of its predictions for the running QCD coupling in the IR, see
e.g., Ref. [345].
Initial FRG studies which were performed down to the scale ∼Λ found an IR di-
vergent solution of the gluon propagator, in agreement with the scenario of IR slavery;
see Refs. [219, 346]. However, since the k →0 limit was not reached, the nonper-
turbative eﬀects were not fully accounted for. More recent FRG investigations have
now invalidated the IR slavery conclusion. The ghost and gluon propagators have been
studied within the FRG formalism in the pure ﬁeld sector, using Landau gauge and
4D Euclidean space [257, 258], assuming the scaling solution as observed in the lattice
and SDE frameworks (Section 4.4.3). They yield a similar value of the IR exponent: in
[257], it is found that κ′ ≃0.52, which is compatible with the SDE value of 0.595, once
the dependence of κ′ with the choice of cut-oﬀimplementation is accounted for. The
range 0.539 ≤κ′ ≤0.595, with a strong preference for the maximum value κ′ = 0.595
was obtained in Ref. [258]. The resulting freezing value of the ghost–gluon coupling is
αgh
s (0) = 2.972. All of these results are consistent with a freezing of the coupling due to
IR ghost dominance and the Kugo–Ojima criterion. The ghost and gluon propagators
and the coupling αgh
s (Q2) have also been studied using the FGR approach in [256]. These
100
calculations have been also performed within the pure ﬁeld sector using Coulomb gauge
and a focus on the scaling solution. The resulting solution leads to a unique freezing
coupling, although its freezing value is not speciﬁed. The solution yields κ′ = 0.35, in
agreement with Ref. [218] using a variational approach to the Yang–Mills Schr´’odinger
equation, and with the ﬁrst solution obtained using the SDE in [243].
The behavior of the running coupling is speciﬁcally addressed using FRG in Ref. [344]
within the pure gauge ﬁeld sector for both SU(2)C and SU(3)C. The predicted coupling
freezes in the IR at the value of 7.7±2 for SU(3)C and 11.3 for SU(2)C. The calculations
were performed in the Landau gauge. The inclusion of quarks is expected to lower the
freezing values [344], in agreement with the discussion in Section 4.4.7.
