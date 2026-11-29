---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-055-b-cross-resonance-gate
section_title: "b Cross-resonance gate"
section_number: null
pages: 48-49
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
The cross-resonance gate is based
on qubits that are detuned from each other and cou-
pled by an exchange term J of the form of Eq. (133) or
Eq. (137) (Chow et al., 2011; Rigetti and Devoret, 2010).
While the RIP gate relies on oﬀ-resonant driving of a
common oscillator mode, this gate is based on directly
driving one of the qubits at the frequency of the other.
Moreover, since the resonator is not directly used and, in
fact, ideally remains in its vacuum throughout the gate,
the J coupling can be mediated by a resonator or by
direct capactitive coupling.
In the two-level approximation and in the absence of
the drive, this interaction takes the form
ˆH = ℏωq1
2
ˆσz1+ ℏωq2
2
ˆσz2+ℏJ(ˆσ+1ˆσ−2+ ˆσ−1ˆσ+2). (143)
To see how this gate operates, it is useful to diagonalize ˆH
using the two-level system version of the transformation
Eq. (47).
The result takes the same general form as
Eq. (48) and Eq. (49), after projecting to two levels.
In this frame, the presence of the J coupling leads to a
renormalization of the qubit frequencies which for strongly
detuned qubits, |∆12| = |ωq1 −ωq2| ≫|J|, take the values
˜ωq1 ≈ωq1 + J2/∆12 and ˜ωq2 ≈ωq2 −J2/∆12 to second
order in J/∆12. In the same frame, a drive on the ﬁrst
qubit, ℏΩR(t) cos(ωdt)ˆσx1, takes the form (Chow et al.,
2011)
ℏΩR(t) cos(ωdt) (cos θˆσx1 + sin θˆσz1ˆσx2)
≈ℏΩR(t) cos(ωdt)

ˆσx1 +
J
∆12
ˆσz1ˆσx2

,
(144)
with θ = arctan(2J/∆12)/2 and where the second line
is valid to ﬁrst order in J/∆12. As a result, driving the
ﬁrst qubit at the frequency of the second qubit, ωd = ˜ωq2,
activates the term ˆσz1ˆσx2 which can be used to realize a
CNOT gate.
More accurate expressions for the amplitude of the CR
term ˆσz1ˆσx2 can be obtained by taking into account more
levels of the transmons. In this case, the starting point is
the Hamiltonian Eq. (133) with, as above, a drive term
on the ﬁrst qubit
ˆH = ˆHq1 + ˆHq2 + ℏJ(ˆb†
1ˆb2 + ˆb1ˆb†
2)
+ ℏε(t)(ˆb†
1e−iωdt + ˆb1eiωdt),
(145)
where ωd ∼ωq2.
Similarly to the previous two-level
system example, it is useful to eliminate the J-coupling.
We do this by moving to a rotating frame at the drive
frequency for both qubits, followed by a Schireﬀer-Wolﬀ
transformation to diagonalize the ﬁrst line of Eq. (145)
to second order in J, see Appendix B.1. The drive term
is modiﬁed under the same transformation by using the
explicit expression for the Schrieﬀer-Wolﬀgenerator ˆS =
ˆS(1) + . . . given in Eq. (B6), and the Baker-Campbell-
Hausdorﬀformula Eq. (B2) to ﬁrst order: e ˆSˆb1e−ˆS ≃
ˆb1 + [ ˆS(1),ˆb1]. The full calculation is fairly involved and
here we only quote the ﬁnal result after truncating to the
two lowest levels of the transmon qubits (Magesan and
Gambetta, 2018; Tripathi et al., 2019)
ˆH′ ≃ℏ˜δq1
2
ˆσz1 + ℏ˜δq2
2
ˆσz2 + ℏχ12
2
ˆσz1ˆσz2
+ℏε(t)

ˆσx1 −J′ˆσx2 −EC1
ℏ
J′
∆12
ˆσz1ˆσx2

