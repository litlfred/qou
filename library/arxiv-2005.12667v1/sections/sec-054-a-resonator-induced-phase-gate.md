---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-054-a-resonator-induced-phase-gate
section_title: "a Resonator-induced phase gate"
section_number: null
pages: 48-48
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
The RIP gate relies on
two strongly detuned qubits that are dispersively coupled
to a common resonator mode. The starting point is thus
Eq. (137) where we now neglect the J coupling by taking
|ωq1 −ωq2| ≫J. In the two-level approximation and
accounting for a drive on the resonator, this situation is
described by the Hamiltonian
ˆH′/ℏ= ˜ωq1
2 ˆσz1 + ˜ωq2
2 ˆσz2 + ˜ωrˆa†ˆa
+
2
X
i=1
χiˆa†ˆaˆσzi + ε(t)(ˆa†e−iωdt + ˆaeiωdt),
(141)
where ε(t) is the time-dependent amplitude of the res-
onator drive and ωd its frequency. Note that we also
neglect the resonator self-Kerr nonlinearity.
The gate is realized by adiabatically ramping on and oﬀ
the drive ε(t), such that the resonator starts and ends in
the vacuum state. Crucially, this means that the resonator
is unentangled from the qubits at the start and end of the
gate. Moreover, to avoid measurement-induced dephasing,
the drive frequency is chosen to be far from the cavity
mode, ˜δr = ˜ωr −ωd ≫κ. Despite this strong detuning,
the dispersive shift causes the resonator frequency to
depend on the state of the two qubits and, as a result, the
resonator ﬁeld evolves in a closed path in phase space that
is qubit-state dependent. This leads to a diﬀerent phase
accumulation for the diﬀerent qubit states, and therefore
to a controlled-phase gate of the form of Eq. (139).
This conditional phase accumulation can be made
more apparent by moving Eq. (141) to a frame rotat-
ing at the drive frequency and by applying the po-
laron transformation ˆU = exp[ˆα′(t)ˆa† −ˆα∗′(t)ˆa] with
α′(t) = α(t) −P
i χiˆσzi/˜δr on the resulting Hamiltonian.
This leads to the approximate eﬀective Hamiltonian (Puri
and Blais, 2016)
ˆH′′ ≃
X
i
ℏ
" ˜δqi
2 + χ|α(t)|2
#
ˆσzi + ℏδrˆa†ˆa
+
2
X
i=1
ℏχiˆa†ˆaˆσzi −ℏ2χ1χ2|α(t)|2
δr
ˆσz1ˆσz2,
(142)
with ˜δx = ˜ωx −ωd and where the ﬁeld amplitude α(t)
satisﬁes ˙α = −i˜δrα −iϵ(t). In this frame, it is clear how
the resonator mediates a ˆσz1ˆσz2 interaction between the
two qubits and therefore leads to a conditional phase
gate. This expression also makes it clear that the need to
avoid measurement-induced dephasing with ˜δr ≫κ limits
the eﬀective interaction strength and therefore leads to
relatively long gate times. This can, however, be mitigated
by taking advantage of pulse shaping techniques (Cross
and Gambetta, 2015) or by using squeezed radiation to
erase the which-qubit information in the output ﬁeld of
the resonator (Puri and Blais, 2016). Similarly to the
longitudinal readout protocol discussed in Sec. V.C.3,
longitudinal coupling also oﬀers a way to overcome many
of the limitations of the conventional RIP gate (Royer
et al., 2017).
Some of the advantages of this two-qubit gate are that it
can couple qubits that are far detuned from each other and
that it does not introduce signiﬁcant leakage errors (Paik
et al., 2016). This gate was demonstrated by Paik et al.
(2016) with multiple transmons coupled to a 3D resonator,
achieving error rates of a few percent and gate times of
several hundred nanoseconds.
