---
doc_id: arxiv-cond-mat-0703002v2
doc_title: "Charge insensitive qubit design derived from the Cooper pair box"
section_id: page-009
section_title: "Page 9"
section_number: null
pages: 9-9
source_pdf: 0703002v2.pdf
source_sha256: d46c9a6a9e5a1c09
toc_source: undetermined
doc_brief: "Charge insensitive qubit design derived from the Cooper pair box — 21 sections: Page 1; Page 2; Page 3"
---
FIG. 7: (Color online) (a) Oﬀ-diagonal matrix elements of
the Cooper-pair number operator as a function of the en-
ergy ratio EJ/EC (ng = 1/2).
Solid curves represent the
exact result, dashed curves depict the asymptotic behavior,
Eq. (3.4). The results illustrate that coupling between neigh-
boring transmon states is the only relevant coupling in the
limit of large EJ/EC.(b) Level scheme for the coupled trans-
mon system. Transmon states are denoted by | i ⟩, i = 1, 2, 3
for the ground, ﬁrst and second excited state. Photon num-
bers nph in the cavity are plotted vertically. The two arrows
on the | i = 1, n = 2 ⟩level illustrate the perturbative level re-
pulsions leading to the dispersive shift.
This result is quite remarkable. While the sensitivity
of the transmon spectrum to the dc component of ng de-
creases exponentially, the ac response to the oscillating
cavity ﬁeld increases in a power-law fashion. In other
words, the charge dispersion and the magnitude of ac
coupling are completely disparate. We can illustrate the
fundamental diﬀerence between dc and ac response by
the following intuitive picture, see Fig. 8 [38]. For large
EJ/EC, the transmon can be interpreted as a harmonic
oscillator in the charge basis, with its quadratic poten-
tial centered at n = ng. Charge noise typically occurs at
low frequencies so that it can be treated as an adiabatic
displacement of the oscillator potential (dc response).
In the general case, this leads to adiabatic changes of
the qubit frequency and hence dephasing. However, for
a harmonic oscillator the frequency remains unchanged,
despite the signiﬁcant change of the oscillator state un-
der displacement. Thus, the charge dispersion vanishes,
and dephasing is exactly eliminated.
Remarkably, the
transmon approaches this ideal point while retaining suf-
ﬁcient anharmonicity. On the other hand, the question
of ac response corresponds to driving the oscillator at
its resonance frequency. Classically, the drive transfers
energy into the oscillator; quantum-mechanically, it in-
duces transitions between diﬀerent oscillator states lead-
ing to the coupling. This illustrates that strong coupling
and zero (or exponentially small) charge dispersion are
in fact not contradictory. This is the central point of the
transmon: it is highly polarizable and responds strongly
FIG. 8: (Color online) Mechanical analogy illustrating the
fundamental diﬀerence between dc and ac response. (a) For
a slow (adiabatic) change in the suspension point of the os-
cillator, the oscillator mass is displaced but the oscillator fre-
quency does not change. (b) For an ac drive at resonance,
energy is forced into or extracted from the system. Quantum
mechanically, this leads to the coupling between the transmon
and the cavity ﬁeld.
to electric ﬁelds at all frequencies.
Just as for a har-
monic oscillator however, the adiabatic response to low
frequency ﬁelds does not lead to changes in the transition
frequencies. Unlike the harmonic oscillator though, the
transmon remains moderately anharmonic.
B.
Control and readout: The dispersive limit
It has been demonstrated that coherent control and
readout of CPB qubits can be achieved by operating the
system in the dispersive limit [19, 34]. Qubit operations
are implemented by means of microwave pulses, readout
corresponds to a measurement of the phase or amplitude
of the transmitted radiation of a microwave drive ﬁeld. In
the following, we demonstrate that these concepts may
be directly transferred to the transmon: Readout and
control of the transmon work exactly the same way as
for the CPB.
In the dispersive limit, the detunings ∆i = ωi,i+1 −ωr
between transmon and cavity are large, i.e. in particu-
lar g01/ |∆0| ≪1, g01/ |∆0 + α| ≪1. In this case, we
can eliminate the cavity-qubit interaction to lowest or-
der by a canonical transformation, see Appendix D for
details. It is important to note that due to the reduced
anharmonicity, virtual transitions through excited trans-
mon states have to be taken into account. Only after this
can we restrict the transmon Hilbert space to the ground
state and ﬁrst excited state. This procedure leads to the
following eﬀective Hamiltonian
ˆHeﬀ=ℏω′
01
2
ˆσz + (ℏω′
r + ℏχˆσz) ˆa†ˆa.
(3.8)
Here, the primes signal parameter renormalizations:
