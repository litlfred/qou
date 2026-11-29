---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-052-2-flux-tuned-11-02-phase-gate
section_title: "Flux-tuned 11-02 phase gate"
section_number: 2
pages: 47-47
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
The 11-02 phase gate is a controlled-phase gate that
is well suited to weakly anharmonic qubits such as trans-
mons (DiCarlo et al., 2009; Strauch et al., 2003). It is
obtained from the exchange interaction of Eq. (133) and
can thus be realized through direct (static or tunable)
qubit-qubit coupling or indirect coupling via a resonator
bus.
In contrast to the
√
iSWAP gate, the 11-02 phase gate
is not based on tuning the qubit transition frequencies
between the computational states into resonance with
each other, but rather exploits the third energy level of
the transmon. The 11-02 gate relies on tuning the qubits
to a point where the states |11⟩and |02⟩are degenerate in
the absence of J coupling. As illustrated in Fig. 30(a), the
qubit-qubit coupling lifts this degeneracy by an energy ζ
whose value can be found perturbatively (DiCarlo et al.,
2009). Because of this repulsion caused by coupling to
the state |02⟩, the energy E11 of the state |11⟩is smaller
than E01 +E10 by ζ. Adiabatically ﬂux tuning the qubits
in and out of the 11 −02 anticrossing therefore leads to a
conditional phase accumulation which is equivalent to a
controlled-phase gate.
To see this more clearly, it is useful to write the unitary
corresponding to this adiabatic time evolution as
ˆCZ(φ01, φ10, φ11) =




1
0
0
0
0 eiφ01
0
0
0
0
eiφ10
0
0
0
0
eiφ11



,
(139)
where φab =
R
dt Eab(t)/ℏis the dynamical phase ac-
cumulated over total ﬂux excursion. Up to single-qubit
rotations, this is equivalent to a standard controlled-phase
gate since
ˆCZ(φ) = diag(1, 1, 1, eiφ)
= ˆR1
Z(−φ10) ˆR2
Z(−φ01) ˆCZ(φ01, φ10, φ11),
(140)
with φ = φ11 −φ01 −φ10 =
R
dt ζ(t) and where ˆRi
Z(θ) =
diag(1, eiθ) is a single qubit phase gate acting on qubit
i. For φ̸ = 0 this is an entangling two-qubit gate and, in
particular, for φ = π it is a controlled-Z gate (CPHASE).
Rather than adiabatically tuning the ﬂux in and out of
the 11−02 resonance, an alternative is to non-adiabatically
pulse to this anti-crossing (DiCarlo et al., 2010; Strauch
et al., 2003; Yamamoto et al., 2010).
In this sudden
approximation, leaving the system there for a time t, the
state |11⟩evolves into cos(ζt/2ℏ)|11⟩+sin(ζt/2ℏ)|02⟩. For
t = h/ζ, |11⟩is mapped back into itself but acquires a
minus sign in the process. On the other hand, since they
are far from any resonance, the other logical states evolve
trivially. This therefore again results in a CPHASE gate.
In this way, fast controlled-Z gates are possible. For direct
qubit-qubit coupling in particular, some of the fastest and
highest ﬁdelity two-qubit gates have been achieved this
way with error rates below the percent level and gate
times of a few tens of ns (Barends et al., 2014; Chen et al.,
2014).
Despite its advantages, a challenge associated with this
gate is the distortions in the ﬂux pulses due to the ﬁnite
bandwidth of the control electronics and line. In addition
to modifying the waveform experienced by the qubit, this
can lead to long time scale distortions where the ﬂux
at the qubit at a given time depends on the previous
ﬂux excursions. This situation can be partially solved by
pre-distorting the pulses taking into account the known
distortion, but also by adapting the applied ﬂux pulses
to take advantage of the symmetry around the transmon
sweet-spot to cancel out unwanted contributions (Rol
et al., 2019).