.
(146)
In this expression, the detunings include frequency shifts
due to the J coupling with ˜δq1 = ωq1 +J2/∆12 +χ12 −ωd
and ˜δq2 = ωq2 −J2/∆12 + χ12 −ωd. The parameters χ12
and J′ are given by
χ12 =
J2
∆12 +
EC2
ℏ
−
J2
∆12 −
EC1
ℏ
,
(147a)
J′ =
J
∆12 −
EC1
ℏ
.
(147b)
Equations (144) and (146) agree in the limit of large
anharmonicity EC1,2 and we again ﬁnd that a drive on
the ﬁrst qubit at the frequency of the second qubit acti-
vates the CR term ˆσz1ˆσx2. However, there are important
diﬀerences at ﬁnite EC1/2, something which highlights the
importance of taking into account the multilevel nature
of the transmon. Indeed, the amplitude of the CR term
is smaller here than in Eq. (144) with a two-level system.
Moreover, in contrast to the latter case, when taking into
account multiple levels of the transmon qubits we ﬁnd
a spurious interaction ˆσz1ˆσz2 of amplitude χ12 between
the two qubits, as well as a drive on the second qubit
of amplitude J′ε(t). This unwanted drive can be echoed
away with additional single-qubit gates (C´orcoles et al.,
2013; Sheldon et al., 2016). The ˆσz1ˆσz2 interaction is
detrimental to the gate ﬁdelity as it eﬀectively makes the
frequency of the second qubit dependent on the logical
state of the ﬁrst qubit. Because of this, the eﬀective
dressed frequency of the second qubit cannot be known
in general, such that it is not possible to choose the drive
frequency ωd to be on resonance with the second qubit,
irrespective of the state of the ﬁrst. As a consequence, the
CR term ˆσz1ˆσx2 in Eq. (146) will rotate at an unknown
qubit-state dependent frequency, leading to a gate error.
The ˆσz1ˆσz2 term should therefore be made small, which
ultimately limits the gate speed. Interestingly, for a pair
of qubits with equal and opposite anharmonicity, χ12 = 0
and this unwanted eﬀect is absent. This cannot be re-
alized with two conventional transmons, but is possible
with other types of qubits (Ku et al., 2020; Winik, 2020).
Since J′ is small, another caveat of the CR gate is that
large microwave amplitudes ε are required for fast gates.
For the typical low-anharmonicity of transmon qubits, this
can lead to leakages and to eﬀects that are not captured
by the second-order perturbative results of Eqs. (144)
and (146). More detailed modeling based on the Hamilto-
nian of Eq. (145) suggests that classical crosstalk induced
on the second qubit from driving the ﬁrst qubit can be
important and is a source of discrepancy between the
simple two-level system model and experiments (Magesan
and Gambetta, 2018; Tripathi et al., 2019; Ware et al.,
2019). Because of these spurious eﬀects, CR gate times
have typically been relatively long, of the order of 300
to 400 ns with gate ﬁdelities ∼94–96% (C´orcoles et al.,
2013). However, with careful calibration and modeling
beyond Eq. (146), it has been possible to push gate times
down to the 100–200 ns range with error per gates at the
percent level (Sheldon et al., 2016).
Similarlrly to the RIP gate, advantages of the CR gate
include the fact that realizing this gate can be realized
using the same drive lines that are used for single-qubit
gates. Moreover, it works with ﬁxed frequency qubits
which often have longer phase coherence times than their
ﬂux-tunable counterparts. However, both the RIP and the
CR gate are slower than what can now be achieved with
additional ﬂux control of the qubit frequency or of the
coupler. We also note that, due to the factor EC1/ℏ∆12 in
the amplitude of the ˆσz1ˆσx2 term, the detuning of the two
qubits cannot be too large compared to the anharmonicity,
putting further constraints on the choice of the qubit
frequencies. This may lead to frequency crowding issues
when working with large numbers of qubits.
