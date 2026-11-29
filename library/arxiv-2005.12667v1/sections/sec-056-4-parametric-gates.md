---
doc_id: arxiv-2005.12667v1
doc_title: "Circuit Quantum Electrodynamics"
section_id: sec-056-4-parametric-gates
section_title: "Parametric gates"
section_number: 4
pages: 49-51
source_pdf: 2005.12667v1.pdf
source_sha256: abb05ed2a9b721fd
toc_source: outline
doc_brief: "Circuit Quantum Electrodynamics — 80 sections: Circuit Quantum Electrodynamics; Contents; I Introduction"
---
As we have already discussed, a challenge in realizing
two-qubit gates is activating a coherent interaction be-
tween two qubits with a large on/oﬀratio. The gates
discussed so far have aimed to achieve this in diﬀerent
ways. The
√
iSWAP and the 11-02 gates are based on ﬂux-
tuning qubits into a resonance condition or on a tunable
coupling element. The RIP gate is based on activating
an eﬀective qubit-qubit coupling by driving a resonator
and the CR gate by driving one of the qubits. Another
approach is to activate an oﬀ-resonant interaction by
modulating a qubit frequency, a resonator frequency, or
the coupling parameter itself at an appropriate frequency.
This parametric modulation provides the energy necessary
to bridge the energy gap between the far detuned qubit
states. Several such schemes, known as parametric gates,
have been theoretically developed and experimentally re-
alized, see for example Beaudoin et al. (2012); Bertet et al.
(2006); Caldwell et al. (2018); Didier et al. (2018); Kapit
(2015); Liu et al. (2007); McKay et al. (2016); Naik et al.
(2017); Niskanen et al. (2007, 2006); Reagor et al. (2018);
Sirois et al. (2015); and Strand et al. (2013).
The key idea behind parametric gates is that modula-
tion of a system parameter can induce transitions between
energy levels that would otherwise be too far oﬀ-resonance
to give any appreciable coupling. We illustrate the idea
ﬁrst with two directly coupled qubits described by the
Hamiltonian
ˆH = ℏωq1
2
ˆσz1 + ℏωq2
2
ˆσz2 + J(t)ˆσx1ˆσx2,
(148)
where we assume that the coupling is periodically modu-
lated at the frequency ωm, J(t) = J0 + ˜J cos(ωmt). Mov-
ing to a rotating frame at the qubit frequencies, the above
Hamiltonian takes the form
ˆH′ = J(t)

ei(ωq1−ωq2)tˆσ+1ˆσ−2
+ ei(ωq1+ωq2)tˆσ+1ˆσ+2 + H.c.

.
(149)
Just as in Sec. VII.B.1.a, if the coupling is constant J(t) =
J0, and J0/(ωq1 −ωq2), J0/(ωq1 + ωq2) ≪1, then all the
terms of ˆH′ are fast-rotating and can be neglected. In this
situation, the gate is in the oﬀstate. On the other hand,
by appropriately choosing the modulation frequency ωm,
it is possible to selectively activate some of these terms.
Indeed, for ωm = ωq1 −ωq2, the terms ˆσ+1ˆσ−2 + H.c. are
no longer rotating and are eﬀectively resonant. Dropping
the rapidly rotating terms, this leads to
ˆH′ ≃
˜J
2 (ˆσ+1ˆσ−2 + ˆσ−1ˆσ+2) .
(150)
As already discussed, this interaction can be used to
generate entangling gates such as the
√
iSWAP. If rather
ωm = ω1 + ω2 then ˆσ+1ˆσ+2 + H.c. is instead selected.
In practice, it can sometimes be easier to modulate
a qubit or resonator frequency rather than a coupling
strength. To see how this leads to a similar result, consider
the Hamiltonian
ˆH = ℏωq1(t)
2
ˆσz1 + ℏωq2
2
ˆσz2 + Jˆσx1ˆσx2.
(151)
Taking ωq1(t) = ωq1 +ε sin(ωmt), the transition frequency
of the ﬁrst qubit develops frequency modulation (FM)
sidebands. The two qubits can then be eﬀectively brought
into resonance by choosing the modulation to align one
of the FM sidebands with ωq2, thereby rendering the
J eﬀectively coupling resonant. This can be seen more
clearly by moving to a rotating frame deﬁned by the
unitary
ˆU = e−i
2
R t
0 dt′ ωq1(t′)ˆσz1e−iωq2tˆσz2/2,
(152)
where the Hamiltonian takes the form (Beaudoin et al.,
2012; Strand et al., 2013)
ˆH′ = J
∞
X
n=−∞
Jn
 ε
ωm
 
inei(∆12−nωm)tˆσ+1ˆσ−2
+ inei(ωq1+ωq2−nωmt)tˆσ+1ˆσ+2 + H.c.

.
(153)
To arrive at the above expression, we have used the Jacobi-
Anger expansion eiz cos θ = P∞
n=−∞inJn(z)einθ, with
Jn(z) Bessel functions of the ﬁrst kind. Choosing the
modulation frequency such that nωm = ∆12 aligns the
nth sideband with the resonator frequency such that a
resonant qubit-resonator interaction is recovered. The
largest contribution comes from the ﬁrst sideband with
J1 which has a maximum around J1(1.84) ≃0.58, thus
corresponding to an eﬀective coupling that is a large frac-
tion of the bare J coupling. Note that the assumption of
having a simple sinusoidal modulation of the frequency
neglects the fact that the qubit frequency has a nonlin-
ear dependence on external ﬂux for tunable transmons.
This behavior can still be approximated by appropriately
varying Φx(t) (Beaudoin et al., 2012).
Parametric gates can also be mediated by modulating
the frequency of a resonator bus to which qubits are dis-
persively coupled (McKay et al., 2016). Much as with
ﬂux-tunable transmons, the resonator is made tunable by
inserting a SQUID loop in the center conductor of the res-
onator (Castellanos-Beltran and Lehnert, 2007; Sandberg
et al., 2008). Changing the ﬂux threading the SQUID
loop changes the SQUID’s inductance and therefore the
eﬀective length of the resonator. As in a trombone, this
leads to a change of the resonator frequency. An advan-
tage of modulating the resonator bus over modulating
the qubit frequency is that the latter can have a ﬁxed
frequency, thus reducing its susceptibility to ﬂux noise.
Finally, it is worth pointing out that while the speed of
the cross-resonance gate is reduced when the qubit-qubit
detuning is larger than the transmon anharmonicity, para-
metric gates do not suﬀer from this problem. As a result,
there is more freedom in the choice of the qubit frequen-
cies with parametric gates, which is advantageous to avoid
frequency crowding related issues such as addressability
errors and crosstalk. We also note that the modulation
frequencies required to activate parametric gates can be a
few hundred MHz, in contrast to the RIP gate or the CR
gate which require microwave drives. Removing the need
for additional microwave generators simpliﬁes the control
electronics and may help make the process more scalable.
A counterpoint is that fast parametric gates often require
large modulation amplitudes, which can be challenging.
